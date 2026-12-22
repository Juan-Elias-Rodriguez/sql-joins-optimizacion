# Genera joins_opt.db con datos de prueba reproducibles (semilla fija).
# customers: 5000 clientes + 50 filas duplicadas a propósito, ~5% con status NULL.
# orders: 50000 órdenes; ~2% con customer_id NULL y ~1% huérfanas (cliente inexistente).
import sqlite3, random, datetime
random.seed(42)
db = sqlite3.connect("joins_opt.db"); cur = db.cursor()
cur.executescript("""CREATE TABLE customers(id INT, nombre TEXT, status TEXT, pais TEXT);
CREATE TABLE orders(id INT, customer_id INT, fecha TEXT, monto INT, canal TEXT);""")
paises = ["AR", "CL", "UY", "MX", "ES"]
cust = []
for i in range(1, 5001):
    r = random.random()
    st = "active" if r < 0.30 else ("inactive" if r < 0.95 else None)
    cust.append((i, f"Cliente {i}", st, random.choice(paises)))
dups = random.sample(cust, 50)
cur.executemany("INSERT INTO customers VALUES (?,?,?,?)", cust + dups)
base = datetime.date(2026, 1, 1)
ords = []
for i in range(1, 50001):
    r = random.random()
    cid = None if r < 0.02 else (random.randint(5001, 5100) if r < 0.03 else random.randint(1, 5000))
    f = (base + datetime.timedelta(days=random.randint(0, 355))).isoformat()
    ords.append((i, cid, f, random.randint(10, 500), random.choice(["web", "tienda"])))
cur.executemany("INSERT INTO orders VALUES (?,?,?,?,?)", ords)
db.commit()

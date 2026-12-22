import psycopg2, mysql.connector, time, statistics, json, sys
Q={
'1a listado (5 primeras)':"SELECT c.nombre, o.id_orden, o.fecha_orden, o.monto FROM clientes c INNER JOIN ordenes o ON c.id_cliente = o.id_cliente WHERE o.fecha_orden BETWEEN DATE '2026-11-22' AND DATE '2026-12-22' ORDER BY o.id_orden LIMIT 5",
'1b agregado':"SELECT COUNT(*) AS filas, COUNT(DISTINCT c.id_cliente) AS clientes, SUM(o.monto) AS total FROM clientes c INNER JOIN ordenes o ON c.id_cliente = o.id_cliente WHERE o.fecha_orden BETWEEN DATE '2026-11-22' AND DATE '2026-12-22'",
'2a UNION':"SELECT COUNT(*) FROM (SELECT nombre FROM clientes_2022 UNION SELECT nombre FROM clientes_2023) u",
'2b UNION ALL':"SELECT COUNT(*) FROM (SELECT nombre FROM clientes_2022 UNION ALL SELECT nombre FROM clientes_2023) u",
}
def connect(k):
    if k=='postgresql': return psycopg2.connect(host='/tmp',user='postgres',dbname='lab')
    return mysql.connector.connect(user='lab',password='lab',database='lab',unix_socket='/run/mysqld/mysqld.sock')
out={}
for k,setup in (('postgresql','setup_pg.sql'),('mysql','setup_mysql.sql')):
    c=connect(k);cur=c.cursor()
    t=time.time()
    for st in open(setup).read().split(';'):
        s2='\n'.join(l for l in st.split('\n') if not l.strip().startswith('--'))
        if s2.strip():
            cur.execute(s2)
            if cur.description: cur.fetchall()
    c.commit(); out[k]={'carga_s':round(time.time()-t,2),'q':{}}
    for name,sql in Q.items():
        ts=[]
        for i in range(5):
            t=time.perf_counter();cur.execute(sql);rows=cur.fetchall();ts.append((time.perf_counter()-t)*1000)
        out[k]['q'][name]={'ms_mediana':round(statistics.median(ts),1),'ms_min':round(min(ts),1),'ms_max':round(max(ts),1),'resultado':[list(map(str,r)) for r in rows]}
    c.close()
json.dump(out,open('local_results.json','w'),indent=1,ensure_ascii=False)
for k,v in out.items():
    print(k,'carga',v['carga_s'],'s')
    for n,r in v['q'].items(): print(' ',n,r['ms_mediana'],'ms',r['resultado'][:5] if n[0:2]!='1a' else r['resultado'][:2])

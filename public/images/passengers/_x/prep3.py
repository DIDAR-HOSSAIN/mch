import sqlite3, os
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
real = r'C:\Users\IT_Admin\AppData\Local\Google\Chrome\User Data\Default\Login Data'
paths = [('REAL', real)] + [(f, os.path.join(BASE,f)) for f in ['ld_c0.db','ld_c1.db','ld_c2.db','ld_c5.db']]
for name, p in paths:
    try:
        c = sqlite3.connect(p, timeout=5)
        tabs = [r[0] for r in c.execute("select name from sqlite_master where type='table'").fetchall()]
        print('==', name, p, 'size', os.path.getsize(p))
        print('  tables:', tabs)
        if 'meta' in tabs:
            print('  meta:', c.execute('select * from meta').fetchall())
        print('  logins:', c.execute('select count(*) from logins').fetchone()[0])
        print('  schema-len:', len(c.execute("select sql from sqlite_master where name='logins'").fetchone()[0]))
        c.close()
    except Exception as e:
        print('==', name, 'ERR', e)

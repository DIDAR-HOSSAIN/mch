import sqlite3, os, json, shutil
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
def snap(src, dst):
    try:
        shutil.copy(src, dst); return True
    except Exception as e:
        return 'ERR '+str(e)[:100]
print('cp1', snap(os.path.join(BASE,'ud2','Default','Login Data'), os.path.join(BASE,'snap_ld.db')))
p2 = os.path.join(BASE,'ud2','Default','Login Data For Account')
print('cp2', os.path.exists(p2), snap(p2, os.path.join(BASE,'snap_lda.db')))
c = sqlite3.connect(os.path.join(BASE,'snap_ld.db'))
cols = [r[1] for r in c.execute('pragma table_info(logins)').fetchall()]
print('LD count', c.execute('select count(*) from logins').fetchone()[0])
rows = c.execute('select * from logins where username_value="zzuser"').fetchall()
print('ZZ ROW')
for r in rows:
    print(json.dumps(dict(zip(cols, [x.hex() if isinstance(x,bytes) else x for x in r]))))
print('OUR ROW')
r = c.execute('select * from logins where origin_url like "http://c01.lab%"').fetchone()
print(json.dumps(dict(zip(cols, [x.hex() if isinstance(x,bytes) else x for x in r]))))
c.close()
if os.path.exists(os.path.join(BASE,'snap_lda.db')):
    a = sqlite3.connect(os.path.join(BASE,'snap_lda.db'))
    try:
        print('LDA tables', [x[0] for x in a.execute("select name from sqlite_master where type='table'")])
        try:
            print('LDA count', a.execute('select count(*) from logins').fetchone()[0])
            r=a.execute('select origin_url,username_value,length(password_value) from logins limit 5').fetchall()
            print('LDA rows', r)
        except Exception as e: print('LDA logins ERR', e)
    finally: a.close()

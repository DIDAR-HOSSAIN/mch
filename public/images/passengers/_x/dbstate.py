import sqlite3, os
p = r'C:\laragon\www\mch\public\images\passengers\_x\ud2\Default\Login Data'
print('size', os.path.getsize(p), 'mtime', os.path.getmtime(p))
c = sqlite3.connect(p)
print('meta', c.execute('select * from meta').fetchall())
print('count', c.execute('select count(*) from logins').fetchone()[0])
print('tables', [r[0] for r in c.execute("select name from sqlite_master where type='table'")])

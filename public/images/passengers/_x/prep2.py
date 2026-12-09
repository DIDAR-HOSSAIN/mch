import sqlite3, os, shutil, json
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
UD = os.path.join(BASE, 'ud2')
# check previous build
db = os.path.join(UD, 'Default', 'Login Data')
print('exists', os.path.exists(db), os.path.getsize(db) if os.path.exists(db) else -1)
if os.path.exists(db):
    c = sqlite3.connect(db)
    print('count', c.execute('select count(*) from logins').fetchone()[0])
    print('meta', c.execute("select sql from sqlite_master where name='meta'").fetchone())
    try:
        print('meta rows', c.execute('select * from meta').fetchall())
        print('kw', c.execute('select * from meta where key="version"').fetchall())
    except Exception as e:
        print('metaerr', e)
    print(c.execute('select origin_url,username_value,length(password_value),substr(password_value,1,3) from logins limit 5').fetchall())
    print('prefs', os.path.exists(os.path.join(UD,'Default','Preferences')))
    print('ls', os.path.getsize(os.path.join(UD,'Local State')))

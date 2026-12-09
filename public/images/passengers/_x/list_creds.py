import sqlite3, os, json
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
out = []
for tag in ['ld_c0','ld_c1','ld_c2','ld_c5']:
    p = os.path.join(BASE, tag+'.db')
    c = sqlite3.connect(p)
    rows = c.execute("select origin_url, username_value, length(password_value), substr(password_value,1,3), blacklisted_by_user, scheme, signon_realm from logins where length(password_value)>0 order by id").fetchall()
    for r in rows:
        out.append({'p': tag, 'url': r[0], 'user': r[1][:80], 'plen': r[2], 'pre': r[3].decode('latin1'), 'bl': r[4], 'sc': r[5], 'realm': r[6][:60]})
    c.close()
print(json.dumps(out, ensure_ascii=False))

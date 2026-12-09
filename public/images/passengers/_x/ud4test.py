import os, sys, json, time, subprocess, sqlite3
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
sys.path.insert(0, BASE)
UD = os.path.join(BASE, 'ud4')
CHROME = r'C:\Program Files\Google\Chrome\Application\chrome.exe'

# inspect copies first
for nm in ['Login Data', 'Login Data For Account']:
    p = os.path.join(UD, 'Default', nm)
    c = sqlite3.connect(p)
    try:
        cols = [r[1] for r in c.execute('pragma table_info(logins)').fetchall()]
        cnt = c.execute('select count(*) from logins').fetchone()[0]
        meta = c.execute('select * from meta').fetchall() if c.execute("select name from sqlite_master where name='meta'").fetchone() else None
        rows = c.execute('select origin_url,username_value,length(password_value),substr(password_value,1,3) from logins limit 5').fetchall()
        print(nm, 'ncols', len(cols), 'cnt', cnt, 'meta', meta, 'rows', rows)
    except Exception as e:
        print(nm, 'ERR', e)
    c.close()

# launch headed offscreen
args = [CHROME, '--user-data-dir=' + UD, '--profile-directory=Default',
        '--remote-debugging-port=9224', '--remote-allow-origins=*',
        '--no-first-run', '--no-default-browser-check', '--disable-gpu',
        '--disable-dev-shm-usage', '--disable-background-networking',
        '--disable-component-update', '--no-pings',
        '--window-position=-6000,-6000', '--window-size=900,600']
flags = 0x00000008 | 0x00000200
p = subprocess.Popen(args, close_fds=True, creationflags=flags,
                     stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
print('launched pid', p.pid)
time.sleep(6)
try:
    import urllib.request
    v = json.loads(urllib.request.urlopen('http://127.0.0.1:9224/json/version', timeout=5).read().decode())
    print('cdp ok', v.get('Browser'))
    print('ws', v.get('webSocketDebuggerUrl'))
except Exception as e:
    print('cdp ERR', e)

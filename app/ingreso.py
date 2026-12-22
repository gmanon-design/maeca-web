# Pone en index.html la misma estructura del ingreso de MAECA ONE. Conserva todos los id que usa app.js.
import re,sys
p=sys.argv[1]; s=open(p,encoding='utf8').read()
if 'class="entrada"' in s: sys.exit('index.html ya tiene el ingreso nuevo')
ed='''<div class="entrada"><div class="palabra" role="img" aria-label="MAECA Proyectos"><b>MAECA</b><span>PROYECTOS</span></div>
<div><p class="ceja">TUS PROYECTOS, EN UN SOLO LUGAR.</p><h1>Tus proyectos.<br>Todo en un solo lugar.</h1><p class="lema">RFIs, submittals y decisiones.<br>La información que necesitas, siempre a mano.</p></div>
<small>ARQUITECTURA · GESTIÓN · DIRECCIÓN</small></div>'''
sec='''<section class="caja" id="ingreso" hidden><p class="ceja">ACCESO PRIVADO</p><h2>Bienvenido a MAECA Proyectos.</h2><p class="guia">Inicia sesión para continuar.</p>
<h3>Clientes</h3><form id="f"><label>Correo electrónico<input id="correo" type="email" autocomplete="username" placeholder="tu@correo.com" required></label>
<label>Contraseña<input id="clave" type="password" autocomplete="current-password" required></label><button>Iniciar sesión</button></form>
<button class="o" id="olvido">Olvidé mi contraseña</button>
<div class="equipo"><h3>Equipo MAECA</h3><button id="google">Entrar con Google</button></div>
<div class="privado"><svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="m9 12 2 2 4-4"/></svg><div><strong>Solo por invitación</strong>MAECA crea y autoriza cada cuenta.</div></div></section>'''
s,a=re.subn(r'(<div class="titulo b">)',lambda m:m[1]+ed,s,count=1)
old=re.search(r'<section class="caja" id="ingreso".*?</section>',s,re.S)
ids=set(re.findall(r'id="(\w+)"',old[0])); assert ids==set(re.findall(r'id="(\w+)"',sec)),ids
s=s.replace(old[0],sec)
s,b=re.subn(r'</main>','<p class="final">MAECA Proyectos · República Dominicana<br><a href="https://maeca-web.netlify.app/">Volver a la web de MAECA</a></p></main>',s,count=1)
assert a==b==1
s=s.replace('family=Hanken+Grotesk:wght@400;500;600','family=Nunito+Sans:wght@400;600;700;800')
open(p,'w',encoding='utf8').write(s)

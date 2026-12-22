// Envía el formulario de contacto a Netlify Forms sin salir de la página.
{
  const form = document.getElementById("form");
  const estado = document.getElementById("estado");
  const publicado = /(netlify\.app|maeca\.do|grupomaecard\.com)$/.test(location.hostname);
  form.addEventListener("submit", async (e) => {
    e.preventDefault();
    if (!publicado) {
      estado.textContent = "Vista previa: el formulario se activa al publicar el sitio. No se envió nada.";
      return;
    }
    estado.textContent = "Enviando...";
    try {
      const r = await fetch("/", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: new URLSearchParams(new FormData(form)).toString(),
      });
      if (!r.ok) throw new Error(r.status);
      form.reset();
      estado.textContent = "Gracias. Recibimos tu consulta.";
    } catch {
      estado.textContent = "No se pudo enviar. Escríbenos a ventas@maeca.do.";
    }
  });
}

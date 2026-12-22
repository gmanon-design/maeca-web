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

// Menú en teléfonos.
{
  document.documentElement.classList.add("js");
  const boton = document.getElementById("menu");
  const nav = document.getElementById("nav");
  const abrir = (si) => {
    nav.classList.toggle("abierto", si);
    boton.setAttribute("aria-expanded", si);
    boton.textContent = si ? "Cerrar" : "Menú";
  };
  boton.addEventListener("click", () => abrir(!nav.classList.contains("abierto")));
  nav.addEventListener("click", () => abrir(false));
}

// Filtro de proyectos: al inicio muestra seis.
{
  const tarjetas = [...document.querySelectorAll(".grid article")];
  const filtros = [...document.querySelectorAll(".filtros button")];
  const mas = document.getElementById("mas");
  let completo = false;
  const pintar = (f) => {
    const parcial = f === "todos" && !completo;
    tarjetas.forEach((t, i) => {
      t.hidden = f === "todos" ? parcial && i >= 6 : t.dataset.tipo !== f;
    });
    mas.hidden = !parcial;
    filtros.forEach((b) => b.setAttribute("aria-pressed", b.dataset.f === f));
  };
  filtros.forEach((b) => b.addEventListener("click", () => pintar(b.dataset.f)));
  mas.addEventListener("click", () => {
    completo = true;
    pintar("todos");
    tarjetas[6].querySelector("summary")?.focus();
  });
  pintar("todos");
}

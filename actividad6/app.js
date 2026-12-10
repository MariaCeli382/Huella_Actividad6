// La práctica valida los campos sin transmitir datos ni guardar la fotografía.
const reporte = document.querySelector('#reporte');
if (reporte) {
  const aviso = document.querySelector('#aviso');
  reporte.addEventListener('submit', (evento) => {
    evento.preventDefault();
    aviso.textContent = 'Reporte válido. Esta demostración no envía ni almacena información.';
  });
  const borrarMensaje = () => { aviso.textContent = ''; };
  reporte.addEventListener('reset', borrarMensaje);
  reporte.addEventListener('input', borrarMensaje);
}

// Normalizar permite buscar "evaluacion" o "evaluación" con el mismo resultado.
const filtros = document.querySelector('#filtros');
if (filtros) {
  const filas = document.querySelectorAll('tbody tr');
  const normalizar = (texto) => texto.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
  function filtrar() {
    const consulta = normalizar(filtros.elements.texto.value.trim());
    const estado = filtros.elements.estado.value;
    let visibles = 0;
    for (const fila of filas) {
      const coincide = normalizar(fila.textContent).includes(consulta);
      const estadoActual = fila.querySelector('.etiqueta').textContent;
      fila.hidden = !coincide || (estado !== '' && estadoActual !== estado);
      if (!fila.hidden) visibles++;
    }
    document.querySelector('#total').textContent =
      visibles === 1 ? '1 caso encontrado' : visibles + ' casos encontrados';
  }
  filtros.addEventListener('input', filtrar);
  filtros.addEventListener('reset', () => requestAnimationFrame(filtrar));
  filtros.addEventListener('submit', (evento) => {
    evento.preventDefault();
    filtrar();
  });
}

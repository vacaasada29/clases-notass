const menu = document.getElementById('menu');
const openMenu = document.getElementById('openMenu');
const closeMenu = document.getElementById('closeMenu');

openMenu.addEventListener('click', () => {
  menu.classList.toggle('active');
})

document.querySelectorAll('.mysql__aside details').forEach(detalle => {
  detalle.addEventListener('toggle', () => {
    if (detalle.open) {
      document.querySelectorAll('.mysql__aside details').forEach(other => {
        if (other !== detalle) {
          other.removeAttribute('open');
        }
      });
    }
  });
});

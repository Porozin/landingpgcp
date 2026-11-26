/**
 * SMOOTH SCROLL — Rift Studios Base
 * Scroll suave com offset para compensar o nav fixo
 */
(function () {
  'use strict';

  const NAV_HEIGHT = 64; // px — mantenha em sincronia com --nav height em nav.css

  document.querySelectorAll('a[href^="#"]').forEach(function (anchor) {
    anchor.addEventListener('click', function (e) {
      const targetId = anchor.getAttribute('href');
      if (targetId === '#') return;

      const target = document.querySelector(targetId);
      if (!target) return;

      e.preventDefault();

      const top = target.getBoundingClientRect().top + window.scrollY - NAV_HEIGHT;
      window.scrollTo({ top: top, behavior: 'smooth' });
    });
  });
})();

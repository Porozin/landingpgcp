/**
 * NAV — Rift Studios Base
 * - Adiciona classe .scrolled no nav ao rolar
 * - Toggle do menu mobile
 */
(function () {
  'use strict';

  const nav    = document.querySelector('.nav');
  const toggle = document.querySelector('.nav__toggle');
  const mobile = document.querySelector('.nav__mobile');

  if (!nav) return;

  // Shadow ao rolar
  window.addEventListener('scroll', function () {
    nav.classList.toggle('scrolled', window.scrollY > 10);
  }, { passive: true });

  // Menu mobile
  if (toggle && mobile) {
    toggle.addEventListener('click', function () {
      const isOpen = toggle.classList.toggle('open');
      mobile.classList.toggle('open', isOpen);
      toggle.setAttribute('aria-expanded', isOpen);
      toggle.setAttribute('aria-label', isOpen ? 'Fechar menu' : 'Abrir menu');
    });

    // Fechar ao clicar fora
    document.addEventListener('click', function (e) {
      if (!nav.contains(e.target)) {
        toggle.classList.remove('open');
        mobile.classList.remove('open');
        toggle.setAttribute('aria-expanded', 'false');
      }
    });

    // Fechar ao clicar em link do menu mobile
    mobile.querySelectorAll('a').forEach(function (link) {
      link.addEventListener('click', function () {
        toggle.classList.remove('open');
        mobile.classList.remove('open');
        toggle.setAttribute('aria-expanded', 'false');
      });
    });
  }
})();

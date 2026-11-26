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
/**
 * FAQ ACCORDION — Rift Studios Base
 * Acessível: usa aria-expanded + hidden
 * Fecha o item anterior ao abrir o próximo
 */
(function () {
  'use strict';

  const triggers = document.querySelectorAll('.faq-item__trigger');

  if (!triggers.length) return;

  triggers.forEach(function (trigger) {
    trigger.addEventListener('click', function () {
      const isExpanded = trigger.getAttribute('aria-expanded') === 'true';
      const answerId   = trigger.getAttribute('aria-controls');
      const answer     = document.getElementById(answerId);

      // Fecha todos os outros
      triggers.forEach(function (other) {
        if (other !== trigger) {
          const otherId     = other.getAttribute('aria-controls');
          const otherAnswer = document.getElementById(otherId);
          other.setAttribute('aria-expanded', 'false');
          if (otherAnswer) otherAnswer.hidden = true;
        }
      });

      // Alterna o atual
      trigger.setAttribute('aria-expanded', !isExpanded);
      if (answer) answer.hidden = isExpanded;
    });
  });

  // Suporte a teclado (Enter e Espaço já são nativos no <button>)
})();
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

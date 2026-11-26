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

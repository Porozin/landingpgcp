/**
 * FORM SUBMIT — Rift Studios Base
 * Envio assíncrono para Web3Forms
 * Mostra estado de loading + sucesso
 * Sem dependências externas
 */
(function () {
  'use strict';

  const form      = document.getElementById('hero-form');
  const success   = document.getElementById('form-success');
  const submitBtn = document.getElementById('form-submit-btn');

  if (!form) return;

  const originalBtnText = submitBtn ? submitBtn.innerHTML : '';

  form.addEventListener('submit', async function (e) {
    e.preventDefault();

    // Estado: loading
    if (submitBtn) {
      submitBtn.disabled = true;
      submitBtn.innerHTML = '<span style="opacity:.7">Enviando...</span>';
    }

    const formData = new FormData(form);

    try {
      const response = await fetch('https://api.web3forms.com/submit', {
        method: 'POST',
        body: formData,
      });

      const data = await response.json();

      if (data.success) {
        // Sucesso
        form.hidden = true;
        if (success) success.classList.add('visible');
      } else {
        throw new Error(data.message || 'Erro ao enviar.');
      }
    } catch (err) {
      // Erro — restaura botão e avisa o usuário
      if (submitBtn) {
        submitBtn.disabled = false;
        submitBtn.innerHTML = originalBtnText;
      }
      alert('Ocorreu um erro ao enviar. Tente pelo WhatsApp.');
      console.error('[Rift LP] form-submit:', err);
    }
  });

  // Máscaras simples para telefone
  const telInput = form.querySelector('input[type="tel"]');
  if (telInput) {
    telInput.addEventListener('input', function () {
      let v = telInput.value.replace(/\D/g, '').slice(0, 11);
      if (v.length > 2)  v = '(' + v.slice(0, 2) + ') ' + v.slice(2);
      if (v.length > 10) v = v.slice(0, 10) + '-' + v.slice(10);
      telInput.value = v;
    });
  }
})();

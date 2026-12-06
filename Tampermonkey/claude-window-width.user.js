// ==UserScript==
// @name         Claude window width for Stylus
// @description  Gives Claude's document frames the browser window width as the CSS variable --cw-window-width. Frames can't see the window size from CSS, the stylers use it.
// @match        https://*.claudeusercontent.com/*
// @run-at       document-start
// @grant        none
// @version      1.0
// ==/UserScript==

(() => {
  const root = document.documentElement;
  let last = 0;
  const update = () => {
    if (window.outerWidth === last) return;
    last = window.outerWidth;
    root.style.setProperty('--cw-window-width', last + 'px');
  };
  update();
  window.addEventListener('resize', update);
  setInterval(update, 1000);
})();

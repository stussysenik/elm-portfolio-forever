import { Elm } from './src/Main.elm';

const savedTheme = localStorage.getItem('theme');
const savedFont = localStorage.getItem('font');
const savedMatrix = localStorage.getItem('matrix');

const flags = {
  theme: savedTheme,
  font: savedFont,
  matrix: savedMatrix,
};

const app = Elm.Main.init({
  node: document.getElementById('app'),
  flags: flags,
});

if (app.ports && app.ports.copyToClipboard) {
  app.ports.copyToClipboard.subscribe((text) => {
    navigator.clipboard.writeText(text).catch((err) => {
      console.error('Failed to copy to clipboard:', err);
    });
  });
}

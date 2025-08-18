// main.js
// Entry point for HTML5 port of Royal Game of Ur

// TODO: Import assets and implement game logic

const canvas = document.getElementById('gameCanvas');
const ctx = canvas.getContext('2d');

function drawBoard() {
  ctx.clearRect(0, 0, canvas.width, canvas.height);
  ctx.fillStyle = '#c2b280';
  ctx.fillRect(100, 100, 600, 400); // Placeholder for board
  ctx.strokeStyle = '#333';
  ctx.strokeRect(100, 100, 600, 400);
  // TODO: Draw board tiles, pieces, etc.
}

drawBoard();

// TODO: Add game logic, asset loading, UI, and interactivity

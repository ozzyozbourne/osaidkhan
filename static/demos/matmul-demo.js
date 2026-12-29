// <matmul-demo></matmul-demo>: press an entry of the product to see the row and column it is made of.
customElements.define('matmul-demo', class extends HTMLElement {
  connectedCallback() {
    const A = [[1, 2], [3, 4]], B = [[5, 6], [7, 8]];
    const C = A.map(row => B[0].map((_, j) => row.reduce((sum, a, k) => sum + a * B[k][j], 0)));
    const table = (m, cell) => `<table>${m.map((row, i) =>
      `<tr>${row.map((v, j) => cell(v, i, j)).join('')}</tr>`).join('')}</table>`;
    this.innerHTML =
      table(A, (v, i) => `<td data-row="${i}">${v}</td>`) + '×' +
      table(B, (v, i, j) => `<td data-col="${j}">${v}</td>`) + '=' +
      table(C, (v, i, j) => `<td><button data-i="${i}" data-j="${j}">${v}</button></td>`) +
      '<p aria-live="polite"></p>';

    const show = (i, j) => {
      for (const td of this.querySelectorAll('td')) {
        const b = td.querySelector('button');
        td.className = b ? (b.dataset.i == i && b.dataset.j == j ? 'out' : '')
          : td.dataset.row == i || td.dataset.col == j ? 'used' : '';
      }
      this.querySelector('p').textContent = A[i].map((a, k) => `${a}×${B[k][j]}`).join(' + ') + ` = ${C[i][j]}`;
    };
    this.addEventListener('click', e => {
      const b = e.target.closest('button');
      if (b) show(b.dataset.i, b.dataset.j);
    });
    show(0, 0);
  }
});

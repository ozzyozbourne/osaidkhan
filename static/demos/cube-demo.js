// <cube-demo></cube-demo>: the multiplications of a 4 by 4 matrix product, drawn with three.js.
import * as THREE from '../vendor/three.module.min.js';

const n = 4;

customElements.define('cube-demo', class extends HTMLElement {
  connectedCallback() {
    let renderer;
    try {
      renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
    } catch {
      this.textContent = 'This demo needs WebGL, which this browser or computer does not offer.';
      return;
    }
    const canvas = this.appendChild(renderer.domElement);
    const scene = new THREE.Scene();
    const camera = new THREE.PerspectiveCamera(35, 16 / 9, 0.1, 100);
    camera.position.set(0, 3.5, 12);
    camera.lookAt(0, 0, 0);
    scene.add(new THREE.HemisphereLight(0xffffff, 0x999988, 2.5));
    const sun = new THREE.DirectionalLight(0xffffff, 1.5);
    sun.position.set(3, 5, 4);
    scene.add(sun);

    // One box for each a[i][k] * b[k][j]; a row of boxes along k adds up to one entry.
    const boxes = new THREE.InstancedMesh(new THREE.BoxGeometry(0.7, 0.7, 0.7), new THREE.MeshLambertMaterial(), n ** 3);
    const cube = new THREE.Group();
    cube.add(boxes);
    scene.add(cube);

    const plain = new THREE.Color('#cfc8ad'), used = new THREE.Color('#c0452c');
    const matrix = new THREE.Matrix4();
    const paint = entry => {
      for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) for (let k = 0; k < n; k++) {
        const box = (i * n + j) * n + k, on = i * n + j === entry;
        matrix.makeScale(...Array(3).fill(on ? 1.1 : 0.35)).setPosition(j - 1.5, 1.5 - i, 1.5 - k);
        boxes.setMatrixAt(box, matrix);
        boxes.setColorAt(box, on ? used : plain);
      }
      boxes.instanceMatrix.needsUpdate = boxes.instanceColor.needsUpdate = true;
    };

    let turn = 0.6;
    const draw = ms => {
      paint(Math.floor(ms / 700) % n ** 2);
      cube.rotation.y = turn;
      const width = Math.round(canvas.clientWidth), height = Math.round(canvas.clientHeight);
      renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
      const size = renderer.getSize(new THREE.Vector2());
      if (size.x !== width || size.y !== height) renderer.setSize(width, height, false);
      renderer.render(scene, camera);
    };

    canvas.addEventListener('pointerdown', e => canvas.setPointerCapture(e.pointerId));
    canvas.addEventListener('pointermove', e => {
      if (!canvas.hasPointerCapture(e.pointerId)) return;
      turn += e.movementX / 150;
      if (still) draw(0);
    });

    // Draw only while the canvas can be seen, and only when turned for readers who ask for less motion.
    const still = matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (still) return draw(0);
    new IntersectionObserver(([entry]) => renderer.setAnimationLoop(entry.isIntersecting ? draw : null)).observe(canvas);
  }
});

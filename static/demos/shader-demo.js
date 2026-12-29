// <shader-demo></shader-demo>: a WGSL fragment shader over the whole canvas.
const code = /* wgsl */ `
@group(0) @binding(0) var<uniform> time: f32;

@vertex fn vertex(@builtin(vertex_index) i: u32) -> @builtin(position) vec4f {
  // one triangle which covers the canvas
  return vec4f(f32(i & 1) * 4 - 1, f32(i >> 1) * 4 - 1, 0, 1);
}

@fragment fn fragment(@builtin(position) p: vec4f) -> @location(0) vec4f {
  let q = p.xy / 60;
  let wave = sin(q.x + time) + sin(q.y * 1.3 - time) + sin(length(q - 5) * 1.5 - time * 2);
  let line = smoothstep(0.0, 0.15, abs(fract(wave * 1.5) - 0.5));
  return vec4f(mix(vec3f(0.55, 0.12, 0.10), vec3f(1.0, 1.0, 0.97), line), 1);
}`;

customElements.define('shader-demo', class extends HTMLElement {
  async connectedCallback() {
    const adapter = await navigator.gpu?.requestAdapter();
    const device = await adapter?.requestDevice();
    if (!device) {
      this.textContent = 'This demo needs WebGPU, which this browser or computer does not offer.';
      return;
    }
    const canvas = this.appendChild(document.createElement('canvas'));
    canvas.width = 960;
    canvas.height = 540;
    const context = canvas.getContext('webgpu');
    const format = navigator.gpu.getPreferredCanvasFormat();
    context.configure({ device, format });

    const module = device.createShaderModule({ code });
    const pipeline = device.createRenderPipeline({
      layout: 'auto',
      vertex: { module },
      fragment: { module, targets: [{ format }] },
    });
    const time = device.createBuffer({ size: 4, usage: GPUBufferUsage.UNIFORM | GPUBufferUsage.COPY_DST });
    const group = device.createBindGroup({
      layout: pipeline.getBindGroupLayout(0),
      entries: [{ binding: 0, resource: { buffer: time } }],
    });

    const draw = ms => {
      device.queue.writeBuffer(time, 0, new Float32Array([ms / 1000]));
      const encoder = device.createCommandEncoder();
      const pass = encoder.beginRenderPass({
        colorAttachments: [{ view: context.getCurrentTexture().createView(), loadOp: 'clear', storeOp: 'store' }],
      });
      pass.setPipeline(pipeline);
      pass.setBindGroup(0, group);
      pass.draw(3);
      pass.end();
      device.queue.submit([encoder.finish()]);
    };

    // Draw only while the canvas can be seen, and just one frame for readers who ask for less motion.
    let frame = 0;
    const loop = ms => { draw(ms); frame = requestAnimationFrame(loop); };
    if (matchMedia('(prefers-reduced-motion: reduce)').matches) return draw(0);
    new IntersectionObserver(([entry]) => {
      cancelAnimationFrame(frame);
      if (entry.isIntersecting) frame = requestAnimationFrame(loop);
    }).observe(canvas);
  }
});

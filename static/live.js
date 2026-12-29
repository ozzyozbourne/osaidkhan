let version, box;
setInterval(async () => {
  const text = await fetch('__live').then(r => r.text()).catch(() => null);
  if (text === null) return;
  const i = text.indexOf('\n'), v = text.slice(0, i), errors = text.slice(i + 1);
  if (errors) {
    if (!box) { box = document.createElement('pre'); box.className = 'errors'; document.body.append(box); }
    box.textContent = errors;
  } else if (box || (version !== undefined && v !== version)) location.reload();
  version = v;
}, 500);

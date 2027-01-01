/// 浏览器式网页封面发现脚本。
///
/// 优先使用页面声明的 metadata，再退回到 favicon 和页面主体中面积较大的图片。
/// 不针对具体站点写死规则。
const String webCoverScript = r'''
(() => {
  const candidates = [];
  const add = (value) => {
    if (typeof value !== 'string') return;
    const url = value.trim();
    if (!url || url.startsWith('data:')) return;
    if (!candidates.includes(url)) candidates.push(url);
  };
  const meta = (selector) => {
    const el = document.querySelector(selector);
    return el ? (el.getAttribute('content') || '') : '';
  };

  add(meta('meta[property="og:image"]'));
  add(meta('meta[property="og:image:secure_url"]'));
  add(meta('meta[name="og:image"]'));
  add(meta('meta[name="twitter:image"]'));
  add(meta('meta[name="twitter:image:src"]'));
  const imageSrc = document.querySelector('link[rel="image_src"]');
  if (imageSrc) add(imageSrc.getAttribute('href') || imageSrc.href);

  for (const script of document.querySelectorAll('script[type="application/ld+json"]')) {
    try {
      const parsed = JSON.parse(script.textContent || 'null');
      const visit = (value) => {
        if (!value) return;
        if (Array.isArray(value)) {
          value.forEach(visit);
          return;
        }
        if (typeof value === 'object') {
          if (typeof value.image === 'string') add(value.image);
          if (Array.isArray(value.image)) {
            value.image.forEach((item) => {
              if (typeof item === 'string') add(item);
              else if (item && typeof item.url === 'string') add(item.url);
            });
          }
          if (typeof value.thumbnailUrl === 'string') add(value.thumbnailUrl);
          for (const key of Object.keys(value)) {
            if (key !== 'image' && key !== 'thumbnailUrl') visit(value[key]);
          }
        }
      };
      visit(parsed);
    } catch (_) {}
  }

  const images = Array.from(document.images || []).map((img) => {
    const rect = img.getBoundingClientRect();
    const width = img.naturalWidth || rect.width || 0;
    const height = img.naturalHeight || rect.height || 0;
    return { img, area: width * height, width, height };
  }).filter((item) => {
    const src = item.img.currentSrc || item.img.src || item.img.getAttribute('data-src') || '';
    return src && !src.startsWith('data:') && item.area >= 120 * 120;
  }).sort((a, b) => b.area - a.area);

  for (const item of images.slice(0, 6)) {
    add(item.img.currentSrc || item.img.src || item.img.getAttribute('data-src') || '');
  }

  for (const element of Array.from(document.querySelectorAll('body *')).slice(0, 500)) {
    const background = getComputedStyle(element).backgroundImage;
    const match = background && background.match(/url\(["']?([^"')]+)["']?\)/i);
    if (match) add(match[1]);
    if (candidates.length >= 8) break;
  }

  const icon = document.querySelector(
    'link[rel="apple-touch-icon"], link[rel~="icon"], link[rel="shortcut icon"]'
  );
  if (icon) add(icon.getAttribute('href') || icon.href);

  return candidates[0] || '';
})()
''';

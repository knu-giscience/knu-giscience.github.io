---
layout: about
title: about
permalink: /en/
lang: en
page_key: about
subtitle: <em>Geography that listens to data, places, and people.</em>

selected_papers: true
social: true

latest_posts:
  enabled: false
---

<style>
  /* ---------- Home page custom ---------- */
  .home-intro {
    max-width: 660px;
    font-size: 1.05rem;
    line-height: 1.6;
    color: var(--global-text-color, #333);
    margin: 0.6rem 0 2.4rem;
  }

  .pillars {
    display: grid;
    grid-template-columns: 1fr;
    gap: 18px;
    margin: 1.5rem 0 2.6rem;
  }
  @media (min-width: 760px) {
    .pillars { grid-template-columns: repeat(3, 1fr); }
  }
  .pillar {
    background: var(--global-card-bg-color);
    border: 1px solid var(--global-divider-color, #e5e5e5);
    border-top: 4px solid var(--global-theme-color);
    border-radius: 6px;
    padding: 1.25rem 1.35rem;
    transition: transform 0.18s ease, box-shadow 0.18s ease;
  }
  .pillar:hover { transform: translateY(-3px); box-shadow: 0 12px 26px rgba(16, 24, 40, 0.1); }

  .pillar-num {
    font-family: "IBM Plex Mono", ui-monospace, monospace;
    font-size: 0.74rem;
    letter-spacing: 0.1em;
    color: var(--global-theme-color);
    margin-bottom: 0.4rem;
    font-weight: 600;
  }
  .pillar h3 {
    font-size: 1.25rem;
    font-weight: 700;
    margin: 0 0 0.5rem 0;
    line-height: 1.25;
    letter-spacing: -0.01em;
    color: var(--global-text-color);
  }
  .pillar p {
    font-size: 0.92rem;
    line-height: 1.55;
    color: var(--global-text-color-light, #666);
    margin: 0;
  }

  .home-cta {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    font-size: 0.9rem;
    margin: 0 0 2rem;
    padding: 0;
    border: 0;
  }
  .home-cta a {
    background: var(--global-theme-color);
    color: var(--global-bg-color);
    border-radius: 999px;
    padding: 0.6rem 1.35rem;
    font-weight: 600;
    text-decoration: none;
    border-bottom: 0;
    transition: filter .15s ease;
  }
  .home-cta a:hover { border-bottom: 0; filter: brightness(0.92); color: var(--global-bg-color); text-decoration: none; }
  .home-cta .arrow { color: inherit; margin-right: 0.3rem; font-weight: 700; }

  /* Tweaks for the auto-rendered news / selected publications headings */
  article > h2 {
    font-size: 1.45rem;
    margin-top: 2rem;
    border-bottom: 1px solid var(--global-divider-color, #e5e5e5);
    padding-bottom: 0.4rem;
  }

  /* Make the hero subtitle (page.subtitle) feel like a real hero line */
  .post-header .desc {
    font-size: 1.35rem;
    line-height: 1.4;
    color: var(--global-text-color);
    margin-top: 0.4rem;
  }
  @media (min-width: 760px) {
    .post-header .desc { font-size: 1.6rem; }
  }

  /* ---------- Slideshow ---------- */
  .lab-slideshow {
    position: relative;
    width: 100vw;
    left: 50%;
    margin: 0.8rem 0 2.4rem -50vw;  /* full-bleed hero under the title */
    height: 540px;
    overflow: hidden;
    border-radius: 0;
    background: var(--global-bg-color);
  }
  @media (max-width: 760px) {
    .lab-slideshow { height: 300px; }
  }
  .lab-slideshow .slide {
    position: absolute;
    inset: 0;
    opacity: 0;
    transition: opacity 1.2s ease-in-out;
    pointer-events: none;
  }
  .lab-slideshow .slide.active { opacity: 1; pointer-events: auto; }
  .lab-slideshow .slide img {
    width: 100%; height: 100%; object-fit: contain;
    display: block;
  }
  .lab-slideshow .ss-nav {
    position: absolute;
    top: 50%; transform: translateY(-50%);
    width: 38px; height: 38px;
    border: none;
    border-radius: 50%;
    background: rgba(16, 24, 40, 0.55);
    color: #ffffff;
    font-size: 1.4rem; font-weight: 700;
    line-height: 1;
    cursor: pointer;
    z-index: 2;
    opacity: 0; transition: opacity .2s ease, background .2s ease;
  }
  .lab-slideshow:hover .ss-nav { opacity: 1; }
  .lab-slideshow .ss-nav:hover { background: rgba(16, 24, 40, 0.8); }
  .lab-slideshow .ss-nav.prev { left: 12px; }
  .lab-slideshow .ss-nav.next { right: 12px; }
  .lab-slideshow .dots {
    position: absolute;
    bottom: 12px; left: 50%; transform: translateX(-50%);
    display: flex; gap: 6px;
    z-index: 2;
  }
  .lab-slideshow .dot {
    width: 8px; height: 8px;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.75);
    border: 1px solid rgba(16, 24, 40, 0.35);
    cursor: pointer;
    transition: background .2s ease, transform .2s ease;
  }
  .lab-slideshow .dot:hover { transform: scale(1.3); }
  .lab-slideshow .dot.active { background: var(--global-theme-color); border-color: var(--global-theme-color); }
  /* 연구실 영상: YouTube 퍼가기(영상 파일은 저장소에 두지 않음 — GitHub는 100 MiB 넘는 파일을 받지 않음) */
  .lab-videos {
    display: grid;
    grid-template-columns: 1fr;
    gap: 18px;
    margin: 0 0 2.4rem;
  }
  @media (min-width: 760px) {
    .lab-videos { grid-template-columns: repeat(2, 1fr); }
  }
  .lab-video { margin: 0; }
  .lab-video-frame {
    position: relative;
    aspect-ratio: 16 / 9;
    background: #0b0c14;
    border: 1px solid var(--global-divider-color, #e5e5e5);
    border-radius: 6px;
    overflow: hidden;
  }
  .lab-video-frame iframe { position: absolute; inset: 0; width: 100%; height: 100%; border: 0; }
  .lab-video figcaption {
    margin-top: 0.5rem;
    font-size: 0.9rem;
    line-height: 1.45;
    color: var(--global-text-color-light, #667085);
  }
  .lab-video .vid-num {
    display: block;
    font-family: "IBM Plex Mono", ui-monospace, monospace;
    font-size: 0.74rem;
    letter-spacing: 0.1em;
    color: var(--global-theme-color);
    margin-bottom: 0.15rem;
  }
</style>

<div class="lab-slideshow" aria-label="Lab life">
  {% assign all_slides = "" | split: "" %}
  {% for f in site.static_files %}
    {% if f.path contains '/assets/img/slideshow/' and f.extname == '.jpg' %}
      {% assign all_slides = all_slides | push: f %}
    {% endif %}
  {% endfor %}
  {% for f in all_slides %}
    <div class="slide{% if forloop.first %} active{% endif %}">
      <img src="{{ f.path | relative_url }}"
           alt="Lab activity {{ forloop.index }}"
           loading="{% if forloop.first %}eager{% else %}lazy{% endif %}">
    </div>
  {% endfor %}
  <button class="ss-nav prev" aria-label="Previous slide">‹</button>
  <button class="ss-nav next" aria-label="Next slide">›</button>
  <div class="dots">
    {% for f in all_slides %}
      <span class="dot{% if forloop.first %} active{% endif %}" data-i="{{ forloop.index0 }}"></span>
    {% endfor %}
  </div>
</div>

<div class="lab-videos">
  <figure class="lab-video">
    <div class="lab-video-frame">
      <iframe src="https://www.youtube-nocookie.com/embed/CG0FhYqKntc?rel=0" title="GIScience &amp; Geospatial Big Data Lab | Kyungpook National University, Korea" loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
    </div>
    <figcaption><span class="vid-num">VIDEO 01 · 1:25</span>GIScience &amp; Geospatial Big Data Lab | Kyungpook National University, Korea</figcaption>
  </figure>
  <figure class="lab-video">
    <div class="lab-video-frame">
      <iframe src="https://www.youtube-nocookie.com/embed/YDglJEsVAE0?rel=0" title="Introduction to the GIScience &amp; Geospatial Big Data Lab | Kyungpook National University" loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
    </div>
    <figcaption><span class="vid-num">VIDEO 02 · 1:26</span>Introduction to the GIScience &amp; Geospatial Big Data Lab | Kyungpook National University</figcaption>
  </figure>
</div>

<p class="home-intro">
  We are a research lab at the <strong>Department of Geography, Kyungpook
  National University</strong>, working at the intersection of GIScience,
  spatial big data, and mobility — to understand how cities, regions, and
  people move and change.
</p>

<div class="pillars">
  <div class="pillar">
    <div class="pillar-num">01 — RESEARCH</div>
    <h3>GIScience</h3>
    <p>Representing and analysing the real world for the digital-twin era.</p>
  </div>
  <div class="pillar">
    <div class="pillar-num">02 — RESEARCH</div>
    <h3>Spatial Big Data</h3>
    <p>Discovering hidden patterns from mobile, social-media, and sensor data.</p>
  </div>
  <div class="pillar">
    <div class="pillar-num">03 — RESEARCH</div>
    <h3>Mobility &amp; Future Vehicles</h3>
    <p>Tracking how EVs, AVs, and shared mobility reshape urban space.</p>
  </div>
</div>

<script>
(function() {
  var box = document.querySelector('.lab-slideshow');
  if (!box) return;
  /* Shuffle slide order so each visit shows the photos in a random sequence */
  var shuffled = Array.prototype.slice.call(box.querySelectorAll('.slide'));
  if (shuffled.length > 1) {
    for (var i = shuffled.length - 1; i > 0; i--) {
      var j = Math.floor(Math.random() * (i + 1));
      var tmp = shuffled[i]; shuffled[i] = shuffled[j]; shuffled[j] = tmp;
    }
    var navPrev = box.querySelector('.ss-nav.prev');
    shuffled.forEach(function(s) {
      s.classList.remove('active');
      box.insertBefore(s, navPrev);
    });
    shuffled[0].classList.add('active');
    var firstImg = shuffled[0].querySelector('img');
    if (firstImg) firstImg.loading = 'eager';
  }
  var slides = box.querySelectorAll('.slide');
  var dots = box.querySelectorAll('.dot');
  var idx = 0;
  var timer;
  function show(i) {
    idx = (i + slides.length) % slides.length;
    slides.forEach(function(s, k) { s.classList.toggle('active', k === idx); });
    dots.forEach(function(d, k) { d.classList.toggle('active', k === idx); });
  }
  function start() { timer = setInterval(function() { show(idx + 1); }, 5000); }
  function stop()  { clearInterval(timer); }
  box.querySelector('.next').addEventListener('click', function() { stop(); show(idx + 1); start(); });
  box.querySelector('.prev').addEventListener('click', function() { stop(); show(idx - 1); start(); });
  dots.forEach(function(d) {
    d.addEventListener('click', function() { stop(); show(parseInt(d.dataset.i, 10)); start(); });
  });
  box.addEventListener('mouseenter', stop);
  box.addEventListener('mouseleave', start);
  start();
})();
</script>

<div class="home-cta">
  <a href="{{ '/en/members/' | relative_url }}"><span class="arrow">→</span>Meet the team</a>
  <a href="{{ '/en/publications/' | relative_url }}"><span class="arrow">→</span>Read our publications</a>
  <a href="{{ '/en/projects/' | relative_url }}"><span class="arrow">→</span>Ongoing projects</a>
  <a href="{{ '/en/contact/' | relative_url }}"><span class="arrow">→</span>Get in touch</a>
</div>

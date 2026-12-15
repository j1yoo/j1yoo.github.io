---
layout: page
permalink: /teaching/
title: teaching
description: # Materials for courses you taught. Replace this text with your description.
subtitle: Undergraduate and graduate instruction.
nav: true
nav_order: 6
---


<style>
  .btn-theme {
    color: var(--global-text-color) !important;
    border: 1px solid var(--global-text-color) !important;
    background-color: transparent !important;
  }
  .btn-theme:hover {
    color: var(--global-theme-color) !important;
    border-color: var(--global-theme-color) !important;
    background-color: transparent !important;
    box-shadow: none !important;
    text-decoration: none !important;
  }
  .card-title a {
    color: var(--global-text-color) !important;
  }
  .card-title a:hover {
    color: var(--global-theme-color) !important;
    text-decoration: none;
  }
</style>

<!-- Dynamic Course Grid -->
<div class="row row-cols-1 row-cols-md-2">
  {% assign courses = site.teaching | sort: "order" %}
  {% for course in courses %}
    {% if course.hidden %}{% continue %}{% endif %}
    <div class="col mb-4">
      <div class="card h-100 shadow-sm border-0">
        <div class="card-body">
          <h4 class="card-title">
            {% if course.card_sections %}{{ course.card_title }}{% else %}<a href="{{ course.url | relative_url }}">{{ course.title }}</a>{% endif %}
          </h4>
          <p class="card-text text-muted">{% if course.card_description %}{{ course.card_description }}{% else %}{{ course.description }}{% endif %}</p>
          {% assign past_offerings = site.data.past_offerings[course.slug] %}
          {% if past_offerings %}
            <!-- Above the card's stretched link, so that these links stay clickable. -->
            <p class="card-text small text-muted" style="position: relative; z-index: 2;">Previous offerings: {% for o in past_offerings %}<a href="{{ o.url | relative_url }}">{{ o.term }}</a>{% unless forloop.last %} · {% endunless %}{% endfor %}</p>
          {% endif %}
          {% if course.card_sections %}
            {% for sec in course.card_sections %}
              <a href="{{ sec.url | relative_url }}" class="btn btn-outline-secondary btn-sm btn-theme" style="margin: 0 6px 6px 0;">{{ sec.label }}</a>
            {% endfor %}
          {% else %}
            <a href="{{ course.url | relative_url }}" class="btn btn-outline-secondary btn-sm stretched-link btn-theme">View Course</a>
          {% endif %}
        </div>
      </div>
    </div>
  {% endfor %}
</div>

<!-- Teaching resources: kept apart from the course cards, so that they do not read as another course. -->
<h5 class="mt-2 mb-3">Teaching resources</h5>
<div class="card shadow-sm border-0 mb-4">
  <div class="card-body d-flex flex-wrap align-items-center justify-content-between">
    <div class="mr-3 mb-2">
      <h5 class="card-title mb-1"><a href="https://j1yoo.github.io/causal-playground/">Causal Playground</a></h5>
      <p class="card-text text-muted mb-0">Interactive simulations for causal inference. Move a slider and watch what happens to an estimate when an assumption holds or fails.</p>
    </div>
    <a href="https://j1yoo.github.io/causal-playground/" class="btn btn-outline-secondary btn-sm btn-theme">Open the Playground</a>
  </div>
</div>

<hr>

<div id="teachingPhotoCarousel" class="carousel slide mt-3 shadow-sm rounded" data-ride="carousel">
  <div class="carousel-inner rounded" id="carouselInner">
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20240604_160044.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20251218_162714.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20251218_162716.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20251218_162717.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20251218_162718.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20251218_162720.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20251218_162721.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/20251218_162722.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_0993.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_1068.jpeg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_1070.jpeg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_1072.jpeg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/PXL_20220106_071147725.MP.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/PXL_20230615_062409352.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/PXL_20241219_083528513.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_7110.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_7114.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_7412.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
    <div class="carousel-item">
      <img src="/assets/img/teaching_photos/IMG_7419.jpg" class="d-block w-100" alt="Class Photo" style="max-height: 600px; object-fit: contain; background: #333;">
    </div>
  </div>

  <a class="carousel-control-prev" href="#teachingPhotoCarousel" role="button" data-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="sr-only">Previous</span>
  </a>
  <a class="carousel-control-next" href="#teachingPhotoCarousel" role="button" data-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="sr-only">Next</span>
  </a>
</div>

<script>
  document.addEventListener("DOMContentLoaded", function() {
    var parent = document.getElementById("carouselInner");
    var divs = parent.children;
    var frag = document.createDocumentFragment();
    while (divs.length) {
        frag.appendChild(divs[Math.floor(Math.random() * divs.length)]);
    }
    parent.appendChild(frag);
    
    // Ensure first item is active
    var items = parent.querySelectorAll('.carousel-item');
    items.forEach(el => el.classList.remove('active'));
    if(items.length > 0) {
      items[0].classList.add('active');
    }
  });
</script>

---
layout: page
title: Research
permalink: /projects/
description:
nav: false
nav_order: 1
---

My group studies how **collective many-body phenomena** emerge from microscopic interactions in systems far from equilibrium.
We explore this in two complementary settings: **high-energy nuclear collisions**, which create short-lived droplets of quark-gluon plasma, and **ultracold quantum gases**, in which the number of atoms and the strength of their interactions can be controlled.
To connect the underlying theory with experiments, we combine QCD kinetic theory, hydrodynamics, perturbative QCD and real-time simulations of field theories.
Our research is organised around three interconnected themes:

{% include research_pillars.liquid %}

<!-- Project cards, grouped by the `category` of the files in _projects/ -->
<div class="projects">
{% for pillar in site.data.pillars %}
  <section class="pillar-{{ pillar.id }}">
    <h2 id="{{ pillar.id }}" class="category">{{ pillar.title }}</h2>
    <p class="pillar-question">{{ pillar.question }}</p>
    {{ pillar.summary | markdownify }}
    {% assign sorted_projects = site.projects | where: "category", pillar.id | sort: "importance" %}
    <div class="row row-cols-1 row-cols-md-3">
      {% for project in sorted_projects %}
        {% include projects.liquid %}
      {% endfor %}
    </div>
  </section>
{% endfor %}
  <section>
    <h2 id="past" class="category">Past projects</h2>
    {% assign sorted_projects = site.projects | where: "category", "past" | sort: "importance" %}
    <div class="row row-cols-1 row-cols-md-3">
      {% for project in sorted_projects %}
        {% include projects.liquid %}
      {% endfor %}
    </div>
  </section>
</div>

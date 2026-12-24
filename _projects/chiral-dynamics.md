---
layout: my_project
title: Dynamical critical phenomena
description: Searching for traces of the chiral phase transition in soft pions.
img: assets/img/projects/O4.png
caption: Spontaneous symmetry breaking in O(4) potential
importance: 1
category: criticality
related_publications: true
---

High-energy nuclear collisions create hot QCD matter in which **chiral symmetry** is restored. As the fireball expands and cools, the symmetry is broken again. Lattice QCD calculations show that this happens in a smooth crossover at a temperature of about 156 MeV, which would become a second-order phase transition if the light quarks were massless. No direct experimental evidence for the dynamics of this transition exists so far, but there is a hint: hydrodynamic models and blast-wave fits systematically underpredict the number of low-momentum pions, the (pseudo-)Goldstone bosons of the broken symmetry {% cite Mazeliauskas:2019ifr Devetak:2019lsk %}.

To find out what the transition would leave behind, we study its real-time dynamics in an O(4)-symmetric field theory. This theory, known as **Model G**, belongs to the same dynamical universality class as the chiral transition, so its universal properties carry over to QCD. In large-scale stochastic simulations, we cool the system suddenly from the symmetric to the broken phase, as illustrated by the ball rolling down the potential above {% cite Florio:2025lvu %}.

Immediately after such a quench, different regions of space choose different directions of the condensate. We found that these domains do not merge by slow diffusion but grow at the velocity of the pions, following the dynamics of a superfluid. While the domains align, long-wavelength pions are strongly amplified, and they relax back to equilibrium only slowly {% cite Florio:2025lvu %}.

This enhancement is universal: it follows from scaling arguments and is confirmed by our simulations. For heavy-ion collisions at the LHC it translates into a parametric excess of low-momentum pions, precisely where hydrodynamic models without critical dynamics fall short {% cite Florio:2025zqv %}. So far, the simulations were done in the chiral limit, where the pions are massless. We are now extending them to include the explicit symmetry breaking that gives pions their mass in real QCD. Other sources, such as [hadron resonance decays](/projects/fastreso/), contribute to the same part of the spectrum and must be understood before the excess can be attributed to the chiral transition {% cite Coc:2026xfe %}.

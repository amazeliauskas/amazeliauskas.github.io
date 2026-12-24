---
layout: my_project
title: Hadron resonance decays
description: Computing the decays that shape the measured hadron spectra.
img: assets/img/projects/decays.png
caption: Resonance decay chain
importance: 2
category: criticality
related_publications: true
---

How the quarks and gluons of the **quark-gluon plasma** turn into colour-neutral hadrons is still not understood from first principles. Yet the measured particle yields agree remarkably well with thermal production at a temperature of about 156 MeV, close to the chiral crossover. Most hadrons produced at this temperature are short-lived **resonances** that decay before they reach the detector. Any search for new physics in the final spectra therefore has to account for hundreds of decay channels.

We developed a fast way to do this. Instead of simulating the decays of every fluid cell, we compute the decayed spectra once in the rest frame of the fluid and then transform them to the laboratory {% cite Mazeliauskas:2018irt %}. The method is available in the public code [FastReso](https://github.com/amazeliauskas/FastReso).

It made resonance decays affordable in routine analyses. We included them in blast-wave fits of pion, kaon and proton spectra, which allowed a consistent extraction of the freeze-out temperature and fluid velocity {% cite Mazeliauskas:2019ifr %}, and in global fluid fits to identified particle spectra at the LHC {% cite Devetak:2019lsk %}. The same framework describes the feed-down to charmed hadrons {% cite Andronic:2021erx %}. Most recently, we used it to predict the ratio of $\eta$ to $\pi^0$ mesons at low momentum, an important background for measurements of direct photons and dileptons {% cite Reygers:2026pbg %}.

The fluid fits also exposed a persistent problem: the data contain more low-momentum pions than the models predict. We therefore extended FastReso to resonances with a finite width and studied for the first time how the broadening of light vector mesons in the hot medium affects the production of light hadrons. The broadened $\rho$ and $\omega$ mesons yield additional soft pions, which reduces the discrepancy but does not fully resolve it {% cite Coc:2026xfe %}. This leaves room for other explanations, such as the [critical dynamics of the chiral transition](/projects/chiral-dynamics/) {% cite Florio:2025zqv %}.

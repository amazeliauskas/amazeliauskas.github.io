---
layout: my_project
title: Collectivity in hadron collisions
description: How do colliding nuclei, large and small, turn into a flowing fluid?
img: assets/img/projects/collectivity.png
caption: The system size and energy scale dependence of many-body phenomena
importance: 1
category: emergence
related_publications: true
---

At sufficiently high temperature, nuclear matter melts into quarks and gluons and forms a **quark-gluon plasma** (QGP). Experiments at RHIC and the LHC found that the QGP created in collisions of gold or lead ions flows like a nearly perfect fluid. Pressure gradients accelerate this droplet and imprint its initial shape on the momenta of the produced particles, which we observe as **collective flow**. That a fluid description works over distances much smaller than a single atom is a fascinating manifestation of the many-body physics of QCD {% cite Berges:2020fwq %}.

The surprise of the last decade is that flow is not special to large nuclei. It is found in all hadronic collisions, including proton-proton and proton-lead collisions, where only a few rescatterings are expected. This raises two questions that drive this project: how does a violent collision turn into a fluid, and how does this depend on the **system size** and the **energy scale** (see figure above)?

## Bottom-up thermalisation

At weak coupling, the first question can be answered from first principles with **QCD effective kinetic theory**. It follows the distribution of quarks and gluons as they scatter elastically and radiate. This leads to the "bottom-up" thermalisation shown below: hard gluons first scatter elastically while the plasma expands, then radiate soft gluons that form a thermal bath, which finally absorbs the remaining energetic particles {% cite Berges:2020fwq %}.

{% include figure.liquid loading="lazy" path="assets/img/projects/bottomup.png" class="img-fluid rounded" zoomable=true alt="Gluon momentum distributions at the three stages of bottom-up thermalisation" caption="Gluon momentum distribution at the three stages of bottom-up thermalisation. Arrows indicate the dominant scattering processes." %}

Using this theory, we gave a consistent description of the evolution from the initial collision to the onset of hydrodynamics, including the spatial fluctuations of realistic events {% cite Keegan:2016cpi Kurkela:2018wud Kurkela:2018vqr %}. The resulting tool, [KøMPøST](/projects/kompost/), is publicly available. The approach to hydrodynamics turns out to be universal, which we study in the project on [hydrodynamic attractors](/projects/hydro-attractors/). Adding quarks, we found that the plasma first behaves hydrodynamically, then reaches chemical equilibrium, and only later becomes fully thermal {% cite Kurkela:2018oqw Kurkela:2018xxd %}.

These early stages leave traces in the measured particles. Most of the entropy is produced before the plasma becomes a fluid, and we compared the entropy inferred from LHC data with this picture {% cite Giacalone:2019ldn Hanus:2019fnc %}. Photons escape from the plasma without rescattering, so we computed their emission before equilibrium {% cite Garcia-Montero:2023lrd %} and studied how photon interferometry could reveal the bottom-up scenario {% cite Garcia-Montero:2019kjk %}.

Kinetic theory also provides a benchmark for hydrodynamics itself. We compared QCD kinetic simulations of spatially varying flows with a new formulation of viscous hydrodynamics, the density frame, and found excellent agreement where hydrodynamics is expected to apply {% cite Bhambure:2024axa %}.

## Minijets in the plasma

The same scatterings that thermalise the medium also quench energetic particles, or **minijets**, so that energy loss and thermalisation can be studied in one framework. We showed that the energy of a minijet first cascades to soft particles and then spreads over all angles, and that in an expanding plasma this process scales with the relaxation time of the medium {% cite Zhou:2024ysb %}. We then connected this picture to the coefficients used in jet-quenching models. Their standard definitions leave out the recoiling medium particles; once these are included, they agree with the kinetic evolution, and the minijet thermalisation time scales remarkably well with the jet-quenching parameter $\hat{q}$. For typical values of $\hat{q}$, this gives a significantly longer time than earlier estimates based on the shear viscosity {% cite Boguslavski:2025ylx %}. The search for jet quenching in light-ion collisions is described in [energy loss in small systems](/projects/energy-loss/).

## From large to small systems

By comparing the time needed for quarks and gluons to equilibrate with the lifetime of the collision, we estimated how large a system must be to form a chemically equilibrated plasma. The answer, about one hundred charged particles per unit of rapidity, is consistent with the multiplicity at which the measured abundance of strange hadrons saturates {% cite Kurkela:2018xxd Kurkela:2018oqw %}. At the opposite, dilute end, we computed the flow generated when each particle scatters at most once, and derived a scaling formula relating harmonic flow in systems of different sizes, from oxygen-oxygen to proton-proton collisions {% cite Kurkela:2021ctp %}.

The first light-ion run of the LHC in July 2025 has now filled the gap between these two limits. The flow measured in oxygen-oxygen and neon-neon collisions agrees with hydrodynamic predictions, and the enhanced elliptic flow in neon-neon collisions reveals the deformed shape of the neon nucleus. I reviewed the motivation for these collisions and the first results, which connect perturbative QCD, hot QCD and low-energy nuclear structure {% cite Mazeliauskas:2026pqy %}.

{% nocite Altmann:2024icx %}

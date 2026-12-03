# network-analytics-homework
Network analysis in R and Python: degree distribution and centralities, comparison with random network models, and SI, SIR and threshold diffusion models (NDlib). Analysis of a network of 120 nodes and 180 edges in R, Python and Gephi, with a written report.

## Contents
1. **Description of the network**: visualisation in Gephi (ForceAtlas2 layout, communities
   detected with modularity), global measures (density, diameter, average path length,
   clustering), degree distribution and centralities (degree, closeness, betweenness,
   eigenvector), with the nodes at the extremes of each measure.
2. **Comparison with random network models**: generation of Erdős–Rényi, Watts–Strogatz
   (classic, connected and Newman variants) and caveman networks with the same number
   of nodes and average degree, and a check of the small-world and scale-free properties
   on the original network (degree distribution, log-log fit, degree against clustering).
3. **Contagion and diffusion**: SI, SIR and Linear Threshold models simulated with NDlib on the
   largest connected component, choosing the 5 initial adopters with each centrality measure.

## Main findings
- The network is sparse and has low clustering, with no hubs and no power-law degree distribution.
- Among the generated models, Erdős–Rényi is the closest match to the observed network.
- In the SI model, seeding the highest-degree nodes reaches full adoption at the lowest
  infection rate. In the SIR model full adoption is never reached. In the Linear Threshold
  model all strategies break down at the same threshold (about 0.30).

## Files
- `network_analytics.R`: descriptive analysis and scale-free check (R)
- `network_analytics.ipynb`: random network generation and diffusion models (Python, Colab)
- `network_analytics.pdf`: full report

## Requirements
- R (base functions only)
- Python with `networkx`, `ndlib`, `numpy`, `pandas`, `matplotlib` and `bokeh`
- Gephi for the visualisations

## Data
The network files (`my networkbis.csv`, `fede1.gml`) are assigned by the course and are not
included. The paths in the scripts are relative and need the files in the same folder.

## Notes
This is a learning project. I wrote the code with AI and teaching material support and then studied each part to understand it.

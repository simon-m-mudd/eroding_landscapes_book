# Welcome to the documentation website for *LSDTopoTools* 
============================

```
{figure} ./resources/LSD-logo.png
---
scale: 50%
align: center
---
The excellent LSDTopoTools logo
```


## What is in this documentation?

* How to install LSDTopoTools or use it in a web browser.
* Explanation of what kind of data you need and where to get it. 
  * This includes unstructions of using GDAL, the geospatial data abstraction library
* Examples of different kinds of analyses and (in some cases) the theory behind them
  * Embedded in these instructions are instructions of how to visualise the outputs of your analysis.
* Some appendices about Linux shortcuts and geospatial data

**TL;DR**: 
Welcome to the main documentation page for [*LSDTopoTools*](http://lsdtopotools.github.io/)!

*LSDTopoTools* is a software package for analysing topography. Applications of these analyses span hydrology, geomorphology, soil science, ecology, and cognate fields. 

You can run LSDTopoTools from a command line like a boss. But you can also run it in a [jupyter notebook](https://jupyter.org/) either on your local computer or in a cloud notebook server like [google colab](https://colab.research.google.com/) or [noteable](https://noteable.edina.ac.uk/).


```{note} 
* If you don't want to install anything, and just want to start analysing topography, go here: https://github.com/LSDtopotools/lsdtt_notebooks/blob/master/lsdtopotools/lsdtopotools_on_colab.ipynb
* Click on "open in colab" button. 
* Start using *lsdtopotools*
```

Otherwise read this documentation for explanations of what the tools do and how to install them on your computer. 

## What is the LSDTopoTools "stack"?

The LSDTopoTools "stack" refers to the software associated with LSDTopoTools. There are two components. One is the LSDTopoTools command line tools. These are programs that you run from a command line in a Linux environment. It is where the heavy computation occurs. The second is a collection of python routines that both visualise the outputs, and wrap analysis so you can do everything in a python environment without having to use the command line. 

These are the tools you get:

 * You get the *lsdtopotools* command line tools. To get help without reading the documentation run the command line script with `-h`. This will produce a csv file that contains all of the parameters, their default values, their description, and advice on their use. The scripts are:
  * `lsdtt-basic-metrics` for basic topographic analysis
  * `lsdtt-channel-extraction` to extract channels
  * `lsdtt-chi-mapping` to analyse channel profiles
  * `lsdtt-cosmo-tool` to compute erosion rates based on 10Be and 26Al
  * `lsdtt-hillslope-channel-coupling` to connect ridgetop metrics to channels
  * `lsdtt-valley-metrics` to extract valleys, floodplains, and terraces.
* The `lsdtopytools` python interface so you can run step by step analysis in a jupyter notebook. 
* `lsdviztools` which can either be run in a jupyter notebook or with command line scripts. Again, to get help, call the script with `-h`. This will print the help to screen. The lsdviztools scripts are:
  * `lsdtt-grabopentopographydata` for getting topographic data from opentopography.org
  * `lsdtt_plotbasicrasters` for rudimentary raster plotting
  * `lsdtt_plotchianalysis` for plotting chi-elevation profiles, steepness maps, etc.
  * `lsdtt_plotconcavityanalysis` for plotting analysis of the concavity index, which is useful for tectonic geomorphology. 


## Where is the source code?

The source code of the release version of the software is:

* [Source code for the command line tools](https://github.com/LSDtopotools/LSDTopoTools2)
* [Source code for the visualisation tools](https://github.com/LSDtopotools/lsdviztools)

We also have a development branch that is in a private repository. If you want to do some actual c++ development of the source code you are welcome to get in touch with the lead developer (SMM) to get access to this repository. 

## Citation

Once you have the command line tools you can run any of them with the flag `-c` and it will give you citation information. For example:

```
$ lsdtt-basic-metrics -c
```



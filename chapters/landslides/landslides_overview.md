
# How to run LSDTopoTools from a command line

```{note}
You can skip this if you intend to run LSDTopoTools in a python notebook. But you may eventually come back here since it is more efficient to run LSDTopoTools using the command line interface. 
```

Most users should start using *lsdtopotools* in the python environment, so you can get the instant gratification of seeing results right away. 

However, if you are a serious user who intends to run reproducible analyses (the most common use case is to analyse topography in support of a scientific paper), you probably want to use the command line. The author of this documentation (SMM) writes python notebooks for students, but does their own analyses entirely from command line. 

What do we mean "command line"? It means you are in a Linux-like environment (either actual Linux or MacOS) and you are running the programs using terminal windows. 

## The basic structure of an analysis

NOTE: All the below instructions refer to the *LSDTopoTools* command line tools, and not *lsdtopytools*. 

*LSDTopoTools* analyses are packaged into separate programs. 

If you don't have Linux, don't worry, we use [containers](https://en.wikipedia.org/wiki/OS-level_virtualisation)to create a Linux environment in your computer (see link:LSDTT_installation.html[installation instructions]).  All of our programs operate the same way:

* You call the programs (such as `lsdtt-basic-metrics` and `lsdtt-channel-extraction`) from the command line. 
* These programs work on topographic data, and they use a parameter file that tells the programs what to do with the data. 
* If you use the wrapper in *lsdviztools* then that wrapper will write the parameter file.

The basic structure looks like this:

.All *LSDTopoTools* command-line analyses work like this.


```{figure} ../../resources/basic_analysis.png
name: The basic structre of an LSDTopoTools analysis
```

### Running a typical analysis for lsdtt-basic-metrics 

In the next section we will walk you though an analysis. However, reading this will help you understand where you are going, so we recommend you read the whole thing!

* You run the program from a terminal window
* You can supply the program with:
  * a directory name
  * a parameter file name
  * both of these things
  * none of these things 
* If you don't supply a parameter filename, the program will assume the parameter file is called `LSDTT_parameters.driver`
* If the parameter file doesn't exist, you will get an error message. 
Any of the following calls to one of the programs will work, as long as your files are in the right place:

```
$ lsdtt-basic-metrics 
$ lsdtt-basic-metrics /LSDTopoTools/data/A_project
$ lsdtt-basic-metrics AParameterFile.param
$ lsdtt-basic-metrics /LSDTopoTools/data/A_project AParameterFile.param
```

* The program name (`lsdtt-basic-metrics`), the directory name (`/LSDTopoTools/data/A_project`) and the parameter file name (`AParameterFile.param`) will change but all *LSDTopoTools* calls follow this same basic structure.
* Now, all parameter files have these basic elements in them:

```
read path: /LSDTopoTools/data/A_project
write path: /LSDTopoTools/data/A_project
read fname: Data_prefix
write fname: Data_prefix
```

* *You need to change the path and fnames to reflect your data!* 

* If the `read path` and `write path` are not specified, then the program will assume the data is in the same directory as the program is being run. 

### How do I change my parameter files?


You can edit your parameter files in a text editor: this is just a program that edits plain text. *DO NOT* use a word processor. These modify file types. 

There are many options for text editors but we like:
* [Brackets](http://brackets.io/) works on any operating system. 
* [Atom](https://atom.io/) also works on any operating system. 

If you are on Windows then [pspad](http://www.pspad.com/) is also quite good. 


#### A note on read and write paths

```{IMPORTANT}
If you leave `read path` and `write path` blank, *LSDTopoTools* programs will assume the data is in the current directory. You can find out what the current directory is by typing `pwd` at the command prompt. As long as your data is in the same directory as your parameter file you won't need to bother with this section at all. 99% of *LSDTopoTools* users can skip this section. 
```

Editing read and write paths can be a bit annoying if you are moving data from place to place, so we have a python script, called `LSDTTParamfileUpdater.py` that updates the paths in the parameter file for you. The way you run that is:

. Download the script into your data folder (i.e. in the second terminal window you have open above):

```
$ wget https://raw.githubusercontent.com/LSDtopotools/LSDAutomation/master/LSDTTParamfileUpdater.py
```

. Run the file

```
$ python LSDTTParamfileUpdater.py
```

. Again, you don't need to do any of this if your data is in the same directory as your parameter file and you have left the `read path` and `write path` out of your parameter file. 

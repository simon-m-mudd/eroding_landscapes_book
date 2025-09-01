# This is the source code for the Eroding Landscapes book

## A Short Synopsis

This is a book to be used in support of a class called Eroding Landscapes, taught by Simon Mudd and Mikael Attal. The focus of the book is, broadly, geomorphology in eroding landscapes, usually driven by tectonics. 

This new book iw written using the `jupyter-book` format in order to integrate the topics in the course with working python notebooks. 


# What's new?

## Version 0.1

Version 0.1 is the initial draft of the book. It is being built out over the course of the Autumn 2025 semester. Expect many mistakes and typos.   


# A note on this documentation

You only need to read this if you plan to contribute to this documentation. 

## Building this documentation

We have an apptainer container that allows building of the documentation. 


### Apptainer on Windows

1. Open a powershell window with admin priviledges.
2. Run:
```
wsl install
```
3. Go to the Microsoft Store (search in your start menu) and download Ubuntu (we use Ubuntu 22.04)
4. Make sure you enter a password to this system you remember!
5. You can start the Ubuntu operating system from a powershell window with:
  ```
  > wsl -d Ubuntu-22.04
  ```
6. You are now on a Linux operating system inside your Windows computer. Scroll down to the linux section

#### wsl2 troubleshooting

1. wsl sometimes does something funny with a file called `/etc/resolv.conf` if you are running Ubuntu as your wsl operating system. If you are not online it will fail to create this file, and if you are online it will write this file in a way that fails to connect to the internet. Both of which cause various fatal error. 
2. To resolve this issue:
  a. First start your Ubuntu system, then write the file:

  ```
  > wsl -d Ubuntu-22.04
  > sudo nano /etc/resolv.conf
  ```
  b. *Note* if you don't use `sudo`  you won't be allowed to write the file (you will get a `permission denied` error. `sudo` gives you administrator rights, you need to remember the password you set up when you installed the Ubuntu operating system on wsl).
  c. Once you run `nano`, your file should say:
  ```
  generateResolvConf = false
  nameserver 8.8.8.8
  ```

### Apptainer on MacOS

1. The developers of this software don't use MacOS, so none of this is tested. 
2. However, you should be able to install apptainer, so [follow these instructions](https://apptainer.org/docs/admin/main/installation.html#mac) and [jump to the bit of this documentation in about Linux installation](#installing-in-linux) after you have got through the apptainer bit. 


### Apptainer in Linux (including within WSL)

You will need to go into a linux-like environment (for example using `wsl` and using the Ubuntu 22.04 distribution). From there navigate somewhere sensible and download our pre-built container:

```
$ wget https://www.geos.ed.ac.uk/~smudd/apptainer_containers/jupyter_book_container.sif
```

Start that container with:

```
$ apptainer shell jupyter_book_container.sif
```

Now clone the repository:

```
> git clone https://github.com/LSDtopotools/lsdtt-book.git
```

Go into the repository directory (`cd lsdtt-book`), and run 

```
jupyter-book build ./
```

This will build the html version of the documentation. 

## Contributing to this documentation

You are unlikeley to contribute to this documentation unless your name is Simon Mudd or Mikael Attal. But if you wish to add something, you can:

* Clone the repository.
* Make a fork.
* Commit your changes to the fork.
* Make a pull request.





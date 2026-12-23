A set of configuration files as I like 'em
==========================================

Check this out into a ~/etc directory, with all its submodules::

    cd ~
    git clone --recursive git@github.com:dvarrazzo/dotfiles.git etc

Create symlinks to the config files::

    ./etc/makelinks.sh

Generate vim help for all the plugins::

    for d in $(find ~/.vim/ -type d -name doc); do vim -c "helptags $d" -c q; done

Perfect.

Use the url ``https://github.com/dvarrazzo/dotfiles.git`` if you don't have
write permission, ``-b NAME`` to check out a different branch.


System requirements
-------------------

Install the packages required by the shell, git, vim configuration and, on a
desktop, by sway (see the notes in the file for what is not in Ubuntu)::

    cd ~/etc
    grep -v '^#' packages.txt | xargs sudo apt install -y
    grep -v '^#' sway/packages.txt | xargs sudo apt install -y

I'd rather have these local but I don't seem to find a way to make them work
correctly, so::

    # for syntastic check on js/react files
    sudo npm install -g eslint eslint-config-standard eslint-plugin-promise \
        eslint-plugin-react eslint-plugin-standard jsonlint

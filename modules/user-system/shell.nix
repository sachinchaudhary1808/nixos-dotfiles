{ pkgs, ... }:
let
  myAliases = {
    nixupdate = "sudo nixos-rebuild switch";
    u = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles/";
    uf = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles/ --fast";
    nixgen = "sudo nix-env -p /nix/var/nix/profiles/system --list-generations";
    ns = "nix-shell -p";
    nr = "nix run";
    v = "nvim";
    sv = "sudo nvim";
    ":q" = "exit";
    #z
    cd = "z";
    cdi = "zi";
    gp = "git push -u origin main";
    npi = "nix profile install";
    h = "htop";
    gc = "git commit -m";
    vup = "nix profile upgrade nvim";
    o = "xdg-open";
    fo = "o $(fzf)";
    zo = "zeditor $(fzf)";

  };
in
{
  programs.bash = {
    enable = true;
    enableCompletion = true;

    initExtra = ''
            # nitch
             colorscript random
            echo "DO IT FOR FUN!"
      #      if [ -f $HOME/.bashrc-personal ]; then
       #       source $HOME/.bashrc-personal
        #    fi


    '';
    bashrcExtra = ''
            export MANPAGER="$(which nvim >/dev/null 2>&1 && echo 'nvim +Man!' || echo 'less')"

            function y() {
      	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
      	yazi "$@" --cwd-file="$tmp"
      	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
      		builtin cd -- "$cwd"
      	fi
      	rm -f -- "$tmp"
      }

      export FZF_DEFAULT_COMMAND="fd --type f --exclude '.*'"
      export PATH="$HOME/.config/emacs/bin:$PATH"


      source ~./env_vars

    '';

    shellAliases = myAliases;
  };
  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
  };

}

{ pkgs, ... }: {
  programs.ranger = {
    enable = true;
    mappings = {
      es = "shell detach $TERMINAL";
      ee = "shell detach $TERMINAL -e nvim";
      et = "shell detach $TERMINAL -e btop";
      en = "shell detach $TERMINAL -e ranger";
      el = "shell detach $TERMINAL -e lazygit";
      ei = "shell detach feh -F .";
      ef = "shell -p stat %f";
      ed = "console zoxide_cd%space";
      er = "chain source ~/.config/ranger/rc.conf; eval fm.rifle.reload_config()";
    };
    rifle = [
      # === file view ===
      {
          condition = "mime ^text/html,            label preview";
          command = " detach firefox       -- \"$@\"";
      }
      {
          condition = "mime ^text,                 label editor";
          command = " detach $TERMINAL -e nvim -- \"$@\"";
      }
      {
          condition = "mime ^application/x-sh,     label editor";
          command = " detach $TERMINAL -e nvim -- \"$@\"";
      }
      {
          condition = "mime ^application/x-tex,    label editor";
          command = " detach $TERMINAL -e nvim -- \"$@\"";
      }
      {
          condition = "mime ^text,                 label simple";
          command = " detach $TERMINAL -e vim  -- \"$@\"";
      }
      {
          condition = "mime ^application/x-sh,     label simple";
          command = " detach $TERMINAL -e vim  -- \"$@\"";
      }
      {
          condition = "mime ^text,                 label visual";
          command = " detach zeditor       -- \"$@\"";
      }
      {
          condition = "mime ^application/x-sh,     label visual";
          command = " detach zeditor       -- \"$@\"";
      }
      {
          condition = "mime ^text,                 label alter";
          command = " detach emacs         -- \"$@\"";
      }
      {
          condition = "mime ^application/x-sh,     label alter";
          command = " detach emacs         -- \"$@\"";
      }
      {
          condition = "mime ^text,                 label pager";
          command = " less                 -- \"$@\"";
      }
      {
          condition = "mime ^application/x-sh,     label pager";
          command = " less                 -- \"$@\"";
      }
      {
          condition = "mime ^image,";
          command = " detach feh           -- \"$@\"";
      }
      {
          condition = "mime ^audio,";
          command = " detach $TERMINAL -e mpv  -- \"$@\"";
      }
      {
          condition = "mime ^application/pdf,      label common";
          command = " detach evince        -- \"$@\"";
      }
      {
          condition = "mime ^application/pdf,      label simple";
          command = " detach evince        -- \"$@\"";
      }
      # === execute ===
      {
          condition = "ext org";
          command = " detach emacs         -- \"$@\"";
      }
      {
          condition = "name ^(GNUmakefile|makefile|Makefile)$";
          command = " make -f \"$1\"";
      }

      {
          condition = "mime ^application/x-executable,";
          command = " pause $@";
      }
      {
          condition = "mime ^application/x-pie-executable,";
          command = " pause $@";
      }

      {
          condition = "mime ^text/x-sh,            label execute";
          command = " pause $@";
      }
      {
          condition = "mime ^text/x-shellscript,   label execute";
          command = " pause $@";
      }
      {
          condition = "mime ^application/x-sh,     label execute";
          command = " pause $@";
      }
      {
          condition = "mime ^text/x-python,        label execute";
          command = " pause python3 \"$@\"";
      }
      {
          condition = "mime ^text/x-python3,       label execute";
          command = " pause python3 \"$@\"";
      }
      {
          condition = "mime ^text/javascript,      label execute";
          command = " pause node \"$@\"";
      }
      {
          condition = "mime ^text/x-dockerfile,    label execute";
          command = " pause docker compose -f \"$@\" up --build -d";
      }
      {
          condition = "mime ^application/javascript,   label execute";
          command = " pause node \"$@\"";
      }
      {
          condition = "mime ^application/x-javascript, label execute";
          command = " pause node \"$@\"";
      }
      {
          condition = "mime ^application/x-executable,";
          command = " detach $@";
      }
      {
          condition = "mime ^application/x-pie-executable,";
          command = " detach $@";
      }

      {
          condition = "mime ^text/x-sh,            label execute";
          command = " detach $@";
      }
      {
          condition = "mime ^text/x-shellscript,   label execute";
          command = " detach $@";
      }
      {
          condition = "mime ^application/x-sh,     label execute";
          command = " detach $@";
      }
      {
          condition = "mime ^text/x-python,        label execute";
          command = " detach python3 \"$@\"";
      }
      {
          condition = "mime ^text/x-python3,       label execute";
          command = " detach python3 \"$@\"";
      }
      {
          condition = "mime ^text/javascript,      label execute";
          command = " detach node \"$@\"";
      }
      {
          condition = "mime ^text/x-dockerfile,    label execute";
          command = " detach docker compose -f \"$@\" up --build -d";
      }
      {
          condition = "mime ^application/javascript,   label execute";
          command = " detach node \"$@\"";
      }
      {
          condition = "mime ^application/x-javascript, label execute";
          command = " detach node \"$@\"";
      }
      {
          condition = "mime ^application/zip,      label extract";
          command = " detach unzip         -- \"$@\"";
      }
      # === default ===
      {
          condition = "mime ^image,";
          command = " detach firefox       -- \"$@\"";
      }
      {
          condition = "mime ^audio,";
          command = " detach firefox       -- \"$@\"";
      }
      {
          condition = "mime ^application,";
          command = " detach firefox       -- \"$@\"";
      }
      {
          condition = "else, has xdg-open";
          command = " detach xdg-open      -- \"$@\"";
      }
    ];
  };
}

{pkgs, ...}: {
  xdg = {
    enable = true;
    mime.enable = true;
    mimeApps = {
      enable = true;
      associations.added = {
        "application/pdf" = ["org.gnome.Evince.desktop"];
        "image/jpeg" = ["org.gnome.Loupe.desktop"];
        "image/png" = ["org.gnome.Loupe.desktop"];
        "audio/mpeg" = ["org.gnome.Rhythmbox3.desktop"];
        "x-scheme-handler/http" = ["firefox.desktop"];
        "x-scheme-handler/https" = ["firefox.desktop"];
        "text/html" = ["firefox.desktop"];
        "text/plain" = ["org.gnome.gedit.desktop"];
      };
      defaultApplications = {
        "application/pdf" = ["org.gnome.Evince.desktop"];
        "image/jpeg" = ["org.gnome.Loupe.desktop"];
        "image/png" = ["org.gnome.Loupe.desktop"];
        "audio/mpeg" = ["org.gnome.Rhythmbox3.desktop"];
        "x-scheme-handler/http" = ["firefox.desktop"];
        "x-scheme-handler/https" = ["firefox.desktop"];
        "text/html" = ["firefox.desktop"];
        "text/plain" = ["org.gnome.gedit.desktop"];
      };
    };
    configFile."mimeapps.list".force = true;
    portal = {
      enable = true;
      extraPortals = [pkgs.xdg-desktop-portal-hyprland];
      configPackages = [pkgs.hyprland];
    };
    configFile."Thunar/uca.xml" = {
      force = true;
      text = ''
        <?xml version="1.0" encoding="UTF-8"?>
        <actions>
          <action>
            <icon>com.mitchellh.ghostty</icon>
            <name>Open Ghostty Here</name>
            <submenu></submenu>
            <unique-id>1700000000000001-1</unique-id>
            <command>ghostty --working-directory=%f</command>
            <description>Open Ghostty in this folder</description>
            <range></range>
            <patterns>*</patterns>
            <startup-notify/>
            <directories/>
          </action>
         <action>
            <icon>archive-extract</icon>
            <name>Extract Here (7z)</name>
            <submenu></submenu>
            <unique-id>1700000000000002-1</unique-id>
            <command>ghostty --gtk-single-instance=false -e 7zz x -y -o%d %f</command>
            <description>Extract the archive into the current folder</description>
            <range></range>
            <patterns>*.7z;*.zip;*.rar;*.tar;*.gz;*.tgz;*.xz;*.txz;*.bz2;*.tbz2;*.zst;*.iso;*.cab;*.arj;*.lzma</patterns>
            <other-files/>
          </action>

          <action>
            <icon>archive-extract</icon>
            <name>Extract to Folder (7z)</name>
            <submenu></submenu>
            <unique-id>1700000000000003-1</unique-id>
            <command>ghostty --gtk-single-instance=false -e sh -c 'd=$(printf "%%s" "$1" | sed "s/\.[^.]*$//"); 7zz x -y -o"$d" "$1"' _ %f</command>
            <description>Extract the archive into a folder named after it</description>
            <range></range>
            <patterns>*.7z;*.zip;*.rar;*.tar;*.gz;*.tgz;*.xz;*.txz;*.bz2;*.tbz2;*.zst;*.iso;*.cab;*.arj;*.lzma</patterns>
            <other-files/>
          </action>
        </actions>
      '';
    };
  };
}

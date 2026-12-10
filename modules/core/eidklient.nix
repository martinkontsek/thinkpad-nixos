{ inputs, ... }: {
  imports = [ inputs.eidklient.nixosModules.default ];

  programs.eidklient.enable = true;
  programs.disig-web-signer.enable = true;
  programs.dlauncher2.enable = true;
  programs.eidklient.systemLibraries = true;

}
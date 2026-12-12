 { ... }:
 {
   programs.nh = {
     enable = true;
     clean.enable = false;
     clean.extraArgs = "--keep-since 4d --keep 3";
     flake = "/home/mutate/projects/nixos"; # sets NH_OS_FLAKE variable for you
   };
 }

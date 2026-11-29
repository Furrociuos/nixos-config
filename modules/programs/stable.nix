{ stable, ... }:

{
  home.packages = with stable; [
    gearlever
    audacity
    udiskie
  ];
}

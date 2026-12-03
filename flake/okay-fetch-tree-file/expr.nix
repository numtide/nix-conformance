let
  url = "file://${toString ./b.txt}";
  attrs = builtins.fetchTree { type = "file"; inherit url; };
in
{ inherit (attrs) narHash; names = builtins.attrNames attrs; data = builtins.readFile attrs; path = attrs.outPath; }

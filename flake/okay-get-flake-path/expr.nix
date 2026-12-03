let f = builtins.getFlake (toString ./b); in
{ inherit (f) v lastModified narHash; names = builtins.attrNames f; viaScheme = (builtins.getFlake "path:${toString ./b}").v; }

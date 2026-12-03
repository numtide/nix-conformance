let f = builtins.getFlake "file://${toString ./b.tar.gz}"; in
{ inherit (f) v lastModified narHash; names = builtins.attrNames f; }

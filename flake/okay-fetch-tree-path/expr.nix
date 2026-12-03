let attrs = builtins.fetchTree { type = "path"; path = toString ./b; }; in
{ inherit (attrs) lastModified lastModifiedDate narHash; names = builtins.attrNames attrs; path = attrs.outPath; viaString = (builtins.fetchTree "path:${toString ./b}").narHash; }

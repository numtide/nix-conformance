let
  url = "file://${toString ./b.tar.gz}";
  attrs = builtins.fetchTree { type = "tarball"; inherit url; };
  string = builtins.fetchTree url;
in
{
  inherit (attrs) lastModified lastModifiedDate narHash;
  names = builtins.attrNames attrs;
  file = builtins.readFile (attrs + "/file");
  same = string.outPath == attrs.outPath;
  path = attrs.outPath;
}

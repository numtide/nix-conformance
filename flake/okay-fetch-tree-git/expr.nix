let
  url = "file://${toString ./b}";
  attrs = builtins.fetchTree { type = "git"; inherit url; };
  string = builtins.fetchTree "git+${url}";
  tag = builtins.fetchTree { type = "git"; inherit url; ref = "refs/tags/v1"; };
in
{
  inherit (attrs) rev shortRev lastModified lastModifiedDate narHash submodules;
  names = builtins.attrNames attrs;
  file = builtins.readFile (attrs + "/file");
  same = [ (string.outPath == attrs.outPath) (tag.rev == attrs.rev) ];
  path = attrs.outPath;
}

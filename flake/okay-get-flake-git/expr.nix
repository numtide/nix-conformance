let
  url = "git+file://${toString ./b}";
  head = builtins.getFlake url;
  tag = builtins.getFlake "${url}?ref=refs/tags/v1";
  rev = builtins.getFlake "${url}?ref=refs/tags/v1&rev=${tag.rev}";
in
{ head = { inherit (head) v rev revCount shortRev lastModified narHash; }; tag = { inherit (tag) v rev; }; rev = rev.v; names = builtins.attrNames head; }

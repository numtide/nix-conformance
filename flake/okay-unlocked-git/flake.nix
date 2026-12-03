{
  inputs.b.url = "git+file://@work@/b";
  outputs = { self, b }: { result = { inherit (b) rev shortRev revCount lastModified lastModifiedDate narHash; names = builtins.attrNames b; v = b.v; path = b.outPath; }; };
}

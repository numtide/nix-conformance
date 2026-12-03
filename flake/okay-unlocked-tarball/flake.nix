{
  inputs.b.url = "file://@work@/b.tar.gz";
  outputs = { self, b }: { result = { inherit (b) lastModified lastModifiedDate narHash v; names = builtins.attrNames b; path = b.outPath; }; };
}

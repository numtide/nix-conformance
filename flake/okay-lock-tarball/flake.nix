{
  inputs.b.url = "file://@work@/b.tar.gz";
  inputs.c.url = "tarball+file://@work@/b.tar.gz";
  outputs = { self, b, c }: { result = b.v; };
}

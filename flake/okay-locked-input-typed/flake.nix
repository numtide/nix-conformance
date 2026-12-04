{
  inputs.b = { type = "tarball"; url = "file://@work@/b.tar.gz"; dir = ""; };
  outputs = { self, b }: { result = b.v; };
}

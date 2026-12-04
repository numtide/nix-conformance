{
  inputs.f = { type = "file"; url = "file://@work@/b.tar.gz"; flake = false; };
  inputs.t = { type = "tarball"; url = "file://@work@/b.tar.gz"; };
  inputs.g = { type = "git"; url = "file://@work@/b"; };
  inputs.p = { type = "git"; url = "@work@/b"; };
  outputs = { self, f, t, g, p }: { result = t.v; };
}

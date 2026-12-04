{
  inputs.lower = { url = "file://@work@/b.tar.gz"; flake = false; };
  inputs.upper = { url = "file://@work@/B.TAR.GZ"; flake = false; };
  inputs.query = { url = "file://@work@/b.tar.gz?x=1"; flake = false; };
  outputs = { self, lower, upper, query }: { result = builtins.readFile (lower + "/file"); };
}

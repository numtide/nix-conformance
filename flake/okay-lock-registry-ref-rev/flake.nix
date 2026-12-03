{
  inputs.byRef.url = "b/stable";
  inputs.byBoth.url = "flake:b/stable/@rev@";
  outputs = { self, byRef, byBoth }: { result = [ byRef.v byBoth.v ]; };
}

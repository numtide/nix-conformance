{
  inputs.b = { type = "path"; path = "./b"; };
  outputs = { self, b }: { result = b.v; };
}

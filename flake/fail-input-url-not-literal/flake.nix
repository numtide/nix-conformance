{
  inputs.b.url = "path:" + "./b";
  outputs = { self, b }: { result = b.v; };
}

{
  inputs.b.url = "path:@work@/b";
  outputs = { self, b }: { result = b.v; };
}

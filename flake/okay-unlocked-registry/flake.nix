{
  outputs = { self, b }: { result = { inherit (b) rev v; }; };
}

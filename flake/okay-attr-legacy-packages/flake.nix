{
  outputs = { self }: {
    legacyPackages.x86_64-linux.x = "legacyPackages";
    x = "bare";
  };
}

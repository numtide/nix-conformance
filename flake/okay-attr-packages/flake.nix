{
  outputs = { self }: {
    packages.x86_64-linux.x = "packages";
    legacyPackages.x86_64-linux.x = "legacyPackages";
    x = "bare";
  };
}

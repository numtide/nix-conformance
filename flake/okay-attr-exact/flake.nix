{
  outputs = { self }: {
    packages.x86_64-linux.x = "packages";
    x = "bare";
  };
}

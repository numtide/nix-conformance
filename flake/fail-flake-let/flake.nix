let
  result = 1;
in
{
  outputs = { self }: { inherit result; };
}

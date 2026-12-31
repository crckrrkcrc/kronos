unit ExArmGrammar;
{$mode objfpc}{$H+}
interface

{ FileOp. The stream and immutable blocks belong to the current invocation.
  agFind takes a path and an environment key in TArmFileRequest.Path/Buffer.
  agTryFind also accepts BIN. On lookup failure it returns the negated
  file error without opening a stream. On success both return its size.
  agRead copies Count bytes to Buffer. agSave returns the index of a new
  block, agFetch copies it to Buffer if it fits and returns its size. }
const
  agFind = 200;
  agRead = 201;
  agClose = 202;
  agSave = 203;
  agFetch = 204;
  agTryFind = 205;

implementation
end.

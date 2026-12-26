unit ExFileSystem;
{$mode objfpc}{$H+}
interface
uses osFileSystem;

{ Compatibility name for the shell and existing BIO clients. }
type TXDFileSystem = osFileSystem.TExcVolume;

implementation
end.

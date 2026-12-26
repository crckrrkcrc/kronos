program TestGuestHeap;
{$mode objfpc}{$C+}
uses ExGuestHeap;
var User,Other: TGuestHeap;
    Top,A,B,C,D: Integer;
begin
  Top := 100;
  User.Init; Other.Init;
  User.Credit := 12; User.Limit := 12;
  Other.Credit := 4;
  A := User.Obtain(Top,20,3,0);
  B := User.Obtain(Top,20,4,0);
  C := User.Obtain(Top,20,5,0);
  Assert((Top=88) and (A=97) and (B=93) and (C=88));
  Assert(User.Valid(B,4) and not User.Valid(B,3));
  Assert(User.Obtain(Top,20,1,0)=0);
  User.Release(A); User.Release(C); User.Release(B);
  User.Release(B);
  Assert((User.Used=0) and (User.Reserved=12));
  Assert(User.Obtain(Top,20,12,0)=88);
  Assert(Other.Obtain(Top,20,4,0)=84);
  Assert(not Other.Valid(88,12));
  D := User.Obtain(Top,20,7,12);
  Assert(D=77);
  User.Release(88);
  Assert((User.Used=7) and User.Valid(D,7));
  Assert(User.Obtain(Top,20,3,8)=0);
  User.Release(D);
  User.Limit := -1;
  Assert(User.Obtain(Top,76,18,0)=0);
  Assert((Top=77) and (User.Used=0) and Other.Valid(84,4));
  WriteLn('Guest heap OK');
end.

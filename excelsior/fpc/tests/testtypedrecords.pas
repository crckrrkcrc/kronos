program TestTypedRecords;
{$mode objfpc}{$H+}{$C+}
uses ExBcDef;

var
  Mesh: T_Group;
  Triangle: T_TRIANGLE;
begin
  SetLength(Mesh.f_line,1);
  Mesh.f_line[0].f_xyz[K_X] := 17;
  Mesh.f_line[0].f_XYZ_case[K_X] := 23;
  Assert(Mesh.f_line[0].f_xyz[K_X]=17);
  Assert(Mesh.f_line[0].f_XYZ_case[K_X]=23);
  SetLength(Mesh.f_surf,1);
  Mesh.f_surf[0] := @Triangle;
  Triangle.f_ngbr[2] := @Triangle;
  Mesh.f_surf[0]^.f_ngbr[2]^.f_color := 7;
  Assert(Triangle.f_color=7);
  WriteLn('Typed record fields, dynamic arrays and forward pointers OK');
end.

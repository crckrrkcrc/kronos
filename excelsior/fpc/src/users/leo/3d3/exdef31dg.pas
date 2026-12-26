unit Exdef31dg;
{$mode objfpc}{$H+}
interface
uses ExKronos;
type TExStringBuffer = array of TExChar;
const
  K_X = 0;
  K_Y = 1;
  K_Z = 2;
  K_W = 3;
  K_a = 70;
  K_b = 10;
  K_SS = 360;
  K_iSCALE = 1024;
type
  T_VECTOR = array[0..2] of Single;
  T_TOP = array[0..3] of TExInteger;
  T_INT = record
    f_val: TExInteger;
    f_ref: TExInteger
  end;
  T_POLYGON = record
    f_color: TExInteger;
    f_intc: TExInteger;
    f_norm: T_VECTOR;
    f_tops: array[0..2] of TExInteger;
    f_refs: array[0..2] of TExInteger;
    f_case: TExInteger;
    f_next: TExInteger;
    f_ref: TExInteger
  end;
  T_OBJECT = record
    f_name: TExStringBuffer;
    f_scale: TExInteger;
    f_box: T_TOP;
    f_cen: T_TOP;
    f_tri: TExInteger;
    f_top: TExInteger;
    f_poly: array of T_POLYGON;
    f_body: array of T_TOP;
    f_ints: array of T_INT;
    f_norms: array of T_VECTOR;
    f_image: array of T_TOP
  end;
implementation
end.

program TestRoutines;
{$mode objfpc}{$H+}
uses ExPartsBMG, ExPartsPmPUP, SysUtils, ExValues, ExPartsBIO, ExPartsStrings, ExPartsTskArgs,
     ExPartsStdIO, ExPartsKeyboard, ExPartsTerminal;

type
  TServices = class(TImports)
    Done,Error,Path: ICell;
    Trace: RawByteString;
    Bells: Integer;
    procedure Require(const Names: array of string); override;
    function Lookup(const Name: string): ICell; override;
    function NewValue(const Name: string): ICell; override;
    function Call(const Name: string; const A: array of ICell): ICell; override;
  end;

procedure Check(Ok: Boolean; const Where: string);
begin
  if not Ok then raise Exception.Create(Where);
end;

procedure TServices.Require(const Names: array of string);
var S: string;
begin
  for S in Names do
    case S of
      'Strings.copy','Strings.iscan','tskArgs.string','BIO.done','BIO.error',
      'BIO.ename','defKeyboard._bell','Keyboard.ioctl','StdIO.writeln',
      'Terminal.WriteString','Terminal.WriteLn': ;
    else raise EMxFault.Create(S);
    end;
end;

function TServices.Lookup(const Name: string): ICell;
begin
  case Name of
    'BIO.done': Result := Done;
    'BIO.error': Result := Error;
    'BIO.ename': Result := Path;
    'defKeyboard._bell': Result := Num(7);
  else raise EMxFault.Create(Name);
  end;
end;

function TServices.NewValue(const Name: string): ICell;
begin
  Result := nil;
  raise EMxFault.Create(Name);
end;

function TServices.Call(const Name: string; const A: array of ICell): ICell;
begin
  Result := nil;
  case Name of
    'Strings.copy': Result := ExPartsStrings.Invoke('copy',Self,A);
    'Terminal.WriteString': Trace := Trace+A[0].V.AsText;
    'Terminal.WriteLn': Result := ExPartsStdIO.Invoke('WriteLn',Self,[]);
    'StdIO.writeln': Trace := Trace+#10;
    'Keyboard.ioctl': begin
      Check(A[0].V.N=7,'operation');
      Bells := A[1].V.N;
    end;
    'tskArgs.string': begin
      Result := Bool(A[0].V.AsText='ofs');
      if Result.V.Truth then A[1].V.Put(TextValue('42'));
    end;
    'Strings.iscan': begin
      A[0].V.N := StrToInt(A[1].V.AsText);
      A[3].V.Put(Bool(True));
    end;
  else raise EMxFault.Create(Name);
  end;
end;

procedure TestGraphics;
var X,Y,B: ICell;
begin
  Check(ExPartsBMG.Invoke('_sqrt',nil,[Num(0)]).V.N=0,'sqrt zero');
  Check(ExPartsBMG.Invoke('_sqrt',nil,[Num(24)]).V.N=5,'rounded sqrt');
  Check(ExPartsBMG.Invoke('_muldiv',nil,[Num(12),Num(7),Num(5)]).V.N=16,'muldiv');
  B := Scalar('BLOCK');
  B.V.AddField('x',Num(10));
  B.V.AddField('y',Num(20));
  B.V.AddField('w',Num(5));
  B.V.AddField('h',Num(3));
  X := Num(-1);
  Y := Num(23);
  Check(not ExPartsPmPUP.Invoke('inblock',nil,[Num(14),Y,B]).V.Truth,'exclusive edge');
  ExPartsPmPUP.Invoke('clipinto',nil,[X,Y,B]);
  Check((X.V.N=10) and (Y.V.N=22),'clipinto');
  Check(ExPartsPmPUP.Invoke('inblock',nil,[X,Y,B]).V.Truth,'clipped point');
end;

var H: TServices;
    N: ICell;
begin
  TestGraphics;
  H := TServices.Create;
  try
    H.Done := Bool(True);
    H.Error := Num(0);
    H.Path := Vector(6,Character(0));
    ExPartsBIO.Invoke('errorn',H,[TextValue('missing'),Num(143)]);
    Check(not H.Done.V.Truth and (H.Error.V.N=143) and (H.Path.V.AsText='missi'),'errorn');
    Check(ExPartsStrings.Invoke('len',nil,[H.Path]).V.N=5,'len');
    ExPartsTerminal.Invoke('Show',H,[H.Path]);
    Check(H.Trace='missi'#10,'Show');
    ExPartsKeyboard.Invoke('bell',H,[Num(-2)]);
    Check(H.Bells=1,'bell default');
    ExPartsKeyboard.Invoke('bell',H,[Num(3)]);
    Check(H.Bells=3,'bell count');
    N := Num(0);
    Check(ExPartsTskArgs.Invoke('number',H,[TextValue('ofs'),N]).V.Truth and
          (N.V.N=42),'number');
    Check(not ExPartsTskArgs.Invoke('number',H,[TextValue('bad'),N]).V.Truth,'missing');
    try
      ExPartsTerminal.Invoke('Show',nil,[H.Path]);
      Halt(2);
    except
      on EMxFault do ;
    end;
    WriteLn('Procedure calls across BIO, Strings, Terminal, StdIO, Keyboard and tskArgs OK');
  finally
    H.Free;
  end;
end.

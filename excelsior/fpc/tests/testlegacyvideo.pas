program TestLegacyVideo;
{$mode objfpc}{$H+}{$assertions on}
uses ExLegacyVideo;

var Surface: TLegacyVideo;
begin
  Surface:=TLegacyVideo.Create;
  try
    with Surface do begin
      Line(-100,0,900,0);
      Assert((Pixel(0,0)=2) and (Pixel(799,0)=2));
      Assert(Pixel(400,1)=0);
      Mode:=0;
      Line(10,10,10,30);
      Assert(Pixel(10,20)=2);
      Line(10,30,10,10);
      Assert(Pixel(10,20)=0);
      Circle(30,30,8);
      Assert((Pixel(38,30)=2) and (Pixel(30,34)=2));
      Circle(30,30,8);
      Assert((Pixel(38,30)=0) and (Pixel(30,34)=0));
      Mode:=1;
      Rect(5,260,25,240);
      Assert((Pixel(5,251)=2) and (Pixel(5,239)=0));
      Track(10,245,20,245,4,1,False);
      Assert((Pixel(15,247)=3) and (Pixel(15,248)=2));
      Track(10,245,20,245,4,1,True);
      Assert(Pixel(15,247)=2)
    end
  finally
    Surface.Free
  end;
  WriteLn('Legacy video clipping, complement and tracks OK')
end.

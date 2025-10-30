program RandomWalker;

{$mode objfpc}{$H+}
uses Classes, SysUtils, fpjson, jsonparser;

var
  line: string;
  firstTick: boolean = True;
  data, cfg: TJSONData;
  widthData, heightData: TJSONData;
  widthStr, heightStr: string;

function RandMove: string;
var r: Integer;
begin
  r := Random(4);
  case r of
    0: Result := 'N';
    1: Result := 'S';
    2: Result := 'E';
    else Result := 'W';
  end;
end;

begin
  RandSeed := 1;
  while not EOF do
  begin
    ReadLn(line);
    try
      data := GetJSON(line);
    except
      on E: Exception do continue;
    end;
    if firstTick then
    begin
      cfg := data.FindPath('config');
      widthData := nil; heightData := nil;
      if Assigned(cfg) then
      begin
        widthData := cfg.FindPath('width');
        heightData := cfg.FindPath('height');
      end;
      if Assigned(widthData) then widthStr := IntToStr(widthData.AsInteger) else widthStr := '?';
      if Assigned(heightData) then heightStr := IntToStr(heightData.AsInteger) else heightStr := '?';
      WriteLn(StdErr, 'Random walker (Pascal) launching on a ' + widthStr + 'x' + heightStr + ' map');
      Flush(StdErr);
    end;
    WriteLn(RandMove);
    Flush(Output);
    firstTick := False;
    data.Free;
  end;
end.

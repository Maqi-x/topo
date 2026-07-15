{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
unit TopoUtils;

interface
uses
    SysUtils;
type
    TStringArray = specialize TArray<String>;

function  GetIndex(count: Integer; arg: String; var index: Integer): Boolean;
procedure PopAt(var arr: TStringArray; index: Integer);

implementation

function GetIndex(count: Integer; arg: String; var index: Integer): Boolean;
var
    num: Integer;
begin
    try
        num := StrToInt(arg);
        if num > count then
        begin
            WriteLn('out of range');
            Exit(false);
        end;

        index := num - 1;
        Result := true;
    except
        on E : EConvertError do
        begin
            Writeln('expected an integer');
            Result := false;
        end;
    end;
end;

procedure PopAt(var arr: TStringArray; index: Integer);
var
    i: Integer;
begin
    for i := index to Length(arr) - 2 do
        arr[i] := arr[i + 1];

    SetLength(arr, Length(arr) - 1);
end;

end.

{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
{$ifdef MSWINDOWS} {$apptype CONSOLE} {$endif}

program topo;

procedure Hello();
begin
  WriteLn('Hi!');
end;

begin
  WriteLn('Hello world!');
  Hello;
end.

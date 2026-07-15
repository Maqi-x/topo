{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
{$ifdef MSWINDOWS} {$apptype CONSOLE} {$endif}

program topo;
uses
    SysUtils,
    StrUtils,
    TopoUtils;
var
    todos: Array of String;

procedure ShowHelp;
begin
    WriteLn('Available commands:');
    WriteLn('1. add  - Adds a TODO');
    WriteLn('2. rem  - Removes a TODO');
    WriteLn('3. show - Shows a TODO');
    WriteLn('4. list - Lists all TODOs');
    WriteLn('5. help - Shows this help message');
end;

procedure Add(farg: String);
begin
    if farg = '' then
    begin
        WriteLn('Usage:');
        WriteLn('add <description>');
        Exit;
    end;

    SetLength(todos, Length(todos)+1);
    todos[High(todos)] := farg;
end;

procedure Rem(args: Array of String);
var
    ok: Boolean;
    idx: Integer;

    procedure Usage();
    begin
        WriteLn('Usage');
        WriteLn('rem <index>');
    end;

begin
    if Length(args) <> 1 then
        begin; Usage; Exit; end;

    ok := GetIndex(Length(todos), args[0], idx);
    if not ok then Exit;

    PopAt(todos, idx);
end;

procedure Show(args: Array of String);
var
    ok: Boolean;
    idx: Integer;

    procedure Usage();
    begin
        WriteLn('Usage');
        WriteLn('show <index>');
    end;

begin
    if Length(args) <> 1 then
        begin; Usage; Exit; end;

    ok := GetIndex(Length(todos), args[0], idx);
    if not ok then Exit;

    WriteLn(todos[idx]);
end;

procedure List;
var
    i: Integer;
begin
    i := 0;
    while i < Length(todos) do
    begin
        WriteLn(i+1, '. ', todos[i]);
        i += 1;
    end;
end;

var
    line: String;
    cmd:  String;
    argv: Array of String;
    args: Array of String;
    argc: Integer;
    farg: String;
begin
    todos := nil; { for some reason it's required }

    WriteLn('Welcome to topo, a useless todo list app');
    WriteLn('(i am really bored so i''m making random things)');
    WriteLn('- - - - - - - - - - - - - - - - - - - - - - - - -');
    ShowHelp;

    while true do
    begin
        while true do
        begin
            Write('> ');
            ReadLn(line);
            if line = '' then
                continue;

            argv := SplitString(line, ' ');
            argc := Length(argv);
            if argc <> 0 then
                break;
        end;

        cmd  := LowerCase(argv[0]);
        farg := ''.Join(' ', argv[1 .. High(argv)]);
        { args := argv[1 .. argc - 1]; } { i have no idea why but it doesn't compile }
        args := Copy(argv, 1, argc - 1);
        case cmd of
            'add',  '1': Add(farg);
            'rem',  '2': Rem(args);
            'show', '3': Show(args);
            'list', '4': List;
            'help', '5': ShowHelp;
            else begin
                WriteLn('Unknown command!');
                ShowHelp;
                continue;
            end;
        end;
    end;
end.

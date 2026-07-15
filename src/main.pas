{$ifdef FPC} {$mode objfpc}{$H+}{$J-} {$endif}
{$ifdef MSWINDOWS} {$apptype CONSOLE} {$endif}

program topo;
uses
    StrUtils;

procedure ShowHelp;
begin
    WriteLn('Available commands:');
    WriteLn('1. add  - Adds a TODO');
    WriteLn('2. rem  - Removes a TODO');
    WriteLn('3. show - Shows a TODO');
    WriteLn('4. list - Lists all TODOs');
    WriteLn('5. help - Shows this help message');
end;

var
    line:  String;
    cmd:   String;
    argv:  Array of String;
    argc:  Integer;
    todos: Array of String;
    i:     Integer;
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
            ReadLn(line);
            if line = '' then
                continue;

            argv := SplitString(line, ' ');
            argc := Length(argv);
            if argc <> 0 then
                break;
        end;

        cmd  := LowerCase(argv[0]);
        case cmd of
            'add', '1': begin
                SetLength(todos, Length(todos)+1);
                todos[High(todos)] := argv[1];
            end;
            'rem', '2': begin
            end;
            'show', '3': begin
            end;
            'list', '4': begin
                i := 0;
                while i < Length(todos) do
                begin
                    WriteLn(i+1, '. ', todos[i]);
                    i += 1;
                end;
            end;
            'help', '5': ShowHelp;
            else begin
                WriteLn('Unknown command!');
                ShowHelp;
                continue;
            end;
        end;
    end;
end.

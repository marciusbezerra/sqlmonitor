unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, IBSQLMonitor;

type
  TForm1 = class(TForm)
    IBSQLMonitor1: TIBSQLMonitor;
    RichEdit1: TRichEdit;
    procedure IBSQLMonitor1SQL(EventText: String; EventTime: TDateTime);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.IBSQLMonitor1SQL(EventText: String; EventTime: TDateTime);
begin
  if Assigned(RichEdit1) then
    RichEdit1.Lines.Add(TimeToStr(Now) + ': ' + EventText);
end;

end.

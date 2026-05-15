program ProjetoTarefasClient;

uses
  Vcl.Forms,
  Main.Form in 'Forms\Main.Form.pas' {FrmMain},
  TaskInput.Form in 'Forms\TaskInput.Form.pas' {FrmTaskInput},
  StatusInput.Form in 'Forms\StatusInput.Form.pas' {FrmStatusInput},
  Api.Service in 'Services\Api.Service.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmMain, FrmMain);
  Application.Run;
end.
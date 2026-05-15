program ProjetoTarefasAPI;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  Winapi.ActiveX,
  Data.Win.ADODB,
  Data.DB,
  Horse,
  Horse.Jhonson,
  Horse.CORS,
  Task.Controller in 'Controllers\Task.Controller.pas',
  Stats.Controller in 'Controllers\Stats.Controller.pas',
  Task.Factory in 'Factory\Task.Factory.pas',
  Connection.Factory in 'Data\Connection.Factory.pas',
  Task.Model in 'Model\Task.Model.pas',
  Task.Stats in 'Model\Task.Stats.pas',
  Task.Repository.Intf in 'Repository\Task.Repository.Intf.pas',
  Task.Repository in 'Repository\Task.Repository.pas',
  Task.Service.Intf in 'Service\Task.Service.Intf.pas',
  Task.Service in 'Service\Task.Service.pas';

begin
  CoInitialize(nil);
  try
    try
      THorse.Use(CORS);
      THorse.Use(Jhonson);

      TTaskController.RegistrarRotas;
      TStatsController.RegistrarRotas;

      THorse.Listen(9000,
        procedure
        begin
          Writeln('Servidor rodando em http://localhost:9000');
        end);

      Readln;
    except
      on E: Exception do
      begin
        Writeln('Nao foi possivel iniciar a API. Detalhes: ' + chr(13) + E.Message);
        Readln;
      end;
    end;
  finally
    CoUninitialize;
  end;
end.
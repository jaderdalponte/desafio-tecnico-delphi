unit Stats.Controller;

interface

type
  TStatsController = class
  public
    class procedure RegistrarRotas;
  end;

implementation

uses
  System.SysUtils, System.JSON, Horse, Task.Factory, Task.Service.Intf;

class procedure TStatsController.RegistrarRotas;
begin
  THorse.Get('/tasks/stats',
    procedure(Req: THorseRequest; Res: THorseResponse; Next: TProc)
    var
      Service: ITaskService;
    begin
      try
        Service := TTaskFactory.GetService;
        Res.Send(Service.Estatisticas);
      except
        on E: Exception do
          Res.Status(500).Send('Nao foi possivel obter as estatisticas no momento. Detalhes: ' + chr(13) + E.Message);
      end;
    end);
end;

end.
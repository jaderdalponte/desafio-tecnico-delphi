unit Task.Factory;

interface

uses
  Task.Service.Intf;

type
  TTaskFactory = class
  public
    class function GetService: ITaskService;
  end;

implementation

uses
  System.SysUtils, Task.Repository, Task.Service;

class function TTaskFactory.GetService: ITaskService;
begin
  try
    Result := TTaskService.Create(TTaskRepository.Create);
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel inicializar o servico de tarefas. Detalhes: ' + chr(13) + E.Message);
  end;
end;

end.
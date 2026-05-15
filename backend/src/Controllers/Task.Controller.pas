unit Task.Controller;

interface

type
  TTaskController = class
  public
    class procedure RegistrarRotas;
  end;

implementation

uses
  System.SysUtils, System.JSON, Horse, Task.Factory, Task.Service.Intf;

class procedure TTaskController.RegistrarRotas;
begin
  THorse.Get('/tasks',
    procedure(Req: THorseRequest; Res: THorseResponse; Next: TProc)
    var
      Service: ITaskService;
    begin
      try
        Service := TTaskFactory.GetService;
        Res.Send(Service.Listar);
      except
        on E: Exception do
          Res.Status(500).Send('Nao foi possivel listar as tarefas. Detalhes: ' + chr(13) + E.Message);
      end;
    end);

  THorse.Post('/tasks',
    procedure(Req: THorseRequest; Res: THorseResponse; Next: TProc)
    var
      Service: ITaskService;
      Id: Integer;
      Retorno: TJSONObject;
    begin
      try
        Service := TTaskFactory.GetService;
        Id := Service.Inserir(Req.Body);

        Retorno := TJSONObject.Create;
        try
          Retorno.AddPair('id', TJSONNumber.Create(Id));
          Retorno.AddPair('mensagem', 'Tarefa incluida com sucesso.');
          Res.Status(201).Send(Retorno);
        finally
          Retorno.Free;
        end;
      except
        on E: Exception do
          Res.Status(400).Send('Nao foi possivel incluir a tarefa. Detalhes: ' + chr(13) + E.Message);
      end;
    end);

  THorse.Put('/tasks/:id/status',
    procedure(Req: THorseRequest; Res: THorseResponse; Next: TProc)
    var
      Service: ITaskService;
      Id: Integer;
    begin
      try
        Id := Req.Params['id'].ToInteger;
        Service := TTaskFactory.GetService;
        Service.AtualizarStatus(Id, Req.Body);
        Res.Send('Status atualizado com sucesso.');
      except
        on E: Exception do
          Res.Status(400).Send('Nao foi possivel atualizar o status da tarefa. Detalhes: ' + chr(13) + E.Message);
      end;
    end);

  THorse.Delete('/tasks/:id',
    procedure(Req: THorseRequest; Res: THorseResponse; Next: TProc)
    var
      Service: ITaskService;
      Id: Integer;
    begin
      try
        Id := Req.Params['id'].ToInteger;
        Service := TTaskFactory.GetService;
        Service.Excluir(Id);
        Res.Send('Tarefa removida com sucesso.');
      except
        on E: Exception do
          Res.Status(400).Send('Nao foi possivel remover a tarefa. Detalhes: ' + chr(13) + E.Message);
      end;
    end);
end;

end.
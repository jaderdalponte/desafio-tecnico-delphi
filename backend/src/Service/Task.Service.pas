unit Task.Service;

interface

uses
  System.SysUtils, System.JSON, System.Generics.Collections,
  Task.Model, Task.Stats, Task.Repository.Intf, Task.Service.Intf;

type
  TTaskService = class(TInterfacedObject, ITaskService)
  private
    FRepository: ITaskRepository;
    function TaskToJson(ATask: TTask): TJSONObject;
  public
    constructor Create(ARepository: ITaskRepository);
    function Listar: TJSONArray;
    function Inserir(const ABody: string): Integer;
    procedure AtualizarStatus(AId: Integer; const ABody: string);
    procedure Excluir(AId: Integer);
    function Estatisticas: TJSONObject;
  end;

implementation

uses
  REST.Json;

constructor TTaskService.Create(ARepository: ITaskRepository);
begin
  inherited Create;
  FRepository := ARepository;
end;

function TTaskService.TaskToJson(ATask: TTask): TJSONObject;
begin
  try
    Result := TJSONObject.Create;
    Result.AddPair('id', TJSONNumber.Create(ATask.Id));
    Result.AddPair('titulo', ATask.Titulo);
    Result.AddPair('descricao', ATask.Descricao);
    Result.AddPair('prioridade', TJSONNumber.Create(ATask.Prioridade));
    Result.AddPair('status', ATask.Status);
    Result.AddPair('dataCriacao', DateToStr(ATask.DataCriacao));

    if ATask.DataConclusao > 0 then
      Result.AddPair('dataConclusao', DateToStr(ATask.DataConclusao))
    else
      Result.AddPair('dataConclusao', '');
  except
    on E: Exception do
    begin
      raise Exception.Create('Nao foi possivel converter a tarefa para JSON. Detalhes: ' + chr(13) + E.Message);
    end;
  end;
end;

function TTaskService.Listar: TJSONArray;
var
  Lista: TObjectList<TTask>;
  Item: TTask;
begin
  Result := TJSONArray.Create;
  try
    Lista := FRepository.Listar;
    try
      for Item in Lista do
        Result.AddElement(TaskToJson(Item));
    finally
      Lista.Free;
    end;
  except
    on E: Exception do
    begin
      Result.Free;
      raise Exception.Create('Nao foi possivel montar a lista de tarefas. Detalhes: ' + chr(13) + E.Message);
    end;
  end;
end;

function TTaskService.Inserir(const ABody: string): Integer;
var
  Obj: TJSONObject;
  Task: TTask;
begin
  try
    Obj := TJSONObject.ParseJSONValue(ABody) as TJSONObject;
    if not Assigned(Obj) then
      raise Exception.Create('JSON invalido.');

    Task := TTask.Create;
    try
      Task.Titulo := Obj.GetValue('titulo', '');
      Task.Descricao := Obj.GetValue('descricao', '');
      Task.Prioridade := Obj.GetValue('prioridade', 0);
      Task.Status := Obj.GetValue('status', 'Pendente');

      if Task.Titulo.Trim.IsEmpty then
        raise Exception.Create('O titulo e obrigatorio.');

      if Task.Prioridade <= 0 then
        raise Exception.Create('A prioridade deve ser maior que zero.');

      Result := FRepository.Inserir(Task);
    finally
      Task.Free;
      Obj.Free;
    end;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel processar a inclusao da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TTaskService.AtualizarStatus(AId: Integer; const ABody: string);
var
  Obj: TJSONObject;
  Status: string;
begin
  try
    Obj := TJSONObject.ParseJSONValue(ABody) as TJSONObject;
    if not Assigned(Obj) then
      raise Exception.Create('JSON invalido.');

    try
      Status := Obj.GetValue('status', '');
      if Status.Trim.IsEmpty then
        raise Exception.Create('Status nao informado.');

      FRepository.AtualizarStatus(AId, Status);
    finally
      Obj.Free;
    end;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel processar a atualizacao de status. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TTaskService.Excluir(AId: Integer);
begin
  try
    FRepository.Excluir(AId);
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel processar a exclusao da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TTaskService.Estatisticas: TJSONObject;
var
  S: TTaskStats;
begin
  try
    S := FRepository.BuscarEstatisticas;

    Result := TJSONObject.Create;
    Result.AddPair('totalTarefas', TJSONNumber.Create(S.TotalTarefas));
    Result.AddPair('mediaPrioridadePendentes', TJSONNumber.Create(S.MediaPrioridadePendentes));
    Result.AddPair('concluidasUltimos7Dias', TJSONNumber.Create(S.ConcluidasUltimos7Dias));
  except
    on E: Exception do
    begin
      raise Exception.Create('Nao foi possivel montar as estatisticas. Detalhes: ' + chr(13) + E.Message);
    end;
  end;
end;

end.
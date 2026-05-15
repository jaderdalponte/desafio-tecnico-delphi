unit Api.Service;

interface

uses
  System.SysUtils, REST.Client, REST.Types, System.Classes;

type
  TApiService = class
  private
    FBaseUrl: string;
    function Executar(const AResource: string; AMethod: TRESTRequestMethod; const ABody: string = ''): string;
  public
    constructor Create;
    function ListarTarefas: string;
    function IncluirTarefa(const AJson: string): string;
    function AtualizarStatus(AId: Integer; const AJson: string): string;
    function ExcluirTarefa(AId: Integer): string;
    function BuscarEstatisticas: string;
  end;

implementation

constructor TApiService.Create;
begin
  try
    FBaseUrl := 'http://localhost:9000';
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel configurar o servico da API. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TApiService.Executar(const AResource: string; AMethod: TRESTRequestMethod; const ABody: string): string;
var
  Client: TRESTClient;
  Request: TRESTRequest;
  Response: TRESTResponse;
begin
  Client := TRESTClient.Create(FBaseUrl);
  Request := TRESTRequest.Create(nil);
  Response := TRESTResponse.Create(nil);
  try
    try
      Request.Client := Client;
      Request.Response := Response;
      Request.Resource := AResource;
      Request.Method := AMethod;

      if Trim(ABody) <> '' then
        Request.AddBody(ABody, ctAPPLICATION_JSON);

      Request.Execute;

      if Response.StatusCode >= 400 then
      begin
        if Trim(Response.Content) <> '' then
          raise Exception.Create('Nao foi possivel se comunicar com a API. Detalhes: ' + chr(13) + Response.Content)
        else
          raise Exception.Create('Nao foi possivel se comunicar com a API.  #10#13 detalhes: Erro HTTP ' + Response.StatusCode.ToString);
      end;

      Result := Response.Content;
    except
      on E: Exception do
        raise Exception.Create('Nao foi possivel se comunicar com a API. Detalhes: ' + chr(13) + E.Message);
    end;
  finally
    Response.Free;
    Request.Free;
    Client.Free;
  end;
end;

function TApiService.ListarTarefas: string;
begin
  try
    Result := Executar('tasks', rmGET);
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel solicitar a lista de tarefas. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TApiService.IncluirTarefa(const AJson: string): string;
begin
  try
    Result := Executar('tasks', rmPOST, AJson);
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel solicitar a inclusao da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TApiService.AtualizarStatus(AId: Integer; const AJson: string): string;
begin
  try
    Result := Executar(Format('tasks/%d/status', [AId]), rmPUT, AJson);
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel solicitar a atualizacao do status da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TApiService.ExcluirTarefa(AId: Integer): string;
begin
  try
    Result := Executar(Format('tasks/%d', [AId]), rmDELETE);
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel solicitar a exclusao da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TApiService.BuscarEstatisticas: string;
begin
  try
    Result := Executar('tasks/stats', rmGET);
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel solicitar as estatisticas. Detalhes: ' + chr(13) + E.Message);
  end;
end;

end.
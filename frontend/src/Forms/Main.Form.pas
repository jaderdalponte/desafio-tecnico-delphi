unit Main.Form;

interface

uses
  System.SysUtils, System.Classes, System.JSON,
  Vcl.Forms, Vcl.Controls, Vcl.StdCtrls, Vcl.Grids, Vcl.Dialogs,
  Api.Service;

type
  TFrmMain = class(TForm)
    GridTarefas: TStringGrid;
    BtnAdicionar: TButton;
    BtnAtualizarStatus: TButton;
    BtnExcluir: TButton;
    LblTotalTitulo: TLabel;
    LblMediaTitulo: TLabel;
    LblConcluidasTitulo: TLabel;
    LblTotalValor: TLabel;
    LblMediaValor: TLabel;
    LblConcluidasValor: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure BtnAdicionarClick(Sender: TObject);
    procedure BtnAtualizarStatusClick(Sender: TObject);
    procedure BtnExcluirClick(Sender: TObject);
  private
    FApi: TApiService;
    procedure ConfigurarGrid;
    procedure CarregarTarefas;
    procedure AtualizarEstatisticas;
    function SelectedId: Integer;
    function SelectedStatus: string;
    function SelectedTitulo: string;
    function SelectedTaskRef: string;
  public
  end;

var
  FrmMain: TFrmMain;

implementation

{$R *.dfm}

uses
  TaskInput.Form, StatusInput.Form;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
  try
    FApi := TApiService.Create;
    ConfigurarGrid;
    CarregarTarefas;
    AtualizarEstatisticas;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel inicializar a tela principal. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TFrmMain.FormDestroy(Sender: TObject);
begin
  FApi.Free;
end;

procedure TFrmMain.ConfigurarGrid;
begin
  GridTarefas.ColCount := 6;
  GridTarefas.FixedRows := 1;
  GridTarefas.RowCount := 2;

  GridTarefas.Cells[0, 0] := 'Id';
  GridTarefas.Cells[1, 0] := 'Titulo';
  GridTarefas.Cells[2, 0] := 'Prioridade';
  GridTarefas.Cells[3, 0] := 'Status';
  GridTarefas.Cells[4, 0] := 'Data criacao';
  GridTarefas.Cells[5, 0] := 'Data conclusao';

  GridTarefas.ColWidths[0] := 50;
  GridTarefas.ColWidths[1] := 220;
  GridTarefas.ColWidths[2] := 90;
  GridTarefas.ColWidths[3] := 120;
  GridTarefas.ColWidths[4] := 210;
  GridTarefas.ColWidths[5] := 210;
end;

procedure TFrmMain.CarregarTarefas;
var
  Conteudo: string;
  Arr: TJSONArray;
  Obj: TJSONObject;
  ValorConclusao: TJSONValue;
  I: Integer;
begin
  try
    Conteudo := FApi.ListarTarefas;
    Arr := TJSONObject.ParseJSONValue(Conteudo) as TJSONArray;

    if not Assigned(Arr) then
      raise Exception.Create('Nao foi possivel interpretar o retorno da API.');

    try
      GridTarefas.RowCount := Arr.Count + 1;

      if Arr.Count = 0 then
        GridTarefas.RowCount := 2;

      for I := 1 to GridTarefas.RowCount - 1 do
      begin
        GridTarefas.Cells[0, I] := '';
        GridTarefas.Cells[1, I] := '';
        GridTarefas.Cells[2, I] := '';
        GridTarefas.Cells[3, I] := '';
        GridTarefas.Cells[4, I] := '';
        GridTarefas.Cells[5, I] := '';
      end;

      for I := 0 to Arr.Count - 1 do
      begin
        Obj := Arr.Items[I] as TJSONObject;

        GridTarefas.Cells[0, I + 1] := Obj.GetValue('id').ToString;
        GridTarefas.Cells[1, I + 1] := Obj.GetValue('titulo').Value;
        GridTarefas.Cells[2, I + 1] := Obj.GetValue('prioridade').ToString;
        GridTarefas.Cells[3, I + 1] := Obj.GetValue('status').Value;
        GridTarefas.Cells[4, I + 1] := Obj.GetValue('dataCriacao').Value;

        ValorConclusao := Obj.GetValue('dataConclusao');
        if Assigned(ValorConclusao) and not (ValorConclusao is TJSONNull) then
          GridTarefas.Cells[5, I + 1] := ValorConclusao.Value
        else
          GridTarefas.Cells[5, I + 1] := '';
      end;
    finally
      Arr.Free;
    end;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel carregar as tarefas. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TFrmMain.AtualizarEstatisticas;
var
  Conteudo: string;
  Obj: TJSONObject;
begin
  try
    Conteudo := FApi.BuscarEstatisticas;
    Obj := TJSONObject.ParseJSONValue(Conteudo) as TJSONObject;

    if not Assigned(Obj) then
      raise Exception.Create('Nao foi possivel interpretar o retorno das estatisticas.');

    try
      LblTotalValor.Caption := Obj.GetValue('totalTarefas').ToString;
      LblMediaValor.Caption := FormatFloat('0.00', Obj.GetValue('mediaPrioridadePendentes').AsType<Double>);
      LblConcluidasValor.Caption := Obj.GetValue('concluidasUltimos7Dias').ToString;
    finally
      Obj.Free;
    end;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel carregar as estatisticas. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TFrmMain.SelectedId: Integer;
begin
  if GridTarefas.Row <= 0 then
    raise Exception.Create('Selecione uma tarefa.');

  if Trim(GridTarefas.Cells[0, GridTarefas.Row]) = '' then
    raise Exception.Create('Selecione uma tarefa valida.');

  Result := StrToInt(GridTarefas.Cells[0, GridTarefas.Row]);
end;

function TFrmMain.SelectedStatus: string;
begin
  if GridTarefas.Row <= 0 then
    raise Exception.Create('Selecione uma tarefa.');

  Result := Trim(GridTarefas.Cells[3, GridTarefas.Row]);

  if Result = '' then
    raise Exception.Create('Nao foi possivel identificar o status atual da tarefa.');
end;

function TFrmMain.SelectedTitulo: string;
begin
  if GridTarefas.Row <= 0 then
    raise Exception.Create('Selecione uma tarefa.');

  Result := Trim(GridTarefas.Cells[1, GridTarefas.Row]);

  if Result = '' then
    raise Exception.Create('Nao foi possivel identificar o titulo da tarefa.');
end;

function TFrmMain.SelectedTaskRef: string;
begin
  Result := IntToStr(SelectedId) + ' - ' + SelectedTitulo;
end;

procedure TFrmMain.BtnAdicionarClick(Sender: TObject);
var
  Frm: TFrmTaskInput;
  Obj: TJSONObject;
begin
  try
    Frm := TFrmTaskInput.Create(nil);
    try
      if Frm.ShowModal = mrOk then
      begin
        Obj := TJSONObject.Create;
        try
          Obj.AddPair('titulo', Frm.Titulo);
          Obj.AddPair('descricao', Frm.Descricao);
          Obj.AddPair('prioridade', TJSONNumber.Create(Frm.Prioridade));
          Obj.AddPair('status', Frm.Status);

          FApi.IncluirTarefa(Obj.ToJSON);
          ShowMessage('Tarefa incluida com sucesso.');

          CarregarTarefas;
          AtualizarEstatisticas;
        finally
          Obj.Free;
        end;
      end;
    finally
      Frm.Free;
    end;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel incluir a tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TFrmMain.BtnAtualizarStatusClick(Sender: TObject);
var
  Frm: TFrmStatusInput;
  Obj: TJSONObject;
begin
  try
    Frm := TFrmStatusInput.Create(nil);
    try
      Frm.StatusAtual := SelectedStatus;
      Frm.TaskRef := SelectedTaskRef;

      if Frm.ShowModal = mrOk then
      begin
        Obj := TJSONObject.Create;
        try
          Obj.AddPair('status', Frm.StatusSelecionado);
          FApi.AtualizarStatus(SelectedId, Obj.ToJSON);
          ShowMessage('Status atualizado com sucesso.');

          CarregarTarefas;
          AtualizarEstatisticas;
        finally
          Obj.Free;
        end;
      end;
    finally
      Frm.Free;
    end;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel atualizar o status da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TFrmMain.BtnExcluirClick(Sender: TObject);
begin
  try
    if MessageDlg(
      'Deseja realmente excluir a tarefa abaixo?' + sLineBreak + sLineBreak +
      SelectedTaskRef,
      mtConfirmation,
      [mbYes, mbNo],
      0
    ) = mrYes then
    begin
      FApi.ExcluirTarefa(SelectedId);
      ShowMessage('Tarefa removida com sucesso.');
      CarregarTarefas;
      AtualizarEstatisticas;
    end;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel remover a tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

end.
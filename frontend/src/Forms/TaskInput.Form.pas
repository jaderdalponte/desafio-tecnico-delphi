unit TaskInput.Form;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Forms, Vcl.Controls, Vcl.StdCtrls, Vcl.Samples.Spin, Vcl.Dialogs;

type
  TFrmTaskInput = class(TForm)
    LblTitulo: TLabel;
    LblDescricao: TLabel;
    LblPrioridade: TLabel;
    LblStatus: TLabel;
    EdtTitulo: TEdit;
    MemoDescricao: TMemo;
    SpnPrioridade: TSpinEdit;
    CbxStatus: TComboBox;
    BtnOk: TButton;
    BtnCancelar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure BtnOkClick(Sender: TObject);
  private
  public
    function Titulo: string;
    function Descricao: string;
    function Prioridade: Integer;
    function Status: string;
  end;

implementation

{$R *.dfm}

procedure TFrmTaskInput.FormCreate(Sender: TObject);
begin
  try
    CbxStatus.Items.Clear;
    CbxStatus.Items.Add('Pendente');
    CbxStatus.Items.Add('Concluida');
    CbxStatus.ItemIndex := 0;

    SpnPrioridade.MinValue := 1;
    SpnPrioridade.MaxValue := 5;
    SpnPrioridade.Value := 1;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel preparar a tela de cadastro de tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

procedure TFrmTaskInput.BtnOkClick(Sender: TObject);
begin
  try
    if Trim(EdtTitulo.Text) = '' then
      raise Exception.Create('Informe o titulo da tarefa.');

    ModalResult := mrOk;
  except
    on E: Exception do
      ShowMessage('Nao foi possivel confirmar os dados da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TFrmTaskInput.Titulo: string;
begin
  try
    Result := EdtTitulo.Text;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel obter o titulo da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TFrmTaskInput.Descricao: string;
begin
  try
    Result := MemoDescricao.Text;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel obter a descricao da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TFrmTaskInput.Prioridade: Integer;
begin
  try
    Result := SpnPrioridade.Value;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel obter a prioridade da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

function TFrmTaskInput.Status: string;
begin
  try
    Result := CbxStatus.Text;
  except
    on E: Exception do
      raise Exception.Create('Nao foi possivel obter o status da tarefa. Detalhes: ' + chr(13) + E.Message);
  end;
end;

end.
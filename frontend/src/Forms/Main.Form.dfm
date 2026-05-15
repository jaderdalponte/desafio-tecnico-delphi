object FrmMain: TFrmMain
  Left = 0
  Top = 0
  Caption = 'Cliente de Tarefas'
  ClientHeight = 500
  ClientWidth = 980
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object LblTotalTitulo: TLabel
    Left = 24
    Top = 392
    Width = 117
    Height = 21
    Caption = 'Total de tarefas'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LblTotalValor: TLabel
    Left = 72
    Top = 419
    Width = 10
    Height = 25
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -18
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object LblMediaTitulo: TLabel
    Left = 376
    Top = 392
    Width = 216
    Height = 21
    Caption = 'Media prioridade pendentes'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LblMediaValor: TLabel
    Left = 464
    Top = 419
    Width = 34
    Height = 25
    Caption = '0.00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -18
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object LblConcluidasTitulo: TLabel
    Left = 759
    Top = 392
    Width = 194
    Height = 21
    Caption = 'Concluidas ultimos 7 dias'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LblConcluidasValor: TLabel
    Left = 855
    Top = 419
    Width = 10
    Height = 25
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -18
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object BtnAdicionar: TButton
    Left = 296
    Top = 312
    Width = 121
    Height = 33
    Caption = 'Adicionar Tarefa'
    TabOrder = 0
    OnClick = BtnAdicionarClick
  end
  object BtnAtualizarStatus: TButton
    Left = 424
    Top = 312
    Width = 121
    Height = 33
    Caption = 'Atualizar Status'
    TabOrder = 1
    OnClick = BtnAtualizarStatusClick
  end
  object BtnExcluir: TButton
    Left = 552
    Top = 312
    Width = 121
    Height = 33
    Caption = 'Excluir Tarefa'
    TabOrder = 2
    OnClick = BtnExcluirClick
  end
  object GridTarefas: TStringGrid
    Left = 24
    Top = 32
    Width = 929
    Height = 250
    DefaultRowHeight = 22
    FixedCols = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect, goFixedRowDefAlign]
    TabOrder = 3
  end
end

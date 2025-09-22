object FrmBuscaCliente: TFrmBuscaCliente
  Left = 0
  Top = 0
  Caption = 'FrmBuscaCliente'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesigned
  OnCreate = FormCreate
  TextHeight = 15
  object dbgClientes: TDBGrid
    Left = 0
    Top = 35
    Width = 624
    Height = 406
    Align = alClient
    DataSource = dsClientes
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = dbgClientesDblClick
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 35
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 622
    object edtFiltro: TEdit
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 121
      Height = 27
      Align = alLeft
      TabOrder = 0
      ExplicitHeight = 23
    end
    object btnPesquisar: TButton
      AlignWithMargins = True
      Left = 131
      Top = 4
      Width = 75
      Height = 27
      Align = alLeft
      Caption = 'Pesquisar'
      TabOrder = 1
      OnClick = btnPesquisarClick
    end
  end
  object qryClientes: TFDQuery
    SQL.Strings = (
      'SELECT codigo,nome,cidade,uf FROM clientes WHERE nome LIKE :f')
    Left = 272
    Top = 144
    ParamData = <
      item
        Name = 'F'
        ParamType = ptInput
      end>
  end
  object dsClientes: TDataSource
    DataSet = qryClientes
    Left = 400
    Top = 168
  end
end

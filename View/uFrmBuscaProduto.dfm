object FrmBuscaProduto: TFrmBuscaProduto
  Left = 0
  Top = 0
  Caption = 'FrmBuscaProduto'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 36
    Align = alTop
    TabOrder = 0
    object edtFiltro: TEdit
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 121
      Height = 28
      Align = alLeft
      TabOrder = 0
      ExplicitHeight = 23
    end
    object btnPesquisar: TButton
      AlignWithMargins = True
      Left = 131
      Top = 4
      Width = 75
      Height = 28
      Align = alLeft
      Caption = 'Pesquisar'
      TabOrder = 1
      OnClick = btnPesquisarClick
      ExplicitHeight = 33
    end
  end
  object dbgProdutos: TDBGrid
    Left = 0
    Top = 36
    Width = 624
    Height = 405
    Align = alClient
    DataSource = dsProdutos
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = dbgProdutosDblClick
  end
  object qryProdutos: TFDQuery
    SQL.Strings = (
      
        'SELECT codigo,descricao,preco_venda FROM produtos WHERE descrica' +
        'o LIKE :f')
    Left = 264
    Top = 176
    ParamData = <
      item
        Name = 'F'
        ParamType = ptInput
      end>
    object qryProdutoscodigo: TIntegerField
      FieldName = 'codigo'
    end
    object qryProdutosdescricao: TWideStringField
      DisplayWidth = 50
      FieldName = 'descricao'
      Size = 200
    end
    object qryProdutospreco_venda: TBCDField
      FieldName = 'preco_venda'
      Size = 2
    end
  end
  object dsProdutos: TDataSource
    DataSet = qryProdutos
    Left = 336
    Top = 168
  end
end

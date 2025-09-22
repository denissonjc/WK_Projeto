object FrmPedido: TFrmPedido
  Left = 0
  Top = 0
  Caption = 'Pedido de Vendas'
  ClientHeight = 493
  ClientWidth = 1032
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object lblTotal: TLabel
    AlignWithMargins = True
    Left = 824
    Top = 457
    Width = 184
    Height = 28
    Alignment = taCenter
    Caption = 'Valor Total: R$ 0,00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1032
    Height = 33
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1030
    object lblCodCliente: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 96
      Height = 25
      Align = alLeft
      Caption = 'C'#243'digo do Cliente'
      ExplicitHeight = 15
    end
    object edtCodCliente: TEdit
      AlignWithMargins = True
      Left = 106
      Top = 4
      Width = 113
      Height = 25
      Align = alLeft
      TabOrder = 0
      OnExit = edtCodClienteExit
      ExplicitHeight = 23
    end
    object edtNomeCliente: TEdit
      AlignWithMargins = True
      Left = 225
      Top = 4
      Width = 288
      Height = 25
      Align = alLeft
      Color = clBtnFace
      ReadOnly = True
      TabOrder = 2
      ExplicitHeight = 23
    end
    object btnBuscaCliente: TButton
      AlignWithMargins = True
      Left = 519
      Top = 4
      Width = 25
      Height = 25
      Align = alLeft
      Caption = '...'
      TabOrder = 1
      OnClick = btnBuscaClienteClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 33
    Width = 1032
    Height = 96
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1030
    object lblCodProduto: TLabel
      AlignWithMargins = True
      Left = 5
      Top = 4
      Width = 102
      Height = 15
      Caption = 'C'#243'digo do Produto'
    end
    object lblQuantidade: TLabel
      AlignWithMargins = True
      Left = 45
      Top = 33
      Width = 62
      Height = 15
      Caption = 'Quantidade'
    end
    object lblValorUnit: TLabel
      AlignWithMargins = True
      Left = 36
      Top = 62
      Width = 71
      Height = 15
      Caption = 'Valor Unit'#225'rio'
    end
    object btnBuscaProduto: TButton
      Left = 527
      Top = 4
      Width = 25
      Height = 23
      Caption = '...'
      TabOrder = 1
      OnClick = btnBuscaProdutoClick
    end
    object btnInserir: TButton
      Left = 233
      Top = 62
      Width = 288
      Height = 25
      Caption = 'Inserir'
      TabOrder = 4
      OnClick = btnInserirClick
    end
    object edtCodProduto: TEdit
      AlignWithMargins = True
      Left = 114
      Top = 4
      Width = 113
      Height = 23
      TabOrder = 0
      OnExit = edtCodProdutoExit
    end
    object edtQuantidade: TEdit
      AlignWithMargins = True
      Left = 114
      Top = 33
      Width = 113
      Height = 23
      TabOrder = 2
    end
    object edtValorUnit: TEdit
      AlignWithMargins = True
      Left = 114
      Top = 62
      Width = 113
      Height = 23
      TabOrder = 3
    end
    object edtProduto: TEdit
      Left = 233
      Top = 4
      Width = 288
      Height = 23
      Color = clBtnFace
      ReadOnly = True
      TabOrder = 5
    end
  end
  object dbgItens: TDBGrid
    Left = 0
    Top = 129
    Width = 1032
    Height = 288
    Align = alTop
    DataSource = dsItens
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnKeyDown = dbgItensKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'codigo_produto'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'quantidade'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor_unitario'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor_total'
        Visible = True
      end>
  end
  object btnGravar: TButton
    AlignWithMargins = True
    Left = 5
    Top = 450
    Width = 100
    Height = 35
    Caption = 'Gravar Pedido'
    TabOrder = 3
    OnClick = btnGravarClick
  end
  object btnCarregar: TButton
    AlignWithMargins = True
    Left = 112
    Top = 450
    Width = 100
    Height = 35
    Caption = 'Carregar Pedido'
    TabOrder = 4
    Visible = False
    OnClick = btnCarregarClick
  end
  object btnCancelar: TButton
    AlignWithMargins = True
    Left = 219
    Top = 450
    Width = 100
    Height = 35
    Caption = 'Cancelar Pedido'
    TabOrder = 5
    Visible = False
    OnClick = btnCancelarClick
  end
  object mtItens: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 648
    Top = 80
    object mtItenscodigo_produto: TIntegerField
      FieldName = 'codigo_produto'
    end
    object mtItensdescricao: TStringField
      DisplayWidth = 100
      FieldName = 'descricao'
      Size = 200
    end
    object mtItensquantidade: TFloatField
      FieldName = 'quantidade'
    end
    object mtItensvalor_unitario: TCurrencyField
      FieldName = 'valor_unitario'
    end
    object mtItensvalor_total: TCurrencyField
      FieldName = 'valor_total'
    end
  end
  object dsItens: TDataSource
    DataSet = mtItens
    Left = 744
    Top = 80
  end
end

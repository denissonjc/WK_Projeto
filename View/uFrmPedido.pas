unit uFrmPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MySQL, FireDAC.UI.Intf, FireDAC.VCLUI.Wait,
  uDbConfig, uDatabase, uPedidoController, uModels, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, Vcl.ExtCtrls;

type
  TFrmPedido = class(TForm)
    Panel1: TPanel;
    lblCodCliente: TLabel;
    edtCodCliente: TEdit;
    edtNomeCliente: TEdit;
    btnBuscaCliente: TButton;
    Panel2: TPanel;
    btnBuscaProduto: TButton;
    btnInserir: TButton;
    mtItens: TFDMemTable;
    mtItenscodigo_produto: TIntegerField;
    mtItensdescricao: TStringField;
    mtItensquantidade: TFloatField;
    mtItensvalor_unitario: TCurrencyField;
    mtItensvalor_total: TCurrencyField;
    dsItens: TDataSource;
    dbgItens: TDBGrid;
    lblCodProduto: TLabel;
    lblQuantidade: TLabel;
    lblValorUnit: TLabel;
    edtCodProduto: TEdit;
    edtQuantidade: TEdit;
    edtValorUnit: TEdit;
    lblTotal: TLabel;
    btnGravar: TButton;
    btnCarregar: TButton;
    btnCancelar: TButton;
    edtProduto: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnBuscaClienteClick(Sender: TObject);
    procedure btnBuscaProdutoClick(Sender: TObject);
    procedure btnInserirClick(Sender: TObject);
    procedure dbgItensKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGravarClick(Sender: TObject);
    procedure btnCarregarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure edtCodClienteExit(Sender: TObject);
    procedure edtCodProdutoExit(Sender: TObject);

  private
    FConfig: TDbConfig;
    FDatabase: TDatabase;
    FController: TPedidoController;
    FEditando: Boolean;
    procedure InicializarMemTable;
    procedure AtualizaTotalRodape;
    procedure LimpaCamposProduto;
    procedure LimparFormulario;

  public
  end;

var
  FrmPedido: TFrmPedido;

implementation

uses
  uFrmBuscaCliente, uFrmBuscaProduto, Vcl.Mask;

{$R *.dfm}
{ TFrmPedido }

procedure TFrmPedido.AtualizaTotalRodape;
var
  total: Currency;
begin
  total := 0;
  mtItens.DisableControls;
  try
    mtItens.First;
    while not mtItens.Eof do
    begin
      total := total + mtItens.FieldByName('valor_total').AsCurrency;
      mtItens.Next;
    end;
  finally
    mtItens.EnableControls;
  end;
  lblTotal.Caption := Format('Valor Total: R$ %.2f', [total]);

end;

procedure TFrmPedido.btnBuscaClienteClick(Sender: TObject);
var
  dlg: TFrmBuscaCliente;
begin
  dlg := TFrmBuscaCliente.Create(Self);
  try
    if dlg.ShowModal = mrOk then
    begin
      edtCodCliente.Text := dlg.SelectedCodigo.ToString;
      edtNomeCliente.Text := dlg.SelectedNome;
      btnCarregar.Visible := False;
      btnCancelar.Visible := False;
    end;
  finally
    dlg.Free;
  end;
end;

procedure TFrmPedido.btnBuscaProdutoClick(Sender: TObject);
var
  dlg: TFrmBuscaProduto;
begin
  dlg := TFrmBuscaProduto.Create(Self);
  try
    if dlg.ShowModal = mrOk then
      edtCodProduto.Text := dlg.SelectedCodigo.ToString;
    edtProduto.Text := dlg.SelectedDescricao.ToLower;
    edtValorUnit.Text := dlg.SelectedPreco.ToString;
  finally
    dlg.Free;
  end;
end;

procedure TFrmPedido.btnCancelarClick(Sender: TObject);
var
  num: Integer;
begin
  num := StrToIntDef(InputBox('Cancelar', 'Número do pedido', ''), 0);
  if (num > 0) and (MessageDlg('Cancelar pedido ' + num.ToString + '?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FController.CancelarPedido(num);
    ShowMessage('Pedido cancelado.');
  end;

end;

procedure TFrmPedido.btnCarregarClick(Sender: TObject);
var
  num: Integer;
  P: TPedido;
  Lista: TArray<TPedidoItem>;
  i: Integer;
  cli: TCliente;
begin
  num := StrToIntDef(InputBox('Carregar', 'Número do pedido', ''), 0);
  if num = 0 then
    Exit;

  FController.CarregarPedido(num, P, Lista);
  edtCodCliente.Text := P.CodigoCliente.ToString;
  cli := FController.ValidarCliente(P.CodigoCliente);
  edtNomeCliente.Text := cli.Nome;
  mtItens.Open;
  mtItens.EmptyDataSet;
  for i := 0 to High(Lista) do
  begin

    mtItens.Append;
    mtItens.FieldByName('codigo_produto').AsInteger := Lista[i].CodigoProduto;
    mtItens.FieldByName('descricao').AsString := Lista[i].DescricaoProduto;
    mtItens.FieldByName('quantidade').AsFloat := Lista[i].Quantidade;
    mtItens.FieldByName('valor_unitario').AsCurrency := Lista[i].ValorUnitario;
    mtItens.FieldByName('valor_total').AsCurrency := Lista[i].ValorTotal;
    mtItens.Post;
  end;
  AtualizaTotalRodape;
  btnCarregar.Visible := False;
  btnCancelar.Visible := False;

end;

procedure TFrmPedido.btnGravarClick(Sender: TObject);
var
  P: TPedido;
  Lista: TArray<TPedidoItem>;
  idx, nGerado: Integer;
  i: Integer;
begin
  P := Default (TPedido);
  P.DataEmissao := Now;
  P.CodigoCliente := StrToIntDef(edtCodCliente.Text, 0);
  if P.CodigoCliente = 0 then
    raise Exception.Create('Informe cliente.');

  SetLength(Lista, mtItens.RecordCount);
  idx := 0;
  mtItens.DisableControls;
  try
    mtItens.First;
    while not mtItens.Eof do
    begin
      Lista[idx].CodigoProduto := mtItens.FieldByName('codigo_produto')
        .AsInteger;
      Lista[idx].Quantidade := mtItens.FieldByName('quantidade').AsFloat;
      Lista[idx].ValorUnitario := mtItens.FieldByName('valor_unitario')
        .AsCurrency;
      Lista[idx].ValorTotal := mtItens.FieldByName('valor_total').AsCurrency;
      Inc(idx);
      mtItens.Next;
    end;
  finally
    mtItens.EnableControls;
  end;

  FController.GravarPedido(P, Lista, nGerado);
  ShowMessage('Pedido gravado. Nº ' + nGerado.ToString);
  LimparFormulario;
end;

procedure TFrmPedido.btnInserirClick(Sender: TObject);
var
  cod: Integer;
  qtd: Double;
  vu: Currency;
  prod: TProduto;
begin
  cod := StrToIntDef(edtCodProduto.Text, 0);
  qtd := StrToFloatDef(edtQuantidade.Text, 0);
  vu := StrToCurrDef(edtValorUnit.Text, 0);

  prod := FController.ValidarProduto(cod);

  if (cod = 0) or (qtd <= 0) then
    raise Exception.Create('Informe código, quantidade (>0) e valor unitário.');

  if not FEditando then
  begin
    mtItens.Open;
    mtItens.Append;
    mtItens.FieldByName('codigo_produto').AsInteger := cod;
    mtItens.FieldByName('descricao').AsString := prod.Descricao;
    mtItens.FieldByName('quantidade').AsFloat := qtd;
    mtItens.FieldByName('valor_unitario').AsCurrency := vu;
    mtItens.FieldByName('valor_total').AsCurrency := qtd * vu;
    mtItens.Post;
  end
  else
  begin
    mtItens.Edit;
    mtItens.FieldByName('quantidade').AsFloat := qtd;
    mtItens.FieldByName('valor_unitario').AsCurrency := vu;
    mtItens.FieldByName('valor_total').AsCurrency := qtd * vu;
    mtItens.Post;
    FEditando := False;
    btnInserir.Caption := 'Inserir';
  end;

  AtualizaTotalRodape;
  LimpaCamposProduto;

end;

procedure TFrmPedido.dbgItensKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_RETURN:
      if not mtItens.IsEmpty then
      begin
        edtCodProduto.Text := mtItens.FieldByName('codigo_produto').AsString;
        edtQuantidade.Text := mtItens.FieldByName('quantidade').AsString;
        edtValorUnit.Text := mtItens.FieldByName('valor_unitario').AsString;
        FEditando := True;
        btnInserir.Caption := 'Atualizar';
        Key := 0;
      end;
    VK_DELETE:
      if not mtItens.IsEmpty then
        if MessageDlg('Excluir item selecionado?', mtConfirmation,
          [mbYes, mbNo], 0) = mrYes then
        begin
          mtItens.Delete;
          AtualizaTotalRodape;
          Key := 0;
        end;
  end;
end;

procedure TFrmPedido.edtCodClienteExit(Sender: TObject);
var
  cliente: TCliente;
  cod: Integer;
begin
  try
    btnCarregar.Visible := edtCodCliente.Text = '';
    btnCancelar.Visible := btnCarregar.Visible;

    if edtCodCliente.Text = '' then
    begin
      // edtNomeCliente.Clear;
      LimparFormulario;
      Exit;
    end;

    cod := StrToInt(edtCodCliente.Text);
    cliente := FController.ValidarCliente(cod);
    edtNomeCliente.Text := cliente.Nome;
  except
    on E: Exception do
    begin
      ShowMessage(E.Message);
      edtNomeCliente.Clear;
      edtCodCliente.Clear;
      edtCodCliente.SetFocus;
    end;
  end;

end;

procedure TFrmPedido.edtCodProdutoExit(Sender: TObject);
var
  prod: TProduto;
  cod: Integer;
begin
  try
    if edtCodProduto.Text = '' then
    begin
      edtProduto.Clear;
      Exit;
    end;

    cod := StrToInt(edtCodProduto.Text);
    prod := FController.ValidarProduto(cod);
    edtProduto.Text := prod.Descricao;
    edtValorUnit.Text :=   prod.PrecoVenda.ToString;
  except
    on E: Exception do
    begin
      edtProduto.Clear;
      edtCodProduto.Clear;
      edtCodProduto.SetFocus;
      ShowMessage(E.Message);

    end;
  end;
end;

procedure TFrmPedido.FormCreate(Sender: TObject);
begin

  // Carrega config e conecta
  FConfig := TDbConfig.LoadFromIni(ExtractFilePath(Application.ExeName) +
    'dbconfig.ini');
  FDatabase := TDatabase.Create(FConfig);
  FController := TPedidoController.Create(FDatabase.Connection);

  // Prepara memtable de itens
  InicializarMemTable;

  FEditando := False;
  btnCarregar.Visible := edtCodCliente.Text = '';
  btnCancelar.Visible := btnCarregar.Visible;
end;

procedure TFrmPedido.FormDestroy(Sender: TObject);
begin
  FController.Free;
  FDatabase.Free;
  FConfig.Free;
end;

procedure TFrmPedido.InicializarMemTable;
begin
  mtItens.Close;
  mtItens.FieldDefs.Clear;
  mtItens.FieldDefs.Add('codigo_produto', ftInteger);
  mtItens.FieldDefs.Add('descricao', ftString, 200);
  mtItens.FieldDefs.Add('quantidade', ftFloat);
  mtItens.FieldDefs.Add('valor_unitario', ftCurrency);
  mtItens.FieldDefs.Add('valor_total', ftCurrency);
  mtItens.CreateDataSet;
  dsItens.DataSet := mtItens;
  dbgItens.DataSource := dsItens;
end;

procedure TFrmPedido.LimpaCamposProduto;
begin
  edtCodProduto.Clear;
  edtQuantidade.Clear;
  edtValorUnit.Clear;
  edtCodProduto.SetFocus;
  edtProduto.Clear;
end;

procedure TFrmPedido.LimparFormulario;
begin
  mtItens.Close;
  edtCodCliente.Clear;
  edtNomeCliente.Clear;
  LimpaCamposProduto;
  lblTotal.Caption := 'Valor Total: R$ 0,00';
  FEditando := False;
end;

end.

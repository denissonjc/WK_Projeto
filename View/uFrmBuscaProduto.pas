unit uFrmBuscaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, Vcl.Grids, Vcl.DBGrids,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, uDbConfig, uDatabase;

type
  TFrmBuscaProduto = class(TForm)
    Panel1: TPanel;
    edtFiltro: TEdit;
    btnPesquisar: TButton;
    qryProdutos: TFDQuery;
    dsProdutos: TDataSource;
    dbgProdutos: TDBGrid;
    qryProdutoscodigo: TIntegerField;
    qryProdutosdescricao: TWideStringField;
    qryProdutospreco_venda: TBCDField;
    procedure FormCreate(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure dbgProdutosDblClick(Sender: TObject);
  private
    FConfig: TDbConfig;
    FDatabase: TDatabase;
  public
    SelectedCodigo: Integer;
    SelectedPreco: Currency;
    SelectedDescricao: string;
  end;

var
  FrmBuscaProduto: TFrmBuscaProduto;

implementation

{$R *.dfm}

procedure TFrmBuscaProduto.btnPesquisarClick(Sender: TObject);
begin
  qryProdutos.Close;
  qryProdutos.SQL.Text := 'SELECT codigo, descricao, preco_venda ' +
    'FROM produtos ' + 'WHERE descricao LIKE :filtro ' + 'ORDER BY descricao';
  qryProdutos.ParamByName('filtro').AsString := '%' + edtFiltro.Text + '%';
  qryProdutos.Open;
end;

procedure TFrmBuscaProduto.dbgProdutosDblClick(Sender: TObject);
begin
  if not qryProdutos.IsEmpty then
  begin
    SelectedCodigo := qryProdutos.FieldByName('codigo').AsInteger;
    SelectedPreco := qryProdutos.FieldByName('preco_venda').AsCurrency;
    SelectedDescricao := qryProdutos.FieldByName('descricao').AsString;
    ModalResult := mrOk;
  end;
end;

procedure TFrmBuscaProduto.FormCreate(Sender: TObject);
begin
  FConfig := TDbConfig.LoadFromIni(ExtractFilePath(Application.ExeName) +
    'dbconfig.ini');
  FDatabase := TDatabase.Create(FConfig);
  qryProdutos.Connection := FDatabase.Connection;
  dsProdutos.DataSet := qryProdutos;
  btnPesquisarClick(Sender);
end;

end.

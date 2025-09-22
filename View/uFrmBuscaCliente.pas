unit uFrmBuscaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, uDbConfig, uDatabase;

type
  TFrmBuscaCliente = class(TForm)
    qryClientes: TFDQuery;
    dsClientes: TDataSource;
    dbgClientes: TDBGrid;
    Panel1: TPanel;
    edtFiltro: TEdit;
    btnPesquisar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure dbgClientesDblClick(Sender: TObject);
  private
    FConfig: TDbConfig;
    FDatabase: TDatabase;
  public
    SelectedCodigo: Integer;
    SelectedNome: string;
  end;

var
  FrmBuscaCliente: TFrmBuscaCliente;

implementation

{$R *.dfm}

procedure TFrmBuscaCliente.btnPesquisarClick(Sender: TObject);
begin
  qryClientes.Close;
  qryClientes.SQL.Text := 'SELECT codigo, nome, cidade, uf ' + 'FROM clientes '
    + 'WHERE nome LIKE :filtro ' + 'ORDER BY nome';
  qryClientes.ParamByName('filtro').AsString := '%' + edtFiltro.Text + '%';
  qryClientes.Open;
end;

procedure TFrmBuscaCliente.dbgClientesDblClick(Sender: TObject);
begin
  if not qryClientes.IsEmpty then
  begin
    SelectedCodigo := qryClientes.FieldByName('codigo').AsInteger;
    SelectedNome := qryClientes.FieldByName('nome').AsString;
    ModalResult := mrOk;
  end;
end;

procedure TFrmBuscaCliente.FormCreate(Sender: TObject);
begin
  FConfig := TDbConfig.LoadFromIni(ExtractFilePath(Application.ExeName) + 'dbconfig.ini');
  FDatabase := TDatabase.Create(FConfig);
  qryClientes.Connection := FDatabase.Connection;
  dsClientes.DataSet := qryClientes;
  btnPesquisarClick(sender);
end;

end.

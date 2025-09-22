unit uPedidoController;

interface

uses
  uModels, uDAOs, FireDAC.Comp.Client, System.SysUtils;

type
  TPedidoController = class
  private
    FClienteDAO: TClienteDAO;
    FProdutoDAO: TProdutoDAO;
    FPedidoDAO: TPedidoDAO;
  public
    constructor Create(Conn: TFDConnection);
    destructor Destroy; override;

    function ValidarCliente(Codigo: Integer): TCliente;
    function ValidarProduto(Codigo: Integer): TProduto;
    procedure GravarPedido(const P: TPedido; const Itens: TArray<TPedidoItem>; out NumeroGerado: Integer);
    procedure CarregarPedido(Numero: Integer; out P: TPedido; out Itens: TArray<TPedidoItem>);
    procedure CancelarPedido(Numero: Integer);
  end;

implementation

constructor TPedidoController.Create(Conn: TFDConnection);
begin
  FClienteDAO := TClienteDAO.Create(Conn);
  FProdutoDAO := TProdutoDAO.Create(Conn);
  FPedidoDAO  := TPedidoDAO.Create(Conn);
end;

destructor TPedidoController.Destroy;
begin
  FClienteDAO.Free;
  FProdutoDAO.Free;
  FPedidoDAO.Free;
  inherited;
end;

function TPedidoController.ValidarCliente(Codigo: Integer): TCliente;
begin
  if not FClienteDAO.GetByCodigo(Codigo, Result) then
    raise Exception.Create('Cliente não encontrado.');
end;

function TPedidoController.ValidarProduto(Codigo: Integer): TProduto;
begin


  if not FProdutoDAO.GetByCodigo(Codigo, Result) then
    raise Exception.Create('Produto não encontrado.');
end;

procedure TPedidoController.GravarPedido(const P: TPedido; const Itens: TArray<TPedidoItem>; out NumeroGerado: Integer);
begin
  FPedidoDAO.GravarPedido(P, Itens, NumeroGerado);
end;

procedure TPedidoController.CarregarPedido(Numero: Integer; out P: TPedido; out Itens: TArray<TPedidoItem>);
begin
  FPedidoDAO.CarregarPedido(Numero, P, Itens);
end;

procedure TPedidoController.CancelarPedido(Numero: Integer);
begin
  FPedidoDAO.CancelarPedido(Numero);
end;

end.

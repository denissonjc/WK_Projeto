unit uDAOs;

interface

uses
  FireDAC.Comp.Client, uModels, System.SysUtils;

type
  TClienteDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(AConn: TFDConnection);
    function GetByCodigo(ACodigo: Integer; out ACliente: TCliente): Boolean;
  end;

  TProdutoDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(AConn: TFDConnection);
    function GetByCodigo(ACodigo: Integer; out AProduto: TProduto): Boolean;
  end;

  TPedidoDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(AConn: TFDConnection);
    procedure GravarPedido(const APedido: TPedido;
      const Itens: TArray<TPedidoItem>; out NumeroGerado: Integer);
    procedure CarregarPedido(ANumero: Integer; out APedido: TPedido;
      out Itens: TArray<TPedidoItem>);
    procedure CancelarPedido(ANumero: Integer);
  end;

implementation

{ TClienteDAO }
constructor TClienteDAO.Create(AConn: TFDConnection);
begin
  FConn := AConn;
end;

function TClienteDAO.GetByCodigo(ACodigo: Integer;
  out ACliente: TCliente): Boolean;
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text := 'SELECT codigo,nome,cidade,uf FROM clientes WHERE codigo=:c';
    Q.ParamByName('c').AsInteger := ACodigo;
    Q.Open;
    Result := not Q.Eof;
    if Result then
    begin
      ACliente.Codigo := Q.FieldByName('codigo').AsInteger;
      ACliente.Nome := Q.FieldByName('nome').AsString;
      ACliente.Cidade := Q.FieldByName('cidade').AsString;
      ACliente.UF := Q.FieldByName('uf').AsString;
    end;
  finally
    Q.Free;
  end;
end;

{ TProdutoDAO }
constructor TProdutoDAO.Create(AConn: TFDConnection);
begin
  FConn := AConn;
end;

function TProdutoDAO.GetByCodigo(ACodigo: Integer;
  out AProduto: TProduto): Boolean;
var
  Q: TFDQuery;
begin
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text :=
      'SELECT codigo,descricao,preco_venda FROM produtos WHERE codigo=:c';
    Q.ParamByName('c').AsInteger := ACodigo;
    Q.Open;
    Result := not Q.Eof;
    if Result then
    begin
      AProduto.Codigo := Q.FieldByName('codigo').AsInteger;
      AProduto.Descricao := Q.FieldByName('descricao').AsString;
      AProduto.PrecoVenda := Q.FieldByName('preco_venda').AsCurrency;
    end;
  finally
    Q.Free;
  end;
end;

{ TPedidoDAO }
procedure TPedidoDAO.CancelarPedido(ANumero: Integer);
var
  Q: TFDQuery;
begin
  FConn.StartTransaction;
  try
    // Deleta os itens do pedido
    Q := TFDQuery.Create(nil);
    try
      Q.Connection := FConn;
      Q.SQL.Text := 'DELETE FROM pedidos_itens WHERE numero_pedido = :numero';
      Q.ParamByName('numero').AsInteger := ANumero;
      Q.ExecSQL;
    finally
      Q.Free;
    end;

    // Deleta o pedido principal
    Q := TFDQuery.Create(nil);
    try
      Q.Connection := FConn;
      Q.SQL.Text := 'DELETE FROM pedidos WHERE numero_pedido = :numero';
      Q.ParamByName('numero').AsInteger := ANumero;
      Q.ExecSQL;
    finally
      Q.Free;
    end;

    FConn.Commit;
  except
    FConn.Rollback;
    raise;
  end;

end;

procedure TPedidoDAO.CarregarPedido(ANumero: Integer; out APedido: TPedido;
  out Itens: TArray<TPedidoItem>);
var
  Q: TFDQuery;
  i: Integer;
begin
  // Carrega o pedido principal
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text :=
      'SELECT numero_pedido, data_emissao, codigo_cliente, valor_total FROM pedidos WHERE numero_pedido = :numero';
    Q.ParamByName('numero').AsInteger := ANumero;
    Q.Open;

    if Q.Eof then
      raise Exception.Create('Pedido não encontrado.');

    APedido.NumeroPedido := Q.FieldByName('numero_pedido').AsInteger;
    APedido.DataEmissao := Q.FieldByName('data_emissao').AsDateTime;
    APedido.CodigoCliente := Q.FieldByName('codigo_cliente').AsInteger;
    APedido.ValorTotal := Q.FieldByName('valor_total').AsCurrency;
  finally
    Q.Free;
  end;

  // Carrega os itens do pedido e a descrição do produto
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := FConn;
    Q.SQL.Text :=
      'SELECT ip.codigo_produto, p.descricao, ip.quantidade, ip.valor_unitario '
      + 'FROM pedidos_itens ip JOIN produtos p ON ip.codigo_produto = p.codigo '
      + 'WHERE ip.numero_pedido = :numero';
    Q.ParamByName('numero').AsInteger := ANumero;
    Q.Open;

    SetLength(Itens, Q.RecordCount);
    i := 0;
    while not Q.Eof do
    begin
      Itens[i].CodigoProduto := Q.FieldByName('codigo_produto').AsInteger;
      Itens[i].DescricaoProduto := Q.FieldByName('descricao').AsString;
      Itens[i].Quantidade := Q.FieldByName('quantidade').AsFloat;
      Itens[i].ValorUnitario := Q.FieldByName('valor_unitario').AsCurrency;
      Itens[i].ValorTotal := Itens[i].Quantidade * Itens[i].ValorUnitario;
      Q.Next;
      Inc(i);
    end;
  finally
    Q.Free;
  end;

end;

constructor TPedidoDAO.Create(AConn: TFDConnection);
begin
  FConn := AConn;
end;

procedure TPedidoDAO.GravarPedido(const APedido: TPedido;
  const Itens: TArray<TPedidoItem>; out NumeroGerado: Integer);
var
  Q: TFDQuery;
  QId: TFDQuery;
  Item: TPedidoItem;
begin
  FConn.StartTransaction;
  try
    // 1. Grava o cabeçalho do pedido
    Q := TFDQuery.Create(nil);
    try
      Q.Connection := FConn;
      Q.SQL.Text :=
        'INSERT INTO pedidos (data_emissao, codigo_cliente, valor_total) ' +
        'VALUES (:data, :cliente, :total)';
      Q.ParamByName('data').AsDateTime := Now;
      Q.ParamByName('cliente').AsInteger := APedido.CodigoCliente;
      Q.ParamByName('total').AsCurrency := APedido.ValorTotal;
      Q.ExecSQL;
    finally
      Q.Free;
    end;

    // 2. Recupera o numero_pedido gerado usando LAST_INSERT_ID()
    QId := TFDQuery.Create(nil);
    try
      QId.Connection := FConn;
      QId.SQL.Text := 'SELECT LAST_INSERT_ID() as ID';
      QId.Open;
      if not QId.Eof then
        NumeroGerado := QId.FieldByName('ID').AsInteger
      else
        raise Exception.Create('Não foi possível obter o ID do pedido.');
    finally
      QId.Free;
    end;

    // 3. Grava os itens do pedido
    Q := TFDQuery.Create(nil);
    try
      Q.Connection := FConn;
      Q.SQL.Text :=
        'INSERT INTO pedidos_itens (numero_pedido, codigo_produto, quantidade, valor_unitario, valor_total) '
        + 'VALUES (:pedido, :produto, :qtde, :unitario, :valor_total)';

      for Item in Itens do
      begin
        Q.ParamByName('pedido').AsInteger := NumeroGerado;
        Q.ParamByName('produto').AsInteger := Item.CodigoProduto;
        Q.ParamByName('qtde').AsFloat := Item.Quantidade;
        Q.ParamByName('unitario').AsCurrency := Item.ValorUnitario;
        Q.ParamByName('valor_total').AsCurrency := Item.ValorTotal;

        Q.ExecSQL;
      end;
    finally
      Q.Free;
    end;

    FConn.Commit;
  except
    FConn.Rollback;
    raise;
  end;

end;

end.

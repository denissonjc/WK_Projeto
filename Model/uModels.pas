unit uModels;

interface

type
  TCliente = record
    Codigo: Integer;
    Nome: string;
    Cidade: string;
    UF: string;
  end;

  TProduto = record
    Codigo: Integer;
    Descricao: string;
    PrecoVenda: Currency;
  end;

  TPedidoItem = record
    AutoIncrem: Int64;
    NumeroPedido: Integer;
    CodigoProduto: Integer;
    DescricaoProduto: string;
    Quantidade: Double;
    ValorUnitario: Currency;
    ValorTotal: Currency;
  end;

  TPedido = record
    NumeroPedido: Integer;
    DataEmissao: TDateTime;
    CodigoCliente: Integer;
    ValorTotal: Currency;
  end;

implementation

end.

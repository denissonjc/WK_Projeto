program ProjetoPedidos;

uses
  Vcl.Forms,
  uFrmPedido in 'View\uFrmPedido.pas' {FrmPedido},
  uDbConfig in 'Config\uDbConfig.pas',
  uDatabase in 'Config\uDatabase.pas',
  uModels in 'Model\uModels.pas',
  uDAOs in 'Model\uDAOs.pas',
  uPedidoController in 'Controller\uPedidoController.pas',
  uFrmBuscaCliente in 'View\uFrmBuscaCliente.pas' {FrmBuscaCliente},
  uFrmBuscaProduto in 'View\uFrmBuscaProduto.pas' {FrmBuscaProduto};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPedido, FrmPedido);
  Application.Run;
end.

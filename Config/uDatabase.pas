unit uDatabase;

interface

uses FireDAC.Comp.Client, uDbConfig;

type
  TDatabase = class
  private
    FConn: TFDConnection;
  public
    constructor Create(const Cfg: TDbConfig);
    destructor Destroy; override;
    function Connection: TFDConnection;
  end;

implementation

uses
  FireDAC.Stan.Def, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Stan.Param, FireDAC.Stan.Async, FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait, System.SysUtils;

constructor TDatabase.Create(const Cfg: TDbConfig);
begin
  FConn := TFDConnection.Create(nil);
  FConn.LoginPrompt := False;
  FConn.Params.DriverID    := 'MySQL';
  FConn.Params.Values['Server']     := Cfg.Server;
  FConn.Params.Values['Database']   := Cfg.Database;
  FConn.Params.Values['User_Name']  := Cfg.Username;
  FConn.Params.Values['Password']   := Cfg.Password;
  FConn.Params.Values['Port']       := Cfg.Port.ToString;
  FConn.Params.Values['CharacterSet'] := 'utf8mb4';
  FConn.Params.Values['VendorLib']  := Cfg.VendorLib;
  FConn.Connected := True;
end;

destructor TDatabase.Destroy;
begin
  if FConn.Connected then FConn.Connected := False;
  FConn.Free;
  inherited;
end;

function TDatabase.Connection: TFDConnection;
begin
  Result := FConn;
end;

end.

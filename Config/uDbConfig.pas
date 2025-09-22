unit uDbConfig;

interface

type
  TDbConfig = class
  private
    FDatabase, FUsername, FServer, FPassword, FVendorLib: string;
    FPort: Integer;
  public
    property Database: string read FDatabase;
    property Username: string read FUsername;
    property Server: string read FServer;
    property Port: Integer read FPort;
    property Password: string read FPassword;
    property VendorLib: string read FVendorLib;

    class function LoadFromIni(const AFile: string): TDbConfig;
  end;

implementation

uses System.IniFiles, System.SysUtils;

class function TDbConfig.LoadFromIni(const AFile: string): TDbConfig;
var
  ini: TIniFile;
begin
  Result := TDbConfig.Create;
  ini := TIniFile.Create(AFile);
  try
    Result.FDatabase  := ini.ReadString('database','Database','vendas');
    Result.FUsername  := ini.ReadString('database','Username','root');
    Result.FServer    := ini.ReadString('database','Server','127.0.0.1');
    Result.FPort      := ini.ReadInteger('database','Port',3306);
    Result.FPassword  := ini.ReadString('database','Password','');
    Result.FVendorLib := ini.ReadString('database','VendorLib','.\libmysql.dll');
  finally
    ini.Free;
  end;
end;

end.

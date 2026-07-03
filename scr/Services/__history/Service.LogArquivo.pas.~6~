unit Service.LogArquivo;

interface

uses
  Intf.Notificacao,
  System.Classes,
  System.SysUtils;

type
  TLogArquivoNotificacao = class(TInterfacedObject, INotificacao)
  private
    FArquivo: string;
  public
    constructor Create(const Arquivo: string);

    procedure Notificar(const Mensagem: string);
  end;

implementation

constructor TLogArquivoNotificacao.Create(const Arquivo: string);
begin
  FArquivo := Arquivo;
end;

procedure TLogArquivoNotificacao.Notificar(const Mensagem: string);
var
  StringList: TStringList;
  Diretorio: string;
begin
  StringList := TStringList.Create;
  try
    Diretorio := ExtractFilePath(FArquivo);

    if not DirectoryExists(Diretorio) then
      ForceDirectories(Diretorio);

    if FileExists(FArquivo) then
      StringList.LoadFromFile(FArquivo);

    StringList.Add(Format('[%s] %s',
      [FormatDateTime('dd/mm/yyyy hh:nn:ss', Now), Mensagem]));

    StringList.SaveToFile(FArquivo);
  finally
    StringList.Free;
  end;
end;

end.

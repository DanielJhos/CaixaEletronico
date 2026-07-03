unit Service.Notificador;

interface

uses
  Intf.Notificacao,
  System.Generics.Collections;

type
  TNotificador = class
  private
    FLista: TList<INotificacao>;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Registrar(const Notificador: INotificacao);
    procedure NotificarTodos(const Mensagem: string);
  end;

implementation

constructor TNotificador.Create;
begin
  FLista := TList<INotificacao>.Create;
end;

destructor TNotificador.Destroy;
begin
  FLista.Free;
  inherited;
end;

procedure TNotificador.NotificarTodos(const Mensagem: string);
var
  N: INotificacao;
begin
  for N in FLista do
    N.Notificar(Mensagem);
end;

procedure TNotificador.Registrar(const Notificador: INotificacao);
begin
  FLista.Add(Notificador);
end;

end.

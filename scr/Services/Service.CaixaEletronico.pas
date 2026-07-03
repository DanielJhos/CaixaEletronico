unit Service.CaixaEletronico;

interface

uses
  Intf.EstrategiaSaque,
  Models.Cedula,
  Models.Conta,
  Models.Inventario,
  Service.Notificador,
  System.Generics.Collections;

type
  TCaixaEletronico = class
  private
    FInventario: TInventario;
    FNotificador: TNotificador;
  public
    constructor Create(const Inventario: TInventario; const Notificador: TNotificador);
    destructor Destroy; override;

    function Sacar(const Conta: TConta; const Valor: Currency;
      const Estrategia: IEstrategiaSaque): TObjectList<TCedula>;
  end;

implementation

uses
  System.SysUtils,
  System.Classes;

constructor TCaixaEletronico.Create(const Inventario: TInventario; const Notificador: TNotificador);
begin
  inherited Create;
  FInventario := Inventario;
  FNotificador := Notificador;
end;

destructor TCaixaEletronico.Destroy;
begin
  FInventario.Free;
  FNotificador.Free;
  inherited;
end;

function TCaixaEletronico.Sacar(const Conta: TConta; const Valor: Currency;
  const Estrategia: IEstrategiaSaque): TObjectList<TCedula>;
var
  Cedula: TCedula;
begin
  if Conta.saldo < Valor then
    raise Exception.Create('Saldo insuficiente.');

  Result := Estrategia.CalcularSaque(FInventario, Valor);

  if not Assigned(Result) or (Result.Count = 0) then
    raise Exception.Create('Não foi possível realizar o saque.');

  Conta.Saldo := Conta.Saldo - Valor;

  for Cedula in Result do
    FInventario.Descarregar(Cedula.Valor, Cedula.Quantidade);

  FNotificador.NotificarTodos(Format('Saque realizado: R$ %.2f', [Valor]));
end;

end.

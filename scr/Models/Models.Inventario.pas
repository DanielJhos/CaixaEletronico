unit Models.Inventario;

interface

uses
  Models.Cedula,
  System.Generics.Collections;

type
  TInventario = class
  private
    FCedulas: TObjectList<TCedula>;

    function GetCedula(const AValor: Currency): TCedula;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Carregar(const Valor: Currency; const Quantidade: Integer);
    procedure Descarregar(const Valor: Currency; const Quantidade: Integer);
    function QuantidadeCedula(const Valor: Currency): Integer;
    function ValorTotal: Currency;

    property Cedulas: TObjectList<TCedula> read FCedulas write FCedulas;
  end;

implementation

uses
  System.Generics.Defaults,
  System.SysUtils;

procedure TInventario.Carregar(const Valor: Currency; const Quantidade: Integer);
var
  Cedula: TCedula;
begin
  Cedula := GetCedula(Valor);

  if Assigned(Cedula) then
    Cedula.Quantidade := Cedula.Quantidade + Quantidade
  else
  begin
    Cedula := TCedula.Create;
    Cedula.Valor := Valor;
    Cedula.Quantidade := Quantidade;
    FCedulas.Add(Cedula);
  end;

  FCedulas.Sort(
    TComparer<TCedula>.Construct(
      function(const Left, Right: TCedula): Integer
      begin
        if Left.Valor > Right.Valor then
          Result := -1
        else if Left.Valor < Right.Valor then
          Result := 1
        else
          Result := 0;
      end));
end;

constructor TInventario.Create;
begin
  FCedulas := TObjectList<TCedula>.Create(True);
end;

procedure TInventario.Descarregar(const Valor: Currency; const Quantidade: Integer);
var
  Cedula: TCedula;
begin
  Cedula := GetCedula(Valor);

  if not Assigned(Cedula) then
    raise Exception.Create('Cédula inexistente.');

  if Cedula.Quantidade < Quantidade then
    raise Exception.Create('Quantidade insuficiente.');

  Cedula.quantidade := Cedula.quantidade - Quantidade;

  if Cedula.quantidade = 0 then
    FCedulas.Remove(Cedula);
end;

destructor TInventario.Destroy;
begin
  FCedulas.Free;
  inherited;
end;

function TInventario.GetCedula(const AValor: Currency): TCedula;
var
  Cedula: TCedula;
begin
  Result := nil;

  for Cedula in FCedulas do
  begin
    if Cedula.Valor = AValor then
      Exit(Cedula);
  end;
end;

function TInventario.QuantidadeCedula(const Valor: Currency): Integer;
var
  Cedula: TCedula;
begin
  Cedula := GetCedula(Valor);

  if Assigned(Cedula) then
    Result := Cedula.Quantidade
  else
    Result := 0;
end;

function TInventario.ValorTotal: Currency;
var
  Cedula: TCedula;
begin
  Result := 0;

  for Cedula in FCedulas do
    Result := Result + (Cedula.Valor * Cedula.Quantidade);
end;

end.

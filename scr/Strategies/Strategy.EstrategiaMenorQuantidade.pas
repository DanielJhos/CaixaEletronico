unit Strategy.EstrategiaMenorQuantidade;

interface

uses
  Models.Cedula,
  Models.Inventario,
  Intf.EstrategiaSaque,
  System.Generics.Collections;

type
  TEstrategiaMenorQuantidade = class(TInterfacedObject, IEstrategiaSaque)
  public
    function CalcularSaque(const Inventario: TInventario; const Valor: Currency): TObjectList<TCedula>;
  end;

implementation

function TEstrategiaMenorQuantidade.CalcularSaque(const Inventario: TInventario;
  const Valor: Currency): TObjectList<TCedula>;
var
  CedulaInventario: TCedula;
  CedulaResultado: TCedula;
  ValorRestante: Currency;
  QuantidadeUtilizada: Integer;
begin
  Result := TObjectList<TCedula>.Create(True);

  ValorRestante := Valor;

  for CedulaInventario in Inventario.Cedulas do
  begin
    QuantidadeUtilizada := 0;

    while (ValorRestante >= CedulaInventario.Valor) and (QuantidadeUtilizada < CedulaInventario.Quantidade) do
    begin
      ValorRestante := ValorRestante - CedulaInventario.Valor;
      Inc(QuantidadeUtilizada);
    end;

    if QuantidadeUtilizada > 0 then
    begin
      CedulaResultado := TCedula.Create;
      CedulaResultado.Valor := CedulaInventario.Valor;
      CedulaResultado.Quantidade := QuantidadeUtilizada;

      Result.Add(CedulaResultado);
    end;
  end;

  if ValorRestante <> 0 then
  begin
    Result.Free;
    Result := nil;
  end;
end;

end.

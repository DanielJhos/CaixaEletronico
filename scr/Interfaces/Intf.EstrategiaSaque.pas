unit Intf.EstrategiaSaque;

interface

uses
  Models.Cedula,
  Models.Inventario,
  System.Generics.Collections;

type
  IEstrategiaSaque = interface
  ['{CD3555E1-283A-4C34-9F73-74264F862EB7}']
    function CalcularSaque(const Inventario: TInventario; const Valor: Currency): TObjectList<TCedula>;
  end;

implementation

end.

function Mistakes(Mistakes){
    op=Mistakes
    const X ="";
    switch (op) {
      case 1048:
        x = ({ Message: "La columna no puede ser nula", state: "ERROR" });
        break;
      case 1062:
        x = ({ Message: "Datos duplicados, verifique sus datos", state: "ERROR" });
        break;
      case 1064:
        x = ({ Message: "Tienes un error en tu sintaxis", state: "ERROR" });
        break;
      case 1292:
        x = ({ Message: "Valor de fecha incorrecto", state: "ERROR" });
        break;
      case 1366:
        x = ({ Message: "Valor entero incorrecto", state: "ERROR" });
        break;
          
        default:
          statements_def
          break;
      }
      return x;
}

module.exports = { Mistakes };
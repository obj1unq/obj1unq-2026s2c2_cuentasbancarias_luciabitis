object casa {
    var cuentaBancaria = cuentaCorriente
    var totalGastado = 0
    
    method gasto(_gasto) {
      cuentaBancaria.extraer(_gasto)
      totalGastado = totalGastado + _gasto
    }

    method cuentaBancaria(){
        return cuentaBancaria
    }

    method cuentaBancaria(cuenta){
        cuentaBancaria = cuenta
    }

    method cambioDeMes() {
      totalGastado = 0
    }

    method totalGastado(){
        return totalGastado
    }

}

object cuentaCorriente {
    var saldo = 0

    method saldo() {
      return saldo
    }

    method saldo(_saldo){
      saldo = _saldo
    }

    method depositar(deposito) {
      self.saldo(saldo + deposito)
    }

    method extraer(extraccion) {
      self.saldo(saldo - extraccion)
    }

    

}

object cuentaGastosmantenimiento {
    var saldo = 0
    var costoPorDeposito = 10

    method saldo() {
      return saldo
    }

    method saldo(_saldo){
      saldo = _saldo
    }

    method costoPorDeposito(costo) {
      costoPorDeposito = costo
    }

    method depositar(deposito) {
      self.validarDeposito(deposito)
      self.saldo(saldo + (deposito - costoPorDeposito))
    }

    method extraer(extraccion) {
      self.saldo(saldo - extraccion)
    }

    method validarDeposito(deposito) {
      if ( deposito <= costoPorDeposito ) {
        self.error("desposito menor a costo de operacion")
      }
    }
}

object cuentaCombinada {
  var cuentaPrimaria = cuentaCorriente
  var cuentaSecundaria = cuentaGastosmantenimiento
  var saldoTotal = 0

  method saldoTotal(){
    return 0.max
  }
  
  method cuentaSecundaria(_cuentaSecundaria){
    cuentaSecundaria = _cuentaSecundaria
  }

  
  method cuentaPrimaria(_cuentaPrimaria){
    cuentaPrimaria = _cuentaPrimaria
  }

}
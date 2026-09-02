object casa {
    var cuentaBancaria = cuentaCorriente

    var totalGastado = 0

    var gastoReparaciones =  0

    var gastoViveres = 0

    var cosasRotas = 0

    
    method calculoCompraDeViveres(porcentajeAComprar,calidad){
      return porcentajeAComprar * calidad
    } 

    method comprarViveres(porcentajeAComprar,calidad) {
      self.validarGastoDeViveres(self.calculoCompraDeViveres(porcentajeAComprar,calidad))
      gastoViveres = self.calculoCompraDeViveres(porcentajeAComprar,calidad)
    }

    method validarGastoDeViveres(porcentaje){
      if(porcentaje > 100){
        self.error("gasto mayor al 100%")
      }
    }

    method algoSeRompio(cantidad) {
      cosasRotas = cosasRotas + 1
    }

    method reparacion(monto){
      gastoReparaciones = gastoReparaciones + monto
    }

    method hacerReparaciones() {
      self.gasto(gastoReparaciones)
      cosasRotas = 0
    }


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

  var extraccion = 0 

  method saldoTotal(){
    return 0.max(cuentaPrimaria.saldo()) + 0.max(cuentaSecundaria.saldo())
  }

  method deposito(_deposito) {
    cuentaPrimaria.depositar(_deposito)
  }

  method extraer(_extraccion) {
    self.validacionDeSaldo(_extraccion) 
    extraccion = _extraccion
    if( _extraccion > cuentaPrimaria.saldo()){
      extraccion = extraccion - cuentaPrimaria.saldo()
      cuentaPrimaria.extraer(cuentaPrimaria.saldo())
      cuentaSecundaria.extraer(extraccion)
    } else{
    cuentaPrimaria.extraer(_extraccion)
    }
  }

  method validacionDeSaldo(monto) {
    if(monto > self.saldoTotal()){
      self.error("no hay saldo suficiente")
    }
  }
  
  method cuentaSecundaria(_cuentaSecundaria){
    cuentaSecundaria = _cuentaSecundaria
  }

  
  method cuentaPrimaria(_cuentaPrimaria){
    cuentaPrimaria = _cuentaPrimaria
  }

}
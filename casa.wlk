object casa {
    var cuentaBancaria = cuentaCorriente

    var totalGastado = 0

    var reparaciones =  0
    
    var viveres = 0

    var estrategiaDeMantenimiento = minimoEIndispensable

    method viveres() {
      return viveres
    }
    method viveres(_viveres) {
      viveres = _viveres
    }

    method reparaciones(_reparaciones) {
      reparaciones = _reparaciones
    }

    method reparaciones() {
      return reparaciones
    }

    method comprarViveres(porcentajeAComprar,calidad) {
      self.validarGastoDeViveres(porcentajeAComprar)
      self.gasto(porcentajeAComprar * calidad)
      viveres = self.viveres() + porcentajeAComprar
    }

    method validarGastoDeViveres(porcentaje){
      if(porcentaje + viveres > 100){
        self.error("gasto mayor al 100%")
      }
    }
    method hayQueHacerReparaciones() {
      return self.reparaciones() > 0
    }
    method algoSeRompio(monto){
      reparaciones = self.reparaciones() + monto
    }

    method hacerReparaciones() {
      self.gasto(reparaciones)
      reparaciones = 0
    }
    
    method viveresSuficientes() {
      return viveres >= 40
    }

    method casaEnOrden() {
      return self.viveresSuficientes() && (! self.hayQueHacerReparaciones())
    }

    method gasto(_gasto) {
      cuentaBancaria.extraer(_gasto)
      totalGastado = self.totalGastado() + _gasto
    }

    method cuentaBancaria(){
        return cuentaBancaria
    }

    method cuentaBancaria(cuenta){
        cuentaBancaria = cuenta
    }

    method cambioDeMes() {
      totalGastado = 0
      self.estrategiaDeMantenimiento().mantenimientoDeCasa()
    }

    method estrategiaDeMantenimiento(_estrategiaDeMantenimiento) {
      estrategiaDeMantenimiento = _estrategiaDeMantenimiento
    }

    method estrategiaDeMantenimiento() {
      return estrategiaDeMantenimiento
    }

    method totalGastado(){
        return totalGastado
    }

}
//Estrategias de Mantenimiento
object minimoEIndispensable {
  var calidad = 0 

  method calidad(_calidad) {
    calidad = _calidad
  }

  method calidad() {
    return calidad
  }
  method mantenimientoDeCasa() {
    if (! casa.viveresSuficientes()){
      casa.comprarViveres(40 - casa.viveres(), self.calidad())
    }
  }
}

object full {
  const calidad = 5

  method mantenimientoDeCasa(){
   if (casa.casaEnOrden()){
    casa.comprarViveres(100 - casa.viveres(), calidad)
   }else {
    casa.comprarViveres( 40 - casa.viveres(), calidad)
    self.reparacionesNecesarias()
   }
  }

  method reparacionesNecesarias(){
    if(casa.hayQueHacerReparaciones() && casa.cuentaBancaria().saldo() >= casa.reparaciones()){
     casa.hacerReparaciones()
    }
  }
}

//cuentas bancarias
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

  method saldo(){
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
    if(monto > self.saldo()){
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
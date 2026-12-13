import cds from '@sap/cds'
 
export class TravelService extends cds.ApplicationService {
  init() {
 
    const { Trips } = cds.entities('TravelService')
 
    this.before('READ', Trips, async (req) => {
 
    })
 
    this.on('READ', Trips, async (req, next) => {
 
      return next()
    })
 
    this.after('READ', Trips, async (trips, req) => {
 
    })
 
 
 
    return super.init()
  }
}

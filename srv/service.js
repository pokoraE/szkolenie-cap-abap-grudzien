import cds from '@sap/cds'
 
export class TravelService extends cds.ApplicationService {
  init() {
 
    const { Trips } = cds.entities('TravelService')
 
    this.before(['CREATE', 'UPDATE'], Trips, async (req) => {
      const { max } = await SELECT.one.from(Trips).columns('max(tripNumber) as max')
      req.data.tripNumber = max + 1
 
      const { endDate, startDate } = req.data
      if (endDate < startDate) {
        req.error(400, 'END_BEFORE_START', 'in/endDate', [startDate]);
      }
    })
 
    // this.on('READ', Trips, async (req, next) => {
 
    //   return next()
    // })
 
    this.after('READ', Trips, async (trips, req) => {
 
    })
 
 
 
    return super.init()
  }
}
 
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
    this.on('settleApproved', async (req) => {
      const count = await UPDATE(Trips).set({ status_code: 'P' }).where({ status_code: 'A' })
      req.info(`Delegations Processed ${count}`)
      return count;
    });
 
    this.on('approve', Trips, async (req) => {
      return changeStatus(req, ['S'], 'A')
 
    });
    this.on('submit', Trips, async (req) => {
      return changeStatus(req, ['D'], 'S')
 
    });
    this.on('reject', Trips, async (req) => {
      return changeStatus(req, ['S'], 'R')
 
    });
 
    async function changeStatus(req, allowedStatuses, newStatus) {
      const { ID } = req.params[0]
      const trip = await SELECT.one.from(Trips, ID).columns('status_code')
      if (!trip) return req.reject(404, `Delegacja ${ID} nie istnieje`)
      // Save wersji roboczej nadpisałby nowy status starym, więc najpierw Save albo Discard
      const draft = await SELECT.one.from(Trips.drafts, ID).columns('ID')
      if (draft) return req.reject(409, 'Delegacja jest w edycji. Zapisz albo odrzuć zmiany i spróbuj ponownie.')
      if (!allowedStatuses.includes(trip.status_code)) {
        return req.reject(409, `Nie można zmienić statusu z ${trip.status_code} na ${newStatus}`)
      }
      await UPDATE(Trips, ID).with({ status_code: newStatus })
    }
 
    this.on('getExchangeRate', async (req) => {
      const { fromCurrency, toCurrency, date = new Date().toISOString().slice(0, 10) } = req.data
      const API = await cds.connect.to('FrankfurterApi')
      const result = await API.get(`/rate/${fromCurrency}/${toCurrency}?date=${date}`)
      console.log(result.rate)
      return result.rate
 
    })
 
    return super.init()
  }
}
 
 
 
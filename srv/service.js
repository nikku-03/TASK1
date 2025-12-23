const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {

  const { SalesOrders } = this.entities;

  // CREATE
  this.before('CREATE', SalesOrders, req => {
    req.data.createdAt = new Date();
    req.data.createdBy = req.user?.id || 'SYSTEM';
  });

  // DELETE validation
  this.before('DELETE', SalesOrders, async req => {
    const data = await SELECT.one.from(SalesOrders).where(req.data);
    if (data.status === 'APPROVED') {
      req.reject(400, 'Approved orders cannot be deleted');
    }
  });

  // NORTHWIND FUNCTION
  this.on('getNorthwindProducts', async () => {
    const response = await fetch(
      'https://services.odata.org/Northwind/Northwind.svc/Products?$format=json'
    );
    return JSON.stringify(await response.json());
  });
});

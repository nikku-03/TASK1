using my.capm.db as db from '../db/schema';

@requires: 'authenticated-user'
@restrict: [
    { grant: 'READ', to: 'Viewer' },
    { grant: '*', to: 'Admin' }
]

service CatalogService @(path: '/catalog') {

  @odata.draft.enabled
  entity SalesOrders as projection on db.SalesOrders;

//   @odata.draft.enabled
  entity SalesOrderItems as projection on db.SalesOrderItems;

}
// annotate CatalogService.SalesOrders with @(
//   restrict: [
//     { grant: ['READ'], to: 'Viewer' },
//     { grant: ['*'], to: 'Admin' }
//   ]
// );
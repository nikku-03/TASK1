namespace my.capm.db;

entity SalesOrders {
  key ID           : UUID;
      salesOrderNo : String(20) @title: 'Sales Order No';
      salesOrg     : String(10) @title: 'Sales Organization';
      netValue     : Decimal(15,2);
      currency     : String(3);
      status       : String(20) default 'PENDING';
      createdAt    : Timestamp;
      createdBy    : String(100);

      items        : Composition of many SalesOrderItems
                     on items.parent = $self;
}

entity SalesOrderItems {
  key ID          : UUID;
      parent      : Association to SalesOrders;
      productID   : String(20) @assert.format: '^[A-Z0-9]+$';
      quantity    : Integer;
      price       : Decimal(13,2);
}

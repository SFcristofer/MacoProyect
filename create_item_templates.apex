cgcloud__Order_Template__c pedidoTpl = [SELECT Id FROM cgcloud__Order_Template__c WHERE Name = 'Mako Pedido' LIMIT 1];
cgcloud__Order_Template__c cotizacionTpl = [SELECT Id FROM cgcloud__Order_Template__c WHERE Name = 'Mako Cotización' LIMIT 1];

cgcloud__Order_Item_Template__c itemPedido = new cgcloud__Order_Item_Template__c(Name = 'Partida Pedido');
cgcloud__Order_Item_Template__c itemCotizacion = new cgcloud__Order_Item_Template__c(Name = 'Partida Cotización');
insert new List<cgcloud__Order_Item_Template__c>{itemPedido, itemCotizacion};

cgcloud__Order_Item_Order_Template_Association__c assocPedido = new cgcloud__Order_Item_Order_Template_Association__c(
    cgcloud__Order_Item_Template__c = itemPedido.Id,
    cgcloud__Order_Template__c = pedidoTpl.Id
);
cgcloud__Order_Item_Order_Template_Association__c assocCotizacion = new cgcloud__Order_Item_Order_Template_Association__c(
    cgcloud__Order_Item_Template__c = itemCotizacion.Id,
    cgcloud__Order_Template__c = cotizacionTpl.Id
);
insert new List<cgcloud__Order_Item_Order_Template_Association__c>{assocPedido, assocCotizacion};
System.debug('Item Templates and Associations created successfully.');

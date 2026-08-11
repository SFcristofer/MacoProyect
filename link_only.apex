Id assortmentId = '0aOWD0000000Bpt2AE';
Id pedidoId = 'a4MWD000000Oe4L2AS'; // Mako Pedido
Id cotizacionId = 'a4MWD000000Oe4M2AS'; // Mako Cotizacion

delete [SELECT Id FROM cgcloud__Product_Assortment_Order_Template__c WHERE cgcloud__Order_Template__c IN (:pedidoId, :cotizacionId)];

cgcloud__Product_Assortment_Order_Template__c paot1 = new cgcloud__Product_Assortment_Order_Template__c(
    cgcloud__Product_Assortment__c = assortmentId,
    cgcloud__Order_Template__c = pedidoId
);
cgcloud__Product_Assortment_Order_Template__c paot2 = new cgcloud__Product_Assortment_Order_Template__c(
    cgcloud__Product_Assortment__c = assortmentId,
    cgcloud__Order_Template__c = cotizacionId
);
insert new List<cgcloud__Product_Assortment_Order_Template__c>{paot1, paot2};

System.debug('Plantillas enlazadas al Surtido');

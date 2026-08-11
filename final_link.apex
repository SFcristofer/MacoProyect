Id assortmentId = '0aOWD0000000Bpt2AE';
Id patId = 'a4gWD000002crQLYAY'; // Sales Document Assortment Template con Sales Org 0001

// Asignar plantilla al Assortment
Assortment a = [SELECT Id FROM Assortment WHERE Id = :assortmentId];
a.put('cgcloud__Product_Assortment_Template__c', patId);
update a;

// Link Assortment to the Order Templates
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

System.debug('Plantillas de surtido enlazadas');

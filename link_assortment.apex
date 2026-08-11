Id accountId = '001WD00000tLzooYAC';
Id assortmentId = '0aOWD0000000Bpt2AE';

// Set Sales Org on Assortment
Assortment a = [SELECT Id FROM Assortment WHERE Id = :assortmentId];
a.put('cgcloud__Sales_Org__c', '0001');
update a;

// Delete old StoreAssortment for this account if any to prevent collision
delete [SELECT Id FROM StoreAssortment WHERE AccountId = :accountId];

// Create new StoreAssortment with today's date
StoreAssortment sa = new StoreAssortment(
    AccountId = accountId,
    AssortmentId = assortmentId,
    StartDate = System.today()
);
insert sa;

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

// Make sure the Visit is linked to the Account "Mako Tienda Matriz"
List<Visit> visits = [SELECT Id FROM Visit WHERE Status != 'Completed' LIMIT 1];
if(!visits.isEmpty()) {
    visits[0].AccountId = accountId;
    visits[0].PlannedVisitStartTime = System.today();
    update visits;
}

System.debug('Todo enlazado');

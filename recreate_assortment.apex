Id oldAssortmentId = '0aOWD0000000Bpt2AE';
Id accountId = '001WD00000tLzooYAC';

// Create a new Assortment with Sales Org
Assortment newA = new Assortment(
    Name = 'Surtido Tienda Matriz (Real)',
    cgcloud__Sales_Org__c = '0001'
);
insert newA;

// Clone the products from the old assortment to the new one
List<AssortmentProduct> newProds = new List<AssortmentProduct>();
for(AssortmentProduct oldP : [SELECT ProductId FROM AssortmentProduct WHERE AssortmentId = :oldAssortmentId]) {
    newProds.add(new AssortmentProduct(
        AssortmentId = newA.Id,
        ProductId = oldP.ProductId
    ));
}
if(!newProds.isEmpty()) insert newProds;

// Delete old StoreAssortment for this account if any to prevent collision
delete [SELECT Id FROM StoreAssortment WHERE AccountId = :accountId];

// Create new StoreAssortment with today's date
StoreAssortment sa = new StoreAssortment(
    AccountId = accountId,
    AssortmentId = newA.Id,
    StartDate = System.today()
);
insert sa;

// Link Assortment to the Order Templates
Id pedidoId = 'a4MWD000000Oe4L2AS'; // Mako Pedido
Id cotizacionId = 'a4MWD000000Oe4M2AS'; // Mako Cotizacion

delete [SELECT Id FROM cgcloud__Product_Assortment_Order_Template__c WHERE cgcloud__Order_Template__c IN (:pedidoId, :cotizacionId)];

cgcloud__Product_Assortment_Order_Template__c paot1 = new cgcloud__Product_Assortment_Order_Template__c(
    cgcloud__Product_Assortment__c = newA.Id,
    cgcloud__Order_Template__c = pedidoId
);
cgcloud__Product_Assortment_Order_Template__c paot2 = new cgcloud__Product_Assortment_Order_Template__c(
    cgcloud__Product_Assortment__c = newA.Id,
    cgcloud__Order_Template__c = cotizacionId
);
insert new List<cgcloud__Product_Assortment_Order_Template__c>{paot1, paot2};

System.debug('Nuevo Assortment creado y enlazado');

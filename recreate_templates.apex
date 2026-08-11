delete [SELECT Id FROM cgcloud__Order_Item_Order_Template_Association__c WHERE cgcloud__Order_Template__r.Name IN ('Mako Pedido', 'Mako Cotización')];
delete [SELECT Id FROM cgcloud__Order_Item_Template__c WHERE Name IN ('Partida Pedido', 'Partida Cotización')];
delete [SELECT Id FROM cgcloud__Order_Template__c WHERE Name IN ('Mako Pedido', 'Mako Cotización')];

cgcloud__Order_Template__c t1 = new cgcloud__Order_Template__c(Name='Mako Pedido', cgcloud__Active__c=true, cgcloud__Sales_Org__c='0001');
cgcloud__Order_Template__c t2 = new cgcloud__Order_Template__c(Name='Mako Cotización', cgcloud__Active__c=true, cgcloud__Sales_Org__c='0001');
insert new List<cgcloud__Order_Template__c>{t1, t2};

cgcloud__Order_Item_Template__c it1 = new cgcloud__Order_Item_Template__c(Name='Partida Pedido', cgcloud__Sales_Org__c='0001');
cgcloud__Order_Item_Template__c it2 = new cgcloud__Order_Item_Template__c(Name='Partida Cotización', cgcloud__Sales_Org__c='0001');
insert new List<cgcloud__Order_Item_Template__c>{it1, it2};

insert new List<cgcloud__Order_Item_Order_Template_Association__c>{
    new cgcloud__Order_Item_Order_Template_Association__c(cgcloud__Order_Item_Template__c=it1.Id, cgcloud__Order_Template__c=t1.Id),
    new cgcloud__Order_Item_Order_Template_Association__c(cgcloud__Order_Item_Template__c=it2.Id, cgcloud__Order_Template__c=t2.Id)
};

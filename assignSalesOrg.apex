Id userId = [SELECT Id FROM User WHERE Username='promotor@maco.com' LIMIT 1].Id;
Id salesOrgId = [SELECT Id FROM cgcloud__Sales_Organization__c WHERE cgcloud__Sales_Org_Value__c = '0001' LIMIT 1].Id;
cgcloud__Sales_Organization_User__c sou = new cgcloud__Sales_Organization_User__c(
    cgcloud__User__c = userId,
    cgcloud__Sales_Organization__c = salesOrgId
);
insert sou;

Id storeId = '001WD00000tLzooYAC';
try {
    SObject ext = (SObject)Type.forName('cgcloud__Account_Extension__c').newInstance();
    ext.put('cgcloud__Account__c', storeId);
    ext.put('cgcloud__State__c', '010');
    // Store, Order, Payer, Delivery roles
    ext.put('cgcloud__Store_Role_Valid_From__c', Date.today().addDays(-10));
    ext.put('cgcloud__Store_Role_Valid_Thru__c', Date.newInstance(2099, 12, 31));
    
    ext.put('cgcloud__Order_Role_Valid_From__c', Date.today().addDays(-10));
    ext.put('cgcloud__Order_Role_Valid_Thru__c', Date.newInstance(2099, 12, 31));
    
    ext.put('cgcloud__Delivery_Role_Valid_From__c', Date.today().addDays(-10));
    ext.put('cgcloud__Delivery_Role_Valid_Thru__c', Date.newInstance(2099, 12, 31));
    
    ext.put('cgcloud__Payer_Role_Valid_From__c', Date.today().addDays(-10));
    ext.put('cgcloud__Payer_Role_Valid_Thru__c', Date.newInstance(2099, 12, 31));
    
    insert ext;
    System.debug('Account Extension inserted successfully');
} catch(Exception e) {
    System.debug('Error inserting extension: ' + e.getMessage());
}

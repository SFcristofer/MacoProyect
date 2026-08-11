User[] users = [SELECT Id, Name, Username FROM User WHERE Username = 'soporte.technovalue@maco.com.mx' LIMIT 1];
if (!users.isEmpty()) {
    User u = users[0];
    System.debug('User: ' + u.Username + ' (' + u.Id + ')');
    try {
        String query = 'SELECT UserId, HasU2F, HasAuthenticator, HasSalesforceAuthenticator, HasTotp FROM TwoFactorMethodsInfo WHERE UserId = \'' + u.Id + '\'';
        List<SObject> methods = Database.query(query);
        System.debug('TwoFactorMethodsInfo: ' + JSON.serialize(methods));
    } catch (Exception e) {
        System.debug('Error querying TwoFactorMethodsInfo: ' + e.getMessage());
    }
} else {
    System.debug('User not found.');
}

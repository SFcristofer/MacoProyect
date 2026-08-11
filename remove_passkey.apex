User[] users = [SELECT Id, Username FROM User WHERE Username = 'soporte.technovalue@maco.com.mx' LIMIT 1];
if (!users.isEmpty()) {
    Id userId = users[0].Id;
    System.debug('Eliminando MFA para: ' + users[0].Username);
    
    // U2F (Llaves de seguridad antiguas)
    try { 
        System.UserManagement.deregisterVerificationMethod(userId, Auth.VerificationMethod.U2F); 
        System.debug('U2F Desvinculado'); 
    } catch(Exception e) { System.debug('U2F error: ' + e.getMessage()); }


    // Salesforce Authenticator
    try { 
        System.UserManagement.deregisterVerificationMethod(userId, Auth.VerificationMethod.SALESFORCE_AUTHENTICATOR); 
        System.debug('SF_AUTH Desvinculado'); 
    } catch(Exception e) { System.debug('SF Auth error: ' + e.getMessage()); }

    // TOTP (Google Authenticator, Microsoft Authenticator)
    try { 
        System.UserManagement.deregisterVerificationMethod(userId, Auth.VerificationMethod.TOTP); 
        System.debug('TOTP Desvinculado'); 
    } catch(Exception e) { System.debug('TOTP error: ' + e.getMessage()); }

} else {
    System.debug('Usuario no encontrado.');
}

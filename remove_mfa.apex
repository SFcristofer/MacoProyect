Id userId = '005al0000037c3dAAA';
try { 
    System.UserManagement.deregisterVerificationMethod(userId, Auth.VerificationMethod.U2F); 
    System.debug('U2F Eliminado'); 
} catch(Exception e) {
    System.debug('U2F error: ' + e.getMessage());
}

try { 
    System.UserManagement.deregisterVerificationMethod(userId, Auth.VerificationMethod.SALESFORCE_AUTHENTICATOR); 
    System.debug('SF_AUTH Eliminado'); 
} catch(Exception e) {
    System.debug('SF Auth error: ' + e.getMessage());
}

try { 
    System.UserManagement.deregisterVerificationMethod(userId, Auth.VerificationMethod.TOTP); 
    System.debug('TOTP Eliminado'); 
} catch(Exception e) {
    System.debug('TOTP error: ' + e.getMessage());
}

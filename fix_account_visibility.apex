Id storeId = '001WD00000tLzooYAC';
User u = [SELECT Id FROM User WHERE Username = 'promotor@maco.com' LIMIT 1];

// Create AccountTeamMember
try {
    AccountTeamMember atm = new AccountTeamMember(
        AccountId = storeId,
        UserId = u.Id,
        TeamMemberRole = 'Account Manager',
        AccountAccessLevel = 'Edit',
        OpportunityAccessLevel = 'None',
        CaseAccessLevel = 'None'
    );
    insert atm;
    System.debug('AccountTeamMember inserted.');
} catch(Exception e) {
    System.debug('AccountTeamMember Error: ' + e.getMessage());
}

// Create an AccountShare manually just in case
try {
    AccountShare ash = new AccountShare(
        AccountId = storeId,
        UserOrGroupId = u.Id,
        AccountAccessLevel = 'Edit',
        OpportunityAccessLevel = 'None',
        CaseAccessLevel = 'None',
        RowCause = 'Manual'
    );
    insert ash;
    System.debug('AccountShare inserted.');
} catch(Exception e) {
    System.debug('AccountShare Error: ' + e.getMessage());
}

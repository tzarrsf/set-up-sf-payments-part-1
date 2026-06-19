// Get the running user and verify they have the System Administrator profile
User runningUser = [
    SELECT Id, Username, Name, Profile.Name
    FROM User
    WHERE Id = :UserInfo.getUserId()
    LIMIT 1
];

if (runningUser.Profile == null || runningUser.Profile.Name != 'System Administrator') {
    System.debug('Exiting: the running user does not have the System Administrator profile.');
    return;
}

System.debug('Running User Id: ' + runningUser.Id +
             ' | Username: ' + runningUser.Username +
             ' | Name: ' + runningUser.Name);

// Look up the permission set
PermissionSet ps = [
    SELECT Id, Name, Label
    FROM PermissionSet
    WHERE Label = 'Payments Administrator'
    LIMIT 1
];

System.debug('Permission Set Id: ' + ps.Id +
             ' | Name: ' + ps.Name +
             ' | Label: ' + ps.Label);

// Check whether the running user already has the permission set
Integer existingAssignments = [
    SELECT COUNT()
    FROM PermissionSetAssignment
    WHERE AssigneeId = :runningUser.Id
    AND PermissionSetId = :ps.Id
];

if (existingAssignments == 0) {
    insert new PermissionSetAssignment(
        AssigneeId = runningUser.Id,
        PermissionSetId = ps.Id
    );
    System.debug('Permission set assigned to running user.');
} else {
    System.debug('Running user already has the permission set.');
}
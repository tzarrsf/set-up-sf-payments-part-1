String delimiter = ' │ ';

// Current user
User runningUser = [
    SELECT Id, Username, Name
    FROM User
    WHERE Id = :UserInfo.getUserId()
    LIMIT 1
];

System.debug(
    'USER: ' +
    runningUser.Id + delimiter +
    runningUser.Username + delimiter +
    runningUser.Name
);

// Permission Set
PermissionSet ps = [
    SELECT Id, Name, Label
    FROM PermissionSet
    WHERE Label = 'Payments Administrator'
    LIMIT 1
];

System.debug(
    'PERMISSION SET: ' +
    ps.Id + delimiter +
    ps.Name + delimiter +
    ps.Label
);

// Junction record linking the user and permission set
List<PermissionSetAssignment> psaList = [
    SELECT Id, AssigneeId, PermissionSetId
    FROM PermissionSetAssignment
    WHERE AssigneeId = :runningUser.Id
    AND PermissionSetId = :ps.Id
    LIMIT 1
];

if (psaList.isEmpty()) {
    System.debug(
        'NO ASSIGNMENT FOUND: ' +
        runningUser.Name +
        ' (' + runningUser.Username + ')' +
        delimiter +
        ps.Name
    );
} else {
    PermissionSetAssignment psa = psaList[0];

    System.debug(
        'PERMISSION SET ASSIGNMENT: ' +
        psa.Id +
        delimiter + 'AssigneeId=' + psa.AssigneeId +
        delimiter + 'PermissionSetId=' + psa.PermissionSetId
    );

    System.debug(
        'CONFIRMED: ' +
        runningUser.Name +
        ' (' + runningUser.Username + ')' +
        delimiter +
        ps.Name +
        delimiter +
        'PermissionSetAssignmentId=' + psa.Id
    );
}
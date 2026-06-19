// Add the Authenticated Payer permission set to the external buyer/shopper
// permission set group (for example, Commerce_Shopper).

String delimiter = ' │ ';

String permissionSetGroupDeveloperName = 'Commerce_Shopper';
String permissionSetLabel = 'Authenticated Payer';

// Look up the permission set group
PermissionSetGroup psg = [
    SELECT Id, DeveloperName, MasterLabel, Status
    FROM PermissionSetGroup
    WHERE DeveloperName = :permissionSetGroupDeveloperName
    LIMIT 1
];

System.debug(
    'PERMISSION SET GROUP: ' +
    psg.Id + delimiter +
    psg.DeveloperName + delimiter +
    psg.MasterLabel + delimiter +
    'Status=' + psg.Status
);

// Look up the Authenticated Payer permission set
PermissionSet ps = [
    SELECT Id, Name, Label
    FROM PermissionSet
    WHERE Label = :permissionSetLabel
    LIMIT 1
];

System.debug(
    'PERMISSION SET: ' +
    ps.Id + delimiter +
    ps.Name + delimiter +
    ps.Label
);

// Check whether the permission set is already in the group
List<PermissionSetGroupComponent> existingComponents = [
    SELECT Id, PermissionSetGroupId, PermissionSetId
    FROM PermissionSetGroupComponent
    WHERE PermissionSetGroupId = :psg.Id
    AND PermissionSetId = :ps.Id
    LIMIT 1
];

if (existingComponents.isEmpty()) {

    insert new PermissionSetGroupComponent(
        PermissionSetGroupId = psg.Id,
        PermissionSetId = ps.Id
    );

    // Requery so we can display the newly-created junction record
    PermissionSetGroupComponent psgc = [
        SELECT Id, PermissionSetGroupId, PermissionSetId
        FROM PermissionSetGroupComponent
        WHERE PermissionSetGroupId = :psg.Id
        AND PermissionSetId = :ps.Id
        LIMIT 1
    ];

    System.debug(
        'PERMISSION SET GROUP COMPONENT: ' +
        psgc.Id +
        delimiter +
        'PermissionSetGroupId=' + psgc.PermissionSetGroupId +
        delimiter +
        'PermissionSetId=' + psgc.PermissionSetId
    );

    System.debug(
        'CONFIRMED: ' +
        psg.MasterLabel +
        delimiter +
        ps.Name +
        delimiter +
        'PermissionSetGroupComponentId=' + psgc.Id
    );

} else {

    PermissionSetGroupComponent psgc = existingComponents[0];

    System.debug(
        'PERMISSION SET GROUP COMPONENT: ' +
        psgc.Id +
        delimiter +
        'PermissionSetGroupId=' + psgc.PermissionSetGroupId +
        delimiter +
        'PermissionSetId=' + psgc.PermissionSetId
    );

    System.debug(
        'ALREADY PRESENT: ' +
        psg.MasterLabel +
        delimiter +
        ps.Name +
        delimiter +
        'PermissionSetGroupComponentId=' + psgc.Id
    );
}
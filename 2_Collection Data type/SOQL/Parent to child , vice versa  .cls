//Child → Parent

//Requirement: Retrieve Opportunities with their Account's Industry.

SELECT Id, Name, Account.Industry
FROM Opportunity

//Parent → Child

//Requirement: Retrieve Accounts with their related Opportunities.

SELECT Id, Name,
       (SELECT Id, Name, StageName FROM Opportunities)  // not opportunity , its opportunitues , becasue s have to add , its mean child relationship
FROM Account
SELECT Id, Name,
       (SELECT Id, FirstName, LastName FROM Contacts) // Because Contacts is the child relationship name used when querying Contacts from Account.
FROM Account

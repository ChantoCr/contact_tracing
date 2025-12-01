 public with sharing class CTPersonController {
    
    public static String getToken(String mobileNo) {
        
        //unique token generation using MD5 and base64 encoding
        Blob value = Blob.valueOf(mobileNo);
        Blob hash = Crypto.generateDigest('MD5', value);

        // get the string value of hash blob and retornded encoded string
        return EncodingUtil.base64Encode(hash);
    }

    //public static List<Person__c> listName = new List<Person__c>();
    public static List<Person__c> getRecentHealChanged(){
        //List<Person__c> people = [SELECT Token__c, Status_Update_Date__c, Mobile__c, Health_Status__c, Id, Name FROM Person__c ORDER BY Status_Update_Date__c DESC Limit 100];
        return [SELECT Token__c, Status_Update_Date__c, Mobile__c, Health_Status__c, Id, Name FROM Person__c ORDER BY Status_Update_Date__c DESC Limit 100];
    }

    public static List<Person__c> searchProple(String searchTerm){

        searchTerm = searchTerm + '%';
        return [SELECT Id, Name, Health_Status__c, Mobile__c, Status_Update_Date__c, Token__c 
            FROM Person__c 
            WHERE Name LIKE :searchTerm
                OR Mobile__c LIKE :searchTerm 
                OR Token__c LIKE :searchTerm 
            ORDER BY Status_Update_Date__c DESC NULLS LAST ];
    }

    public static Person__c getPersonById(String personId) {
        List<Person__c> people = [SELECT Token__c, Status_Update_Date__c, Mobile__c, Health_Status__c, Id, Name 
            FROM Person__c 
            WHERE Id =: personId
        ];

        if (people != null && people.size() > 0) {
            return people[0];
        } 
        return null;
    }

}
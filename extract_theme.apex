ContentVersion cv = [SELECT VersionData FROM ContentVersion WHERE Id = '068WD00000CdDjFYAV'];
System.debug('BASE64_START' + EncodingUtil.base64Encode(cv.VersionData) + 'BASE64_END');

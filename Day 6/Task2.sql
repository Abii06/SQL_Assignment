--Use REGEXP_SUBSTR and REGEXP_COUNT to extract and count area codes from raw call-detail text.

select * from Call_Records
--Extract area codes using REGEXP_SUBSTR
SELECT CallRecordID,RawCallDetail,REGEXP_SUBSTR(RawCallDetail,'\+91-(\d{3,4})-',1,1,'c',1) AS AreaCode 
FROM Call_Records;

--Count area codes using REGEXP_COUNT
SELECT CallRecordID,RawCallDetail,REGEXP_COUNT(RawCallDetail,'\+91-\d{3,4}-') AS AreaCodeCount 
FROM Call_Records;
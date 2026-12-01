Select [Source] ,[PackageStart], [Event_Date], [PackageEnd],[OnError] , DATEDIFF(MINUTE,[PackageStart],[PackageEnd]) as 'Minutes_to_Run'
from 
( Select [Source], cast(starttime as date) as 'Event_Date', Event, starttime from sysssislog WITH (NOLOCK)) p
Pivot
( Max(starttime) for event in ([PackageStart],[PackageEnd],[OnError])
) as pvt 
Where  [PackageStart] >= DATEADD(MONTH,-2,GETDATE())
and [Source] like '%Daily%01%'
order by  [PackageStart] desc ,   DATEDIFF(MINUTE,[PackageStart],[PackageEnd]) desc ,Source desc  
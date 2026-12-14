SELECT 
    CAST(CreationDate AS date) AS PostDate, 
    PostTypeId, 
    COUNT(*) AS NumPosts
FROM Posts
Where PostTypeId = 1
GROUP BY 
    CAST(CreationDate AS date), 
    PostTypeId
ORDER BY 
    CAST(CreationDate as date) ASC;
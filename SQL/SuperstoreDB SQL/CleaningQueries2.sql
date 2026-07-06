select [Order ID], 
Count (*) 
from retailDB
Group by [Order ID]
Having count (*)>=1;
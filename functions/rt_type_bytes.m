function n = rt_type_bytes( typename )
% RT_TYPE_BYTES Approximate number of bytes per scalar element.

switch typename
    case { 'double' }
        n = 8;
    case { 'single', 'int32', 'uint32' }
        n = 4;
    case { 'int16', 'uint16' }
        n = 2;
    case { 'int8', 'uint8', 'logical', 'char' }
        n = 1;
    otherwise
        n = 8;
end
end

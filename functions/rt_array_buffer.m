function buf = rt_array_buffer( data, location, element_type, mapped )
% RT_ARRAY_BUFFER Create a CPU/GPU resident array descriptor.

if nargin < 4
    mapped = false;
end
if nargin < 3 || isempty( element_type )
    element_type = class( data );
end
if nargin < 2 || isempty( location )
    location = 'cpu';
end

if strcmpi( location, 'gpu' )
    if ~isa( data, 'gpuArray' )
        data = gpuArray( data );
    end
else
    if isa( data, 'gpuArray' )
        data = gather( data );
    end
end

buf = struct();
buf.location = lower( location );
buf.element_type = element_type;
buf.size = size( data );
dims = size( data );
if numel( dims ) <= 1
    buf.stride = 1;
else
    buf.stride = [ 1, cumprod( dims( 1 : end - 1 ) ) ];
end
buf.bytes = numel( data ) * rt_type_bytes( element_type );
buf.mapped = mapped;
buf.data = data;
buf.upload = @() rt_array_buffer( gather( data ), 'gpu', element_type, mapped );
buf.download = @() rt_array_buffer( gather( data ), 'cpu', element_type, mapped );
end

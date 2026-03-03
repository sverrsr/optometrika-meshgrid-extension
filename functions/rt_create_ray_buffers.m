function buffers = rt_create_ray_buffers( rays, location )
% RT_CREATE_RAY_BUFFERS Build GPU/CPU descriptors for ray queues and hits.

if nargin < 2 || isempty( location )
    location = 'cpu';
end
buffers = struct();
buffers.location = lower( location );
buffers.r = rt_array_buffer( rays.r, location, class( rays.r ) );
buffers.n = rt_array_buffer( rays.n, location, class( rays.n ) );
buffers.w = rt_array_buffer( rays.w, location, class( rays.w ) );
buffers.I = rt_array_buffer( rays.I, location, class( rays.I ) );
buffers.nrefr = rt_array_buffer( rays.nrefr, location, class( rays.nrefr ) );
buffers.att = rt_array_buffer( rays.att, location, class( rays.att ) );
buffers.color = rt_array_buffer( rays.color, location, class( rays.color ) );
end

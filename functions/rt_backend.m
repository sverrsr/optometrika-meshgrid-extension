function cfg = rt_backend()
% RT_BACKEND Runtime selection of ray-tracing array backend.
% Controlled by environment variable USE_GPU_ARRAYS (1/true/on).

cfg = struct();
cfg.flag = getenv( 'USE_GPU_ARRAYS' );
cfg.request_gpu = any( strcmpi( strtrim( cfg.flag ), { '1', 'true', 'on', 'yes' } ) );
cfg.gpu_available = ( exist( 'gpuArray', 'file' ) == 2 ) && ( gpuDeviceCount > 0 );
cfg.use_gpu = cfg.request_gpu && cfg.gpu_available;
if cfg.use_gpu
    cfg.location = 'gpu';
    cfg.device_name = gpuDevice().Name;
else
    cfg.location = 'cpu';
    cfg.device_name = 'CPU';
end
end

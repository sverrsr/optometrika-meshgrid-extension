function max_abs_diff = example_gpu_arrays_compare()
% Compare CPU and GPU array backends for a simple ray tracing scene.
%
% Uses the same element construction style as example1 to keep compatibility
% with this codebase API.

fprintf( 'Running CPU/GPU parity test...\n' );

nrays = 500;
bench = Bench;

aper = Aperture( [ 5 0 0 ], [ 25 80 ] );
bench.append( aper );

lens1 = Lens( [ 40 0 0 ], 58, 40, -1, { 'air' 'bk7' } );
lens2 = Lens( [ 60 0 0 ], 58, -70, -3, { 'bk7' 'air' } );
bench.append( { lens1, lens2 } );

screen = Screen( [ 50.3 0 0 ], 10, 10, 128, 128 );
bench.append( screen );

rays_in = Rays( nrays, 'collimated', [ 0 0 0 ], [ 1 0 0 ], 58, 'hexagonal' );

setenv( 'USE_GPU_ARRAYS', '0' );
rays_cpu = bench.trace( rays_in );
img_cpu = screen.image;
rays_cpu_cnt = sum( rays_cpu( end ).I ~= 0 );

setenv( 'USE_GPU_ARRAYS', '1' );
rays_gpu = bench.trace( rays_in );
img_gpu = screen.image;
rays_gpu_cnt = sum( rays_gpu( end ).I ~= 0 );

if ~isempty( img_cpu ) && ~isempty( img_gpu )
    max_abs_diff = max( abs( img_cpu(:) - img_gpu(:) ) );
else
    max_abs_diff = Inf;
end
fprintf( 'Max image absolute difference: %.3e\n', max_abs_diff );

tol = 1e-9;
assert( isfinite( max_abs_diff ) && max_abs_diff < tol, 'CPU/GPU output mismatch.' );

fprintf( 'CPU rays at output: %d, GPU rays at output: %d\n', rays_cpu_cnt, rays_gpu_cnt );
fprintf( 'Parity test passed.\n' );
end

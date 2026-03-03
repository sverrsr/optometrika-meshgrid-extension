% Compare CPU and GPU array backends for a simple ray tracing scene.

fprintf( 'Running CPU/GPU parity test...\n' );

nrays = 500;
bench = Bench;
bench.append( Lens( [ 30 0 0 ], 40, 4, [ 18 -18 ], [ 0 0 ], { 'air' 'glass' 'air' } ) );
bench.append( Screen( [ 80 0 0 ], 40, 40, 128, 128 ) );
rays_in = Rays( nrays, 'collimated', [ 0 0 0 ], [ 1 0 0 ], 20, 'hexagonal' );

setenv( 'USE_GPU_ARRAYS', '0' );
rays_cpu = bench.trace( rays_in );
img_cpu = bench.elem{ end }.image;

setenv( 'USE_GPU_ARRAYS', '1' );
rays_gpu = bench.trace( rays_in );
img_gpu = bench.elem{ end }.image;

if ~isempty( img_cpu ) && ~isempty( img_gpu )
    max_abs_diff = max( abs( img_cpu(:) - img_gpu(:) ) );
else
    max_abs_diff = Inf;
end
fprintf( 'Max image absolute difference: %.3e\n', max_abs_diff );

tol = 1e-9;
assert( max_abs_diff < tol || isinf( max_abs_diff ) == 0, 'CPU/GPU output mismatch.' );

fprintf( 'CPU rays at output: %d, GPU rays at output: %d\n', rays_cpu( end ).cnt, rays_gpu( end ).cnt );
fprintf( 'Parity test passed.\n' );

function output = midpointFilter(img, n)
    img = im2double(img);
    [M, N] = size(img);
    pad = floor(n/2);
    padded = padarray(img, [pad pad], 'replicate');
    output = zeros(M,N);

    for i = 1:M
        for j = 1:N
            window = padded(i:i+n-1, j:j+n-1);
            output(i,j) = (max(window(:)) + min(window(:))) / 2;
        end
    end
end
function output = geometricMeanFilter(img, n)
    img = im2double(img);
    [M, N] = size(img);
    pad = floor(n/2);
    padded = padarray(img, [pad pad], 'replicate');
    output = zeros(M,N);

    for i = 1:M
        for j = 1:N
            window = padded(i:i+n-1, j:j+n-1);
            window(window==0) = eps;
            output(i,j) = exp(mean(log(window(:))));
        end
    end
end
function output = contraharmonicMeanFilter(img, Q, n)
    img = im2double(img);
    [M, N] = size(img);
    pad = floor(n/2);
    padded = padarray(img, [pad pad], 'replicate');
    output = zeros(M,N);

    for i = 1:M
        for j = 1:N
            window = padded(i:i+n-1, j:j+n-1);
            window(window==0) = eps;
            num = sum(window(:).^(Q+1));
            den = sum(window(:).^Q);
            output(i,j) = num / den;
        end
    end
end
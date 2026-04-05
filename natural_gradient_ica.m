function [W, Y] = natural_gradient_ica(X, learning_rate, max_iter, nonlinearity)
    % Centralizacja
    X = X - mean(X, 2);

    % Whitening
    [E, D] = eig(cov(X'));
    X_white = E * diag(1./sqrt(diag(D))) * E' * X;

    % Inicjalizacja macierzy W
    [n, m] = size(X_white);
    W = randn(n, n);

    % Algorytm ICA
    for iter = 1:max_iter
        % Wyjścia
        Y = W * X_white;

        % Nieliniowość
        switch nonlinearity
            case 'tanh'
                G = tanh(Y);
                G_der = 1 - G.^2;
            case 'exp'
                G = Y .* exp(-0.5 * Y.^2);
                G_der = (1 - Y.^2) .* exp(-0.5 * Y.^2);
            otherwise
                error('Nieznana nieliniowość');
        end

        % Aktualizacja macierzy W
        W = W + learning_rate * (eye(n) + (G * Y') / m) * W;

        % Dekorrelacja symetryczna
        [U, S, V] = svd(W);
        W = U * V';
    end

    % Rozdzielone sygnały
    Y = W * X_white;
end

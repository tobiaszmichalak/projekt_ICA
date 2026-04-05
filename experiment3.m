% Generowanie sygnałów i mieszanie
S = generate_signals();
A = randn(6, 6); % Macierz mieszająca
X = mix_signals(S, A);

% Separacja z funkcją 'tanh'
[~, Y_tanh] = natural_gradient_ica(X, 0.01, 1000, 'tanh');

% Separacja z funkcją 'exp'
[~, Y_exp] = natural_gradient_ica(X, 0.01, 1000, 'exp');

% Wizualizacja wyników
figure;
subplot(2, 1, 1);
plot(Y_tanh'); % Wyniki dla funkcji tanh
title('Separacja z funkcją tanh');
subplot(2, 1, 2);
plot(Y_exp'); % Wyniki dla funkcji exp
title('Separacja z funkcją exp');

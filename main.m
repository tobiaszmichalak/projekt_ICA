% Główna skrypt ICA
% Generowanie sygnałów źródłowych
S = generate_signals();

% Definiowanie macierzy mieszającej
A = randn(4, 6);

% Mieszanie sygnałów
X = mix_signals(S, A);

% Parametry ICA
learning_rate = 0.01;
max_iter = 1000;
nonlinearity = 'tanh';

% Algorytm ICA
[W, Y] = natural_gradient_ica(X, learning_rate, max_iter, nonlinearity);

% Wizualizacja wyników
figure;
for i = 1:4
    subplot(4, 1, i);
    plot(Y(i, :));
    title(['Rozdzielony sygnał ', num2str(i)]);
end

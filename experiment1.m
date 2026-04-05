% Generowanie sygnałów źródłowych
S = generate_signals();

% Parametry
fs = 1000; % Częstotliwość próbkowania
t = 0:1/fs:5-1/fs; % Wektor czasu

% Scenariusz 1: 3 źródła, 5 mieszanin
A1 = randn(5, 3); % Macierz mieszająca (więcej mieszanin niż źródeł)
X1 = mix_signals(S(1:3, :), A1); % Mieszanie sygnałów
[~, Y1] = natural_gradient_ica(X1, 0.01, 1000, 'tanh'); % Separacja ICA

% Scenariusz 2: 5 źródeł, 3 mieszaniny
A2 = randn(3, 5); % Macierz mieszająca (mniej mieszanin niż źródeł)
X2 = mix_signals(S(1:5, :), A2); % Mieszanie sygnałów
[~, Y2] = natural_gradient_ica(X2, 0.01, 1000, 'tanh'); % Separacja ICA

% Wizualizacja wyników
figure;
subplot(2, 1, 1);
plot(Y1'); % Separacja dla scenariusza 1
title('Separacja dla 3 źródeł i 5 mieszanin');
subplot(2, 1, 2);
plot(Y2'); % Separacja dla scenariusza 2
title('Separacja dla 5 źródeł i 3 mieszanin');

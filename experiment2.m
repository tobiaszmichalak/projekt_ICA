% Generowanie sygnałów
S = generate_signals();

% Macierz mieszająca o dobrej kondycji
A_good = orth(randn(6, 6)); % Ortogonalna macierz
X_good = mix_signals(S, A_good); % Mieszanie
[~, Y_good] = natural_gradient_ica(X_good, 0.01, 1000, 'tanh'); % Separacja

% Macierz mieszająca o złej kondycji
A_bad = A_good;
A_bad(1, :) = A_bad(1, :) * 1e-6; % Powoduje złe uwarunkowanie
X_bad = mix_signals(S, A_bad); % Mieszanie
[~, Y_bad] = natural_gradient_ica(X_bad, 0.01, 1000, 'tanh'); % Separacja

% Wizualizacja wyników
figure;
subplot(2, 1, 1);
plot(Y_good'); % Wyniki dla dobrej kondycji
title('Separacja - macierz o dobrej kondycji');
subplot(2, 1, 2);
plot(Y_bad'); % Wyniki dla złej kondycji
title('Separacja - macierz o złej kondycji');

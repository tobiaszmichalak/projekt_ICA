% Wywołanie funkcji generate_signals
S = generate_signals();

% Parametry
fs = 1000; % Częstotliwość próbkowania
t = 0:1/fs:5-1/fs; % Wektor czasu

% Rysowanie sygnałów
figure;
for i = 1:6
    subplot(6, 1, i);
    plot(t, S(i, :));
    title(['Sygnał źródłowy ', num2str(i)]);
end
xlabel('Czas [s]');
function S = generate_signals()
    % Parametry
    fs = 1000; % Częstotliwość próbkowania
    t = 0:1/fs:5-1/fs; % Wektor czasu (5 sekund sygnału)

    % Sygnały predefiniowane
    s1 = sin(2*pi*50*t); % Sinusoida 50 Hz
    
    % Piłokształtny 30 Hz (zamiennik dla sawtooth)
    s2 = 2 * mod(30 * t, 1) - 1;
    
    % Prostokątny 20 Hz (zamiennik dla square)
    s3 = 2 * (mod(20 * t, 1) >= 0.5) - 1;

    % Chirp 100-200 Hz (manualna implementacja)
    f0 = 100; % Początkowa częstotliwość
    f1 = 200; % Końcowa częstotliwość
    T = 5; % Czas trwania sygnału
    s4 = sin(2*pi*(f0*t + (f1-f0)/(2*T)*t.^2)); % Linearny chirp

    % Sygnał kosinusoidalny z szumem
    s5 = cos(2*pi*15*t) + 0.5*randn(size(t)); 

    % Wygaszana sinusoida 10 Hz
    s6 = exp(-t) .* sin(2*pi*10*t);

    % Połączenie w macierz
    S = [s1; s2; s3; s4; s5; s6];
end

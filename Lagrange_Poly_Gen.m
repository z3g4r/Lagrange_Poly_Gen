clc; clear;

stopien = 3;
liczba_punktow = stopien +1;
liczba_zestawow = 5;

zakres_wsp_min = -5;
zakres_wsp_max = 5;

zakres_x_min = -5;
zakres_x_max = 5;

if liczba_punktow ~= stopien + 1
    error('Liczba punktow musi wynosic stopien + 1');
end

mozliwe_x = zakres_x_min:zakres_x_max;

if length(mozliwe_x) < liczba_punktow
    error('Zakres x jest za maly dla podanej liczby punktow');
end

p = randi([zakres_wsp_min, zakres_wsp_max], 1, stopien + 1);

while p(1) == 0
    p(1) = randi([zakres_wsp_min, zakres_wsp_max]);
end

timestamp = datestr(now, 'yyyymmdd_HHMMSS');
nazwa_pliku = ['Secret_Poly_' timestamp '.txt'];

fid = fopen(nazwa_pliku, 'w');

if fid == -1
    error('Nie udalo sie otworzyc pliku');
end

fprintf(fid, 'Wspolczynniki wielomianu od najwyższej potegi do wyrazu wolnego:\n');
fprintf(fid, '%g ', p);
fprintf(fid, '\n');

fclose(fid);

zestawy = {};
i = 0;

while i < liczba_zestawow

    x = sort(randsample(mozliwe_x, liczba_punktow));
    y = polyval(p, x);

    p_interp = polyfit(x, y, stopien);

    if isequal(round(p_interp), p)
        i = i + 1;
        zestawy{i} = [x(:), y(:)];
    end
end

if i < liczba_zestawow
    warning('Nie udalo sie wygenerowac zadanej liczby zestawow');
end

disp('Wygenerowane poprawne zestawy punktów:');

for k = 1:length(zestawy)
    fprintf('\nZestaw %d:\n', k);
    disp(zestawy{k});
end

disp(['Wielomian zapisano w pliku: ' nazwa_pliku]);
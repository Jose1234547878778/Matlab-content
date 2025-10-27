function EDOS4()

    % Parámetros del problema
    f = @(x, y) x^2 + y^3;  % f(x, y)
    x0 = 1;
    y0 = 1;
    xn = 1.4;

    % Ejecutar para ambos pasos
    pasos = [0.1, 0.05];
    colores = {'b', 'r'};
    leyendas = {};
    hold on;
    
    for i = 1:2
        h = pasos(i);
        n = floor((xn - x0) / h) + 1;
        X = zeros(1, n);
        Y = zeros(1, n);

        X(1) = x0;
        Y(1) = y0;

        fprintf('\n--- Resultados para h = %.2f ---\n', h);
        fprintf('Iter  x       y       y_siguiente\n');

        x = x0;
        y = y0;
        for j = 1:n-1
            k1 = f(x, y);
            k2 = f(x + 0.5*h, y + 0.5*h*k1);
            k3 = f(x + 0.5*h, y + 0.5*h*k2);
            k4 = f(x + h, y + h*k3);
            y_next = y + (h/6)*(k1 + 2*k2 + 2*k3 + k4);

            x = x + h;
            y = y_next;

            X(j+1) = x;
            Y(j+1) = y;

            fprintf('%-5d  %.4f  %.4f  %.4f\n', j-1, X(j), Y(j), Y(j+1));
        end

        % Graficar resultados 
        plot(X, Y, 'o-', 'Color', colores{i}, 'LineWidth', 1.5, ...
             'DisplayName', sprintf('h = %.2f', h));
        leyendas{end+1} = sprintf('RK4 h = %.2f', h);
    end

    % Etiquetas de gráfico
    xlabel('x');
    ylabel('y');
    title('Comparación del método RK4 con diferentes pasos');
    legend show;
    grid on;
    hold off;
end

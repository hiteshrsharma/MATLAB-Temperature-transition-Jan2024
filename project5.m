% values of temperature and time data are read
t_data = [6.7105; 6.0088; 6.0965; 5.0439; 5.7456; 5.1316; 4.3421; 4.9561; 4.2544; 3.0263; 3.7281; 4.4298; 2.9386; 3.2018; 27.9386; 25.6579; 24.4298; 22.2368; 20.8333; 19.5175; 17.8509; 16.4474; 16.2719; 16.0965; 14.3421; 14.6053; 13.0263; 13.0263; 11.2719; 10.9211];
t_values = [2.6498; 6.7972; 12.3272; 14.6313; 18.0876; 19.2396; 23.1567; 25.9217; 28.6866; 33.7558; 36.5207; 39.9770; 42.0507; 45.2765; 60.0230; 62.5576; 65.3226; 68.5484; 69.4372; 75.9217; 77.8387; 79.8388; 83.0645; 86.0599; 86.9816; 89.7465; 91.3594; 94.9352; 96.8894; 98.9631];
% making figure of given values
figure;
plot(t_values, t_data, 'o-');
xlabel('Time');
ylabel('Temp C');
title('Temp Data in C');
% Error data assuming a constant error
error_t_data = 0.1 * ones(size(t_data)); 
% Calculating time instance using spline
spline_fit = spline(t_values, t_data);
spline_derivative = ppval(fnder(spline_fit), t_values);
% to find the maximum derivative
[~, max_derivative_idx] = max(spline_derivative);
transition_time_spline = t_values(max_derivative_idx);
% showing the estimated transition time using spline
disp(['Estimated transition time using spline: ' num2str(transition_time_spline) ' s']);
% fitting line for first set and exponential for remaining set of values
% fixing the break points for different set
phase1_idx = t_values < 46;
phase2_idx = t_values > 60;
% fitting the line
line_fit = polyfit(t_values(phase1_idx), t_data(phase1_idx), 1);
% fitting exponential curve
exp_fit = fit(t_values(phase2_idx), t_data(phase2_idx), 'exp1');
% extrapolating the fitting for transition
transition_start = min(t_values);
transition_end = max(t_values);
line_values = polyval(line_fit, transition_start:transition_end);
exp_values = feval(exp_fit, transition_start:transition_end);
% getting both coefficients values
disp(['line fit coefficient: ' num2str(line_fit)]);
disp(['exponential fit coefficient: ' num2str(coeffvalues(exp_fit))]);
% showing both figures
figure;
plot(t_values, t_data, 'o', 'DisplayName', 'Observations');
hold on;
plot(transition_start:transition_end, line_values, 'r', 'DisplayName', 'Line Fit');
plot(transition_start:transition_end, exp_values, 'b', 'DisplayName', 'Exponential Fit');
xlabel('Time');
ylabel('Temp C');
legend;
title('Temperature measurement and fitted models');
% calculating the temperature transition amount for the line fit
transition_temp_line = abs(line_values(1) - line_values(end));
% showing estimated transition temperature for the line fit
disp(['Estimated transition temperature (Line Fit): ' num2str(transition_temp_line) '°C']);
% calculating error
error_transition_line = sqrt(sum(error_t_data(phase1_idx).^2));
error_transition_exp = sqrt(sum(error_t_data(phase2_idx).^2));
% display the estimated errors in temperature transition
disp(['Estimated error in temperature transition (Line Fit): ' num2str(error_transition_line) ' °C']);
disp(['Estimated error in temperature transition (Exponential Fit): ' num2str(error_transition_exp) ' °C']);
clc;
clear;
%x = [0 1 2 3];
%f = [1 2.7183 7.3891 20.0855];
%point = 1.5;
x = [1 2 3 4];
f = [0 0.3010 0.4771 0.6021];
point = 2.5;
tic;
len = length(x);
result = 0;
iterations = 0;
for i=1:len
    multi=1;
    for j=1:len
        iterations = iterations + 1;
        if (i~=j)
            multi = multi * ((point-x(j))/(x(i)-x(j)));
        end
    end
    result = result + multi*f(i);
end
elapsed_time = toc;
fprintf('Task 1 - Lagrange Interpolation:\n');
fprintf('Result = %.4f\n', result);
fprintf('Iterations = %d\n', iterations);
fprintf('Elapsed Time = %.6f sec\n', elapsed_time);

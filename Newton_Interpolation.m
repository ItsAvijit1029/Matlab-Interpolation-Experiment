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
order = len-1;
basis = zeros(order+1,len);
basis(1,:) = f(:);
k=1;
iterations = 0;
for i=2:order+1
    for j=i:len
        basis(i,j) = (basis(i-1,j)-basis(i-1,j-1))/(x(j)-x(j-k));
        iterations = iterations + 1;
    end
    k = k+1;
end
a = diag(basis);
result = 0;
for i=1:length(a)
    multi=1;
    for j=i-1:-1:1
        multi = multi*(point-x(j));
    end
    result = result + a(i)*multi;
end
elapsed_time = toc;
fprintf('Task 1 - Newton Interpolation:\n');
fprintf('Result = %.4f\n', result);
fprintf('Iterations = %d\n', iterations);
fprintf('Elapsed Time = %.6f sec\n', elapsed_time);

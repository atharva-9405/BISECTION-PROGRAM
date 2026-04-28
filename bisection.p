BISECTION PROGRAM

% PRN Number-122B1G125
clc
clear all
fstr=input('Enter the function=','s')
f=inline(fstr)
x1=input('Enter the value of x1=')
x2=input('Enter the value of x2=')
n=input('Enter the number of Iterations=')
y1=f(x1)
y2=f(x2)
while ((y1*y2)>0)
   x1=input('Enter again initial guess x1=')
   x2=input('Enter again initial guess x2=')
   y1=f(x1)
   y2=f(x2)
end
for i=1:n
   x3=(x1+x2)/2
   y3=f(x3)
   if ((y1*y3)<0)
       x2=x3
       y2=f(x2)
       y3=f(x3)
   else
       x1=x3
       y1=f(x1)
       y2=f(x2)
   end
end
fprintf('Root of the Equation x3=%f' ,x3)

Newton Raphson Method

% 122B1G125
% Yash Oswal
% B3
% Newton Raphson Method
clc
clear all
f=inline('exp(x)*cos(x)-1.4');
df=inline('exp(x)*(-sin(x))+cos(x)*exp(x)');
ddf=inline('-exp(x)*2*sin(x)');
x1=input('Enter the initial guess x1=');
y1=f(x1);
y2=df(x1);
y3=ddf(x1);
Acc=input('Enter the Accuracy=');
a=(y1*y3)/(y2*y2);
while (abs(a)>1)
   x1=input('Again enter the Initial Guess x1');
   y1=f(x1);
   y2=df(x1);
end
x2=x1-(y1/y2);
while (abs(x2-x1)>Acc)
   x1=x2;
   y1=f(x1);
   y2=df(x1);
   x2=x1-(y1/y2);
end
fprintf('Root of the Equation x2=%0.4f',x2)


GAUSS ELIMINATION

%PRN-122B1G125
%Yash Oswal
%B3
clc
clear all
A=input('Enter the matrix A=')
B=input('Enter the matrix B=')
N=length(B)
x=zeros(N,1)
Aug=[A B];
for j=1:N-1
   for i=j+1:N
       m=Aug(i,j)/Aug(j,j)
       Aug(i,:)=Aug(i,:)-m*Aug(j,:)
   end
end
Aug
x(N)=Aug(N,N+1)/Aug(N,N)
for k=N-1:-1:1
   x(k)=(Aug(k,N+1)-Aug(k,k+1:N)*x(k+1:N))/Aug(k,k)
end

Gauss Seidal Method

%Gauss Sedial Method
%122B1G125
%Yash Oswal
%B3
clc
clear all
fstr1=input('Enter the function x=','s');
fx=inline(fstr1);
fstr2=input('Enter the function y=','s');
fy=inline(fstr2);
fstr3=input('Enter the function z=','s');
fz=inline(fstr3);
n=input('Enter the no. of iteretion n=');
fprintf('\nx \ty \tz')
x=0;
y=0;
z=0;
for i=1:n
   x=fx(y,z);
   y=fy(x,z);
   z=fz(x,y);
   fprintf('\n%0.4f \t%0.4f \t%0.4f',x,y,z)
end

Trapezoidal rule

%Trapezoidal Rule
%Yash Oswal
%122B1G125
%B3
clc
clear all
fstr=input('Enter the function =','s');
f=inline(fstr);
x0=input('Enter the lpwer limit x0=');
xn=input('Enter the lpwer limit xn=');
n=input('Enter the no. of strips n=');
h=(xn-x0)/n
add1=0;
add2=0;
for i=0:n
   x=x0+i*h;
   y=f(x);
   disp([x y])
   if (i==0)|(i==n)
       add1=add1+y;
   else
       add2=add2+y;
   end
end
I=(h/2)*(add1+2*add2)
disp(I)


Simpson's 1/3rd Rule
%Yash Oswal
%122B1G125
%B3
clc
clear all
fstr=input('Enter the function =','s');
f=inline(fstr);
x0=input('Enter the lpwer limit x0=');
xn=input('Enter the lpwer limit xn=');
n=input('Enter the no. of strips n=');
h=(xn-x0)/n
add1=0;
add2=0;
add3=0
for i=0:n
   x=x0+i*h;
   y=f(x);
   disp([x y])
   if (i==0)|(i==n)
       add1=add1+y;
   elseif (i==2)
       add2=add2+y;
   else
       add3=add3+y;
   end
end
I=(h/3)*(add1+2*add2+4*add3)
disp(I)


Simpson's 3/8rd Rule
%Yash Oswal
%122B1G125
%B3
clc
clear all
fstr=input('Enter the function =','s');
f=inline(fstr);
x0=input('Enter the lpwer limit x0=');
xn=input('Enter the lpwer limit xn=');
n=input('Enter the no. of strips n=');
h=(xn-x0)/n;
add1=0;
add2=0;
add3=0;
for i=0:n
   x=x0+i*h;
   y=f(x);
   disp([x y])
   if (i==0)|(i==n)
       add1=add1+y;
   elseif (i==3)
       add2=add2+y;
   else
       add3=add3+y;
   end
end
I=(3*h/8)*(add1+2*add2+3*add3)
disp(I)

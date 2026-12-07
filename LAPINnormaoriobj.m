function [idx,Z] = LAPINnormaoriobj(X,k,c,lambda1,lambda2,gamma,gnd)
%% input
itermax = 15; %最大迭代步数
tol = 10e-4; %收敛精度

 %% 初始化
 numsample = size(X{1},2);
 m=floor(gamma*numsample);
 numview = length(X);
 for p = 1 : numview
    X_dim(p) = size(X{p},1);
end
%% initialize alpha
alpha = ones(1,numview)/numview;
%% initialize Wei
Wei = cell(numview,1);
for p = 1:numview
 Wei{p} = diag(1/X_dim(p)*ones(1,X_dim(p)));
   %   Wei{p} = diag(1*ones(1,X_dim(p)));
  %   Wei{p} = diag(1*ones(1,X_dim(p)));
end

%% initialize A
for p = 1 : numview
    Ap{p} = zeros(X_dim(p),m);
    %[Ap{p},d,order] = intial_A(Wei{p}*X{p},gamma,1); %  m*d
end

%% initialize Z
   Z=rand(m,numsample);
   s=sum(Z);
   for i=1:numsample
        Z(:,i)=Z(:,i)/s(i);
   end

   % 矩阵 F
   G=zeros(m+numsample,m+numsample);
   G(1:m,m+1:m+numsample) = Z; G(m+1:m+numsample,1:m) = Z';
   d1 = sum(G,2); D=diag(d1); 
   DGG=1./sqrt(sum(G));
   DGG1=diag(DGG);
   Lg =DGG1*( D-G)*DGG1;  % (d+n)*(d+n)
   [V,ev0,ev]=eig1(Lg,k,0);  % 要最小的特征值和特征向量
   F0 = V;
   if sum(ev(1:k+1)) < tol
      error('The original graph has more than %d connected component', k);
   end;   %y有问题  随机初始，可能开始是不对的
   if sum(ev0) < tol  % 有k个连通分量
       Gs = sparse(G);
       [~,y] = graphconncomp(Gs);
       y1 = y(1:d)';
       y2 = y(d+1:end)';
       return;
   end
 
%% 主循环
 F = F0;
 for iter = 1:itermax
           
       Utemp=DGG(1:size(Z,1));
       Utemp = repmat(Utemp,k,1);
       Vtemp=DGG(size(Z,1)+1:size(Z,1)+size(Z,2));
       Vtemp=repmat(Vtemp,k,1);
       
       U = F(1:size(Z,1),:)';
       V = F(size(Z,1)+1:size(Z,1)+size(Z,2),:)';
       
       U=U.*Utemp;
       V=V.*Vtemp;
       
       H = L2_distance_1(U,V);
       H = real(H);
       
    
%        Q=0;
%        for p = 1 : numview
%             Q=Q+alpha(p).^2*Ap{p}'*Ap{p};
%        end
%        
%       
%        
%        R=0;
%        for p = 1 : numview
%             R=R+alpha(p).^2*Ap{p}'*Wei{p}*X{p};
%        end
       
   
       
       
XXX=[];
AAA=[];
for  ii=1:size(X,1)
     XXX=[XXX;Wei{ii}*X{ii}];
     AAA=[AAA;Ap{ii}];
end


       
       %更新系数矩阵 Z
       % Zstar= solveZ1(X{ii},A{ii},F,lambda,c);
       for jj=1:size(Z,2) 
              %Z(:,jj)=inv(2*Q'*Q+2*lambda2*eye(m))*(-lambda1*H(:,jj)+2*Q'*R(:,jj));  
              
              Z(:,jj)=inv(2*AAA'*AAA+2*lambda2*eye(m))*(-lambda1*H(:,jj)+2*AAA'*XXX(:,jj));  
       end
       
       for  jj=1:size(Z,2) 
                   w=Z(:,jj);
                   [~, ind] = sort(w, 'descend');
                   S_star = ind(1:c);
                   
                   beta_star = zeros(size(w));
                   w1 = w(S_star);
                   rho=1;
                   for kk=1:c 
                         if w1(kk)-(sum(w1(1:kk))-1)/kk > 0
                          rho = kk;
                         end
                   end
                   tau = (1/rho)*(1- sum(w1(1:rho)));
                   beta_star(S_star) = max(w(S_star) + tau.*ones(size(w(S_star))), 0);
                   Z(:,jj)=beta_star;
       end
       
%        for ii=1:size(X,1)
%           % 更新字典矩阵 A
%           Ap{ii} = (Wei{ii} *X{ii}*Z')*inv(Z*Z'+eye(m)*0.0001);
%        end
       
       
           %% optimize Ap
    for p = 1:size(X,1)
        AB = Wei{p} * X{p} * Z';
        [UAB,~,VAB] = svd(AB,'econ');
        Ap{p} = UAB*VAB';
    end
    
    
      
        % 更新矩阵 特征向量矩阵F
        G=zeros(m+numsample,m+numsample);
        G(1:m,m+1:m+numsample) = Z; G(m+1:m+numsample,1:m) = Z';
        DGG=sum(G);
        DGG=1./sqrt(DGG+0.00001*ones(1,numsample+floor(gamma*numsample)));
        DGU=diag(DGG(1:m));
        DGV=diag(DGG(m+1:m+numsample));
        Lres=DGU*Z*DGV;
        [UU,SS,VV]=svd(Lres);
       
        ures1=UU(:,1:k);
        vres1=VV(:,1:k);
        %ures1'*Lres*vres1;
        F=[sqrt(2)*ures1/2;sqrt(2)*vres1/2];  
       
       
       %更新omega V
%        for p = 1 : numview
%             Wei{p}=(Ap{p}*Z*X{p}')*inv(X{p}*X{p}'+eye(size(X{p},1))*0.0001);
%             sss=sum(diag(Wei{p}));
%             Wei{p}=Wei{p}./sss;
%        end
       
       
       
       %% optimze Wei

        WeiG = cell(numview,1);
        Weif = cell(numview,1);
        Wei_temp = cell(numview,1);
        for p = 1 : numview
            WeiG{p} = 2*diag(diag(X{p} * X{p}'));
            Weif{p} = -2*diag(X{p} * Z' * Ap{p}');
            Wei_temp{p} = EProjSimplex_new_ZJP_V2(diag(WeiG{p}),Weif{p});
            Wei{p} = diag(Wei_temp{p});
        end
            
        
        
        
%         % 更新alpha
%         M = zeros(numview,1);
%         for p = 1 : numview
%           M(p) = norm(Wei{p} * X{p} - Ap{p} * Z,'fro')^2;
%         end
%         Mfra = M.^(-1);
%         Q = 1/sum(Mfra);
%         alpha = Q*Mfra;
%        
%        
%        
%       % 判决条件
%       fn1 = sum(ev0);  % ？验证fn1 == sum(ev(1:k))
%       fn2 = sum(ev(1:k+1));
%       
%       if fn1 < tol && fn2 > tol
%           break;
%      %% elseif abs(objv(iter+1)-objv(iter))/objv(iter) < tol
%        %  break;
%       end      
% %       if abs(objv(iter+1)-objv(iter)) < tol
% %           break;
% %       end  
%        
% 
%  idx = kmeans(Z',k,'emptyaction','singleton','replicates',20,'display','off');
%  ClusteringMeasure(idx, gnd)

 ss1=0;
for  ii=1:size(X,1)
     s1=(norm(Wei{ii}*X{ii}-Ap{ii}*Z,'fro'))^2;
     ss1=ss1+s1;
end
 d1=sum(G,2); D=diag(d1);

 %DDF=diag(1./sqrt(sum(G)));
%DGG

 LG=diag(DGG)*(D-G)*diag(DGG);
 s2=lambda1*(trace(F'*LG*F));

 s3=lambda2*(norm(Z,'fro'))^2;

 objv(iter)=ss1+s2+s3;
 end

idx = kmeans(Z',k,'emptyaction','singleton','replicates',20,'display','off');

% if clusternum ~= k
%     sprintf('Can not find the correct cluster number: %d', k)
% end
end
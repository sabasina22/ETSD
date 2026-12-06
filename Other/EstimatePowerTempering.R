# Proposition 2: 
#                         D
# we have       aX_a ----------->  PTS_alpha(q,eta) 
#                      a --> 0+
#
# a>0 
# X_a ~ DTS_alpha(  q_{1/a},    a^{-alpha} eta) 
# q_{1/a} = q(ax)
#
###############################################################################
###############################################################################
###############################################################################
# Simulation from PTS_alpha(q, eta) 
# here we simulate from power tempering distribution in which 
#  q, tempering function is 
#                   1
#     q(x) = ------------ int_0^infty e^{-xs} s^{pho -1} (1+s)^{-beta-rho} ds  
#              B(rho, beta)
#
#Parameters: 
#     alpha: 
#     beta: 
#     rho: 
#     beta > alpha   and    rho > 0 
#
###############################################################################
###############################################################################


library("SymTS")

x1 = (-500:500 )/100
plot(x1, dPowTS(x1, alpha = 0.5, c = 1, ell = 1, mu = 0), col="red", type = "l") 



# parameters: 
#       alpha = 0.5
#       c = 1
#       ell = 1 
#       mu = 0
#
# Rosinski measure: 
#       R(dx) = c*(alpha+ell+1)*(alpha+ell)*(1+|x|)^(-2-alpha-ell)(dx)
################################################################################
# 
# 
#
#
################################################################################
################################################################################
#simulation from Poisson-Tweedie (DTS) 
# c_q: ess sup of q(x) 
# alpha: location parameter  
# a: is form q(x) = exp(-xa) 
# eta: a constant in levy measure ( M = eta q(x) x^{-1-alpha} dx)




################################################################################
################################################################################
################################################################################
################################################################################
################################################################################
################################################################################

# 
# library("expint")
# library("actuar")
# 
# BetaPrimeTempering_Sim = function(alpha0, beta0, rho0, eta0, c_q){ 
#   
#   ###############################################################################
# 
#   #the function q(x) for Pareto distribution
#   q.x = function(x, beta0, rho0){
#     x = .0001 * x 
#     temp0 = rep(NA, length(x))
#     
#     for(i in 1:length(x)){
#       f = function(s){
#         return(exp(-x[i]*s) * s^(rho0-1) * (1+s)^(-beta0 - rho0))
#       }
#       temp0[i] = integrate(f,0,Inf)[1]$value
#     }
#     q = temp0 /(beta(rho0, beta0)) 
#     return(q)
#   }
#   
#   ###############################################################################
#   l.plus = function(alpha0, beta0, rho0) {
#     #l_plus = ((gamma(1-alpha0)/(alpha0 * beta(rho0 , beta0))) * (beta(rho0, beta0 - alpha0) - beta(alpha0 + rho0, beta0 - alpha0))) 
#     f = function(s){
#       return( (1 - exp(-1*s)) * q.x(s,beta0, rho0) * s^(-1-alpha0))
#     }
#     l_plus =  integrate(f,0,Inf)[1]$value
#     return(l_plus)
#   }
#   ###############################################################################
#   ###############################################################################
#   n=10000
#   
#   N = rpois(n, eta0 * l.plus(alpha0, beta0, rho0))
#   #print(summary(is.na(N)))
#   
#   numbers = sum(N)
#   print(numbers)
#   numbers = numbers * (1.01/ ((l.plus(alpha0, beta0, rho0) * alpha0 * (1-alpha0)) / (c_q))) 
#   print(numbers)
#   ###############################################################################
#   
#   #Simulation from f 
#   
#   phi.1 = function(x, c_q, beta0, rho0){
#     #x = 0.01 * x
#     m = x
#     m[m>1] = 1
#     return( ( q.x(x, beta0, rho0) * (1-exp(-x)) )/(c_q * m)  )
#   }
#     ###########################################################################
#     #Simulation from LL(alpha)
#     
#   Lam = function(alpha0, u_1, u_2){
#     return(u_1^( 1/(1-alpha0)) * u_2^(-1/alpha0))    
#   }
#     
#   u.1 = runif(numbers,0,1)
#   u.2 = runif(numbers,0,1)
#   #plot(u.1[nas], col = "red")
#   #plot(u.1)
#   lam = Lam(alpha0, u.1, u.2)
#   ###########################################################################
#     
#   phi = phi.1(lam, c_q, beta0, rho0)
#   len_phi = length(phi)
#   
#   ###########################################################################
#   #simulation from U(0,1)
#   
#   u = runif(length(phi),0,1)
#   
#   ###########################################################################
#   #step2 
#   
#   lam = lam[u <= phi]  
#   #print(summary(is.na(lam)))
#   
#   
#   
#   #############################################################################
#   #############################################################################
#   #Algorithm L
#   print(length(lam))
#   lam[lam<1e-10] = 1 
#   #lam = lam[lam>1e-10]
#   print(length(lam))
#   Y.1 = rztpois(length(lam), lam)
#   #############################################################################
#   #Algorithm DTS2
#   
# 
#   
#   DTS = rep(NA, n)
#   j = 1
#   for(p in 1:n){ 
#     
#     if (N[p]==0){
#       DTS[p] = 0
#     }
#     else{
#       DTS[p] <- sum( Y.1[j : (j+N[p]-1)] )
#       j = j + N[p]
#     }
#   }
#   return(DTS)
# }
################################################################################
################################################################################
################################################################################
################################################################################
################################################################################
################################################################################
################################################################################


# setwd("~/Library/Mobile Documents/com~apple~CloudDocs/Study/Research/Programming/DTS Distributions/Beta Prime Tempering")
# source('BetaPrimeTemperingSim.r')
# #BetaPrimeTempering_Sim(alpha0, beta0, rho0, eta0, c_q))

#       alpha = 0.5
#       c = 1
#       ell = 1 
#       mu = 0



aa = .0001
elll = 1
alphaa = 0.75
betaa =  alphaa + 1   
rhoo =  elll + 1 
etaa = 1 * ( alphaa + elll + 1 ) * (alphaa + elll )  * aa^(-1 * alphaa) * beta(rhoo, betaa)
c_qq = 1

setwd("/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Study/DTS/Research/Programming/DTS Distributions/Beta Prime Tempering")
source('BetaPrimeTemperingSim.r')
     #BetaPrimeTempering_Sim(alpha0, beta0, rho0, eta0, c_q, s0, n0)
DTS = BetaPrimeTempering_Sim(alphaa, betaa, rhoo, etaa, c_qq, aa, 10000)$DTS 

aDTS = DTS * aa
PTS_estimation = aDTS[1:5000] - aDTS[5001:10000]

print(summary(is.na(DTS)))
which(is.na(DTS))

nas = which(is.na(PTS_estimation))
################################################################################
# compare the densities 






plot(density(PTS_estimation), xlim = c(-5,5), ylim=c(0,.5))
lines(x1, dPowTS(x1, alpha = 0.75, c = 1, ell = 1, mu = 0), col="red", type = "l") 





source("BetaPrimeTemperingTh.R")
b = betaPrimeTempering(alphaa, betaa, rhoo, etaa, 10)

a = rep(NA, 10)
for(i in 1:10){
  a[i] = length(which(DTS == i-1)) / length(DTS)
}

a[1:10]
plot(a)
points(b, col="red")

################################################################################
#qq-plot 



################################################################################
#Kolmogrov-Smirinov Test ---- ks.test 





################################################################################
#Cramer-Von Test ---- cvm.test




################################################################################
################################################################################
################################################################################
################################################################################
#Estimating power tempering which is a positive tempering dist with 
#Beta prime Tempering 

plot(sort(DTS))

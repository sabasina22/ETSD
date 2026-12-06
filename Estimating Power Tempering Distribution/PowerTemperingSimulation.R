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



t1 = proc.time() 
source('BetaPrimeTemperingSim.r')
# #BetaPrimeTempering_Sim(alpha0, beta0, rho0, eta0, c_q))

#       alpha = 0.5
#       c = 1
#       ell = 1 
#       mu = 0


alphaa <- c(0.25, 0.5, 0.75)
aa <- c(0.5, 0.1, 0.01, 0.0001)

# PTS_sim <- list() 
# All_sim <- list() 




all_data <- list() 
all_out <- list() 


p <- 1
for(i in alphaa){ 
  for(j in aa){
    
    elll <- 1
    betaa <-  i + 1   
    rhoo <-  elll + 1 
    etaa <- 1 * ( i + elll + 1 ) * (i + elll )  * j^(-1 * i) * beta(rhoo, betaa)
    c_qq <- 1
        
    for(k in 1:100){
      
              #BetaPrimeTempering_Sim(alpha0, beta0, rho0, eta0, c_q, s0, n0)
        out <- BetaPrimeTempering_Sim(i, betaa, rhoo, etaa, c_qq, j, 10000)
        
        out$alpha <- i
        out$a <- j
        
        # DTS <- out$DTS
        # 
        # DTS <- DTS * j
        # PTS_sim[[k]] <- DTS[1:5000] - DTS[5001:10000]
        
        all_out[[k]] <- out
    }
    
    
    #All_sim[[p]] <- PTS_sim
    all_data[[p]] <- all_out
    p = p + 1
  }
}

t2 = proc.time()

###############################################################################
# save the data 
setwd("/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/Programming/DTS Distributions/Beta Prime Tempering")
save.image("simulatedDataPower_rhoFIRST.RData")







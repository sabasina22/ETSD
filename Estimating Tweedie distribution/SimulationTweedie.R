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
# here we silulate from tweedie distribution in which 
#  q, tempering function is 
#             q(x) = exp(-b x)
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


t1 <- proc.time() 

#setwd("/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/Programming/DTS Distributions/Poisson Tweedie")

source('PoissonTweedieSim.R')

alphaa <- c(0.25, 0.5, 0.75)
aa <- c(0.5, 0.1, 0.01, 0.0001)

alldata <- list()

PTS_sim <- list() 
All_sim <- list() 


p <- 1
for(i in alphaa){ 
  for(j in aa){

    c_q <- 1
    alpha0 <- i
    a <- 2
    eta0 <- j^(-i) * 1 * (0.5)^(i)
        
    for(k in 1:100){     
      
            #Poisson_Tweedie_Sim(c_q, alpha0, a, s0, eta0, n0)
      out <- Poisson_Tweedie_Sim(c_q, alpha0, a,  j, eta0, 10000)
      
      alldata[[p]] <- out
      
      DTS <- out$DTS
      DTS <- DTS * j
      
      PTS_sim[[k]] <- DTS[1:5000] - DTS[5001:10000]
    }
    
    All_sim[[p]] <- PTS_sim
    p = p + 1
  }
}

t2 = proc.time()

################################################################################
# save the data 
#setwd("/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/Programming/DTS Distributions/Poisson Tweedie")
save.image("simulatedDataTweedienew.RData")





























################################################################################
# compare the densities 

library("ggplot2")
library("SymTS")


load("simulatedDataTweedie_100_4.RData")
x = (-500:500 )/100
################################################################################
pdf_tweedie <- list()

# a = 0.25
pdf_tweedie[[1]] <- ggplot() + 
  geom_line( aes(x, y = dCTS(x, 0.25, c = 1, ell = .5, mu = 0), color = "Tweedie, alpha = 0.25",  linetype = "Tweedie, alpha = 0.25")) +
  geom_density( aes(x = All_sim[[1]][[1]], color = "Poisson-Tweedie, a = 0.5",  linetype = "Poisson-Tweedie, a = 0.5"), adjust= 2.2, show.legend = F) +
  geom_density( aes(x = All_sim[[2]][[1]], color = "Poisson-Tweedie, a = 0.1", linetype = "Poisson-Tweedie, a = 0.1"), adjust = 1.5, show.legend = F) +
  geom_density( aes(x = All_sim[[3]][[21]], color = "Poisson-Tweedie, a = 0.01", linetype = "Poisson-Tweedie, a = 0.01"),  adjust = 1, show.legend = F) +
  geom_density( aes(x = All_sim[[4]][[92]], color = "Poisson-Tweedie, a = 0.0001", linetype = "Poisson-Tweedie, a = 0.0001"), adjust = .85, show.legend = F) +
  scale_colour_manual(name = "", 
                      values = c("Tweedie, alpha = 0.25" = "black",
                                 "Poisson-Tweedie, a = 0.5" = "orange4",
                                 "Poisson-Tweedie, a = 0.1" = "green3", 
                                 "Poisson-Tweedie, a = 0.01" = "steelblue3", 
                                 "Poisson-Tweedie, a = 0.0001"= "red2"),
                      breaks = c("Tweedie, alpha = 0.25",
                                 "Poisson-Tweedie, a = 0.0001",
                                 "Poisson-Tweedie, a = 0.01",
                                 "Poisson-Tweedie, a = 0.1", 
                                 "Poisson-Tweedie, a = 0.5")) + 
  scale_linetype_manual(name = "", 
                        values = c("Tweedie, alpha = 0.25" = "solid",
                                   "Poisson-Tweedie, a = 0.5" =  "dotted",
                                   "Poisson-Tweedie, a = 0.1" ="dotdash", 
                                   "Poisson-Tweedie, a = 0.01"  ="twodash", 
                                   "Poisson-Tweedie, a = 0.0001"="longdash"),
                        breaks = c("Tweedie, alpha = 0.25",
                                   "Poisson-Tweedie, a = 0.0001",
                                   "Poisson-Tweedie, a = 0.01",
                                   "Poisson-Tweedie, a = 0.1", 
                                   "Poisson-Tweedie, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(25, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlab("") + 
  ylab("") 
  
pdf_tweedie[[1]]
#ggsave("pdf_tweedie_alpha25.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
ggsave("pdf_tweedie_alpha25.png", path = "/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
################################################################################
# a = 0.5 
pdf_tweedie[[2]] <- ggplot() + 
  geom_line( aes(x, y = dCTS(x, 0.5, c = 1, ell = .5, mu = 0), color = "Tweedie, alpha = 0.5",  linetype = "Tweedie, alpha = 0.5")) +
  geom_density( aes(x = All_sim[[5]][[1]], color = "Poisson-Tweedie, a = 0.5",  linetype = "Poisson-Tweedie, a = 0.5"), adjust= 2.5, show.legend = F) +
  geom_density( aes(x = All_sim[[6]][[1]], color = "Poisson-Tweedie, a = 0.1", linetype = "Poisson-Tweedie, a = 0.1"), adjust = 2, show.legend = F) +
  geom_density( aes(x = All_sim[[7]][[71]], color = "Poisson-Tweedie, a = 0.01", linetype = "Poisson-Tweedie, a = 0.01"),  adjust = 1.2, show.legend = F) +
  geom_density( aes(x = All_sim[[8]][[22]], color = "Poisson-Tweedie, a = 0.0001", linetype = "Poisson-Tweedie, a = 0.0001"), adjust = .85, show.legend = F) +
  scale_colour_manual(name = "", 
                      values = c("Tweedie, alpha = 0.5" = "black",
                                 "Poisson-Tweedie, a = 0.5" = "orange4",
                                 "Poisson-Tweedie, a = 0.1" = "green3", 
                                 "Poisson-Tweedie, a = 0.01" = "steelblue3", 
                                 "Poisson-Tweedie, a = 0.0001"= "red2"),
                      breaks = c("Tweedie, alpha = 0.5",
                                 "Poisson-Tweedie, a = 0.0001",
                                 "Poisson-Tweedie, a = 0.01",
                                 "Poisson-Tweedie, a = 0.1", 
                                 "Poisson-Tweedie, a = 0.5")) + 
  scale_linetype_manual(name = "", 
                        values = c("Tweedie, alpha = 0.5" = "solid",
                                   "Poisson-Tweedie, a = 0.5" =  "dotted",
                                   "Poisson-Tweedie, a = 0.1" ="dotdash", 
                                   "Poisson-Tweedie, a = 0.01"  ="twodash", 
                                   "Poisson-Tweedie, a = 0.0001"="longdash"),
                        breaks = c("Tweedie, alpha = 0.5",
                                   "Poisson-Tweedie, a = 0.0001",
                                   "Poisson-Tweedie, a = 0.01",
                                   "Poisson-Tweedie, a = 0.1", 
                                   "Poisson-Tweedie, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(25, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlab("") + 
  ylab("") 

pdf_tweedie[[2]] 
#ggsave("pdf_tweedie_alpha5.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
ggsave("pdf_tweedie_alpha5.png", path = "/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")

################################################################################
# a = 0.75

pdf_tweedie[[3]] <-ggplot() + 
  geom_line( aes(x, y = dCTS(x, 0.75, c = 1, ell = .5, mu = 0), color = "Tweedie, alpha = 0.75",  linetype = "Tweedie, alpha = 0.75")) +
  geom_density( aes(x = All_sim[[9]][[1]], color = "Poisson-Tweedie, a = 0.5",  linetype = "Poisson-Tweedie, a = 0.5"), adjust= 2, show.legend = F) +
  geom_density( aes(x = All_sim[[10]][[1]], color = "Poisson-Tweedie, a = 0.1", linetype = "Poisson-Tweedie, a = 0.1"), adjust = 2, show.legend = F) +
  geom_density( aes(x = All_sim[[11]][[71]], color = "Poisson-Tweedie, a = 0.01", linetype = "Poisson-Tweedie, a = 0.01"),  adjust = 1, show.legend = F) +
  geom_density( aes(x = All_sim[[12]][[79]], color = "Poisson-Tweedie, a = 0.0001", linetype = "Poisson-Tweedie, a = 0.0001"), adjust = 1, show.legend = F) +
  scale_colour_manual(name = "", 
                      values = c("Tweedie, alpha = 0.75" = "black",
                                 "Poisson-Tweedie, a = 0.5" = "orange4",
                                 "Poisson-Tweedie, a = 0.1" = "green3", 
                                 "Poisson-Tweedie, a = 0.01" = "steelblue3", 
                                 "Poisson-Tweedie, a = 0.0001"= "red2"),
                      breaks = c("Tweedie, alpha = 0.75",
                                 "Poisson-Tweedie, a = 0.0001",
                                 "Poisson-Tweedie, a = 0.01",
                                 "Poisson-Tweedie, a = 0.1", 
                                 "Poisson-Tweedie, a = 0.5")) + 
  scale_linetype_manual(name = "", 
                        values = c("Tweedie, alpha = 0.75" = "solid",
                                   "Poisson-Tweedie, a = 0.5" =  "dotted",
                                   "Poisson-Tweedie, a = 0.1" ="dotdash", 
                                   "Poisson-Tweedie, a = 0.01"  ="twodash", 
                                   "Poisson-Tweedie, a = 0.0001"="longdash"),
                        breaks = c("Tweedie, alpha = 0.75",
                                   "Poisson-Tweedie, a = 0.0001",
                                   "Poisson-Tweedie, a = 0.01",
                                   "Poisson-Tweedie, a = 0.1", 
                                   "Poisson-Tweedie, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(25, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlab("") + 
  ylab("") 

pdf_tweedie[[3]]
#ggsave("pdf_tweedie_alpha75.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
ggsave("pdf_tweedie_alpha75.png", path = "/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
################################################################################
################################################################################
################################################################################
#qq-plot 
qq_tweedie <- list()

tweedie25= rCTS(5000, alpha = 0.25, c=1, ell=0.5, mu = 0)

qq_tweedie[[1]] <- ggplot() +
  stat_qq(aes(sample =All_sim[[1]][[1]], color = "Poisson-Tweedie, a = 0.5", shape = "Poisson-Tweedie, a = 0.5"), 
          distribution = function(p) qCTS(p, alpha= 0.25, c = 1, ell = .5, mu = 0), 
          alpha = 0.4) +
  stat_qq(aes(sample =All_sim[[2]][[1]], color = "Poisson-Tweedie, a = 0.1", shape = "Poisson-Tweedie, a = 0.1"), 
          distribution = function(p) qCTS(p, alpha= 0.25, c = 1, ell = .5, mu = 0),
          alpha = 0.5) +
  stat_qq(aes(sample =All_sim[[3]][[1]], color = "Poisson-Tweedie, a = 0.01", shape = "Poisson-Tweedie, a = 0.01"), 
          distribution = function(p) qCTS(p, alpha= 0.25, c = 1, ell = .5, mu = 0), 
          alpha = 0.6) +
  stat_qq(aes(sample =All_sim[[4]][[92]], color = "Poisson-Tweedie, a = 0.0001", shape = "Poisson-Tweedie, a = 0.0001"), 
          distribution = function(p) qCTS(p, alpha= 0.25, c = 1, ell = .5, mu = 0), 
          alpha = 0.7) +
  stat_qq(aes(sample =tweedie25, color = "Tweedie, alpha = 0.25", shape = "Tweedie, alpha = 0.25"), 
          distribution = function(p) qCTS(p, alpha= 0.25, c = 1, ell = .5, mu = 0), 
          alpha = 0.5) +
  geom_segment(aes(x = -5, y = -5, xend = 5, yend = 5), color = "black")+
  scale_colour_manual(name = "", 
                    values = c("Tweedie, alpha = 0.25" = "black",
                               "Poisson-Tweedie, a = 0.5" = "orange4",
                               "Poisson-Tweedie, a = 0.1" = "green3", 
                               "Poisson-Tweedie, a = 0.01" = "steelblue3", 
                               "Poisson-Tweedie, a = 0.0001"= "red2"),
                    breaks = c("Tweedie, alpha = 0.25",
                               "Poisson-Tweedie, a = 0.0001",
                               "Poisson-Tweedie, a = 0.01",
                               "Poisson-Tweedie, a = 0.1", 
                               "Poisson-Tweedie, a = 0.5")) + 
  scale_shape_manual(name = "",
                        values = c("Tweedie, alpha = 0.25" = "circle open",
                                   "Poisson-Tweedie, a = 0.5" = "plus",
                                   "Poisson-Tweedie, a = 0.1" = "cross",
                                   "Poisson-Tweedie, a = 0.01"  = "asterisk",
                                   "Poisson-Tweedie, a = 0.0001"="square open"),
                        breaks = c("Tweedie, alpha = 0.25",
                                   "Poisson-Tweedie, a = 0.0001",
                                   "Poisson-Tweedie, a = 0.01",
                                   "Poisson-Tweedie, a = 0.1",
                                   "Poisson-Tweedie, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(5, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlab("") + 
  ylab("") 

qq_tweedie[[1]]
#ggsave("qq_tweedie_alpha25.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
ggsave("qq_tweedie_alpha25.png", path = "/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")

#################################################################################



tweedie5= rCTS(5000, alpha = 0.5, c=1, ell=0.5, mu = 0)

qq_tweedie[[2]] <- ggplot() +
  stat_qq(aes(sample =All_sim[[5]][[1]], color = "Poisson-Tweedie, a = 0.5", shape = "Poisson-Tweedie, a = 0.5"), 
          distribution = function(p) qCTS(p, alpha= 0.5, c = 1, ell = .5, mu = 0), 
          alpha = 0.4) +
  stat_qq(aes(sample =All_sim[[6]][[1]], color = "Poisson-Tweedie, a = 0.1", shape = "Poisson-Tweedie, a = 0.1"), 
          distribution = function(p) qCTS(p, alpha= 0.5, c = 1, ell = .5, mu = 0),
          alpha = 0.5) +
  stat_qq(aes(sample =All_sim[[7]][[1]], color = "Poisson-Tweedie, a = 0.01", shape = "Poisson-Tweedie, a = 0.01"), 
          distribution = function(p) qCTS(p, alpha= 0.5, c = 1, ell = .5, mu = 0), 
          alpha = 0.6) +
  stat_qq(aes(sample =All_sim[[8]][[22]], color = "Poisson-Tweedie, a = 0.0001", shape = "Poisson-Tweedie, a = 0.0001"), 
          distribution = function(p) qCTS(p, alpha= 0.5, c = 1, ell = .5, mu = 0), 
          alpha = 0.7) +
  stat_qq(aes(sample =tweedie5, color = "Tweedie, alpha = 0.5", shape = "Tweedie, alpha = 0.5"), 
          distribution = function(p) qCTS(p, alpha= 0.5, c = 1, ell = .5, mu = 0), 
          alpha = 0.5) +
  geom_segment(aes(x = -5, y = -5, xend = 5, yend = 5), color = "black") +
  scale_colour_manual(name = "", 
                      values = c("Tweedie, alpha = 0.5" = "black",
                                 "Poisson-Tweedie, a = 0.5" = "orange4",
                                 "Poisson-Tweedie, a = 0.1" = "green3", 
                                 "Poisson-Tweedie, a = 0.01" = "steelblue3", 
                                 "Poisson-Tweedie, a = 0.0001"= "red2"),
                      breaks = c("Tweedie, alpha = 0.5",
                                 "Poisson-Tweedie, a = 0.0001",
                                 "Poisson-Tweedie, a = 0.01",
                                 "Poisson-Tweedie, a = 0.1", 
                                 "Poisson-Tweedie, a = 0.5")) + 
  scale_shape_manual(name = "",
                     values = c("Tweedie, alpha = 0.5" = "circle open",
                                "Poisson-Tweedie, a = 0.5" = "plus",
                                "Poisson-Tweedie, a = 0.1" = "cross",
                                "Poisson-Tweedie, a = 0.01"  = "asterisk",
                                "Poisson-Tweedie, a = 0.0001"="square open"),
                     breaks = c("Tweedie, alpha = 0.5",
                                "Poisson-Tweedie, a = 0.0001",
                                "Poisson-Tweedie, a = 0.01",
                                "Poisson-Tweedie, a = 0.1",
                                "Poisson-Tweedie, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(5, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlab("") + 
  ylab("")

qq_tweedie[[2]]
#ggsave("qq_tweedie_alpha5.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
ggsave("qq_tweedie_alpha5.png", path = "/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")


################################################################################
tweedie75= rCTS(5000, alpha = 0.75, c=1, ell=0.5, mu = 0)

qq_tweedie[[3]] <- ggplot() +
  stat_qq(aes(sample =All_sim[[9]][[1]], color = "Poisson-Tweedie, a = 0.5", shape = "Poisson-Tweedie, a = 0.5"), 
          distribution = function(p) qCTS(p, alpha= 0.75, c = 1, ell = .5, mu = 0), 
          alpha = 0.4) +
  stat_qq(aes(sample =All_sim[[10]][[1]], color = "Poisson-Tweedie, a = 0.1", shape = "Poisson-Tweedie, a = 0.1"), 
          distribution = function(p) qCTS(p, alpha= 0.75, c = 1, ell = .5, mu = 0),
          alpha = 0.5) +
  stat_qq(aes(sample =All_sim[[11]][[1]], color = "Poisson-Tweedie, a = 0.01", shape = "Poisson-Tweedie, a = 0.01"), 
          distribution = function(p) qCTS(p, alpha= 0.75, c = 1, ell = .5, mu = 0), 
          alpha = 0.6) +
  stat_qq(aes(sample =All_sim[[12]][[79]], color = "Poisson-Tweedie, a = 0.0001", shape = "Poisson-Tweedie, a = 0.0001"), 
          distribution = function(p) qCTS(p, alpha= 0.75, c = 1, ell = .5, mu = 0), 
          alpha = 0.7) +
  stat_qq(aes(sample =tweedie75, color = "Tweedie, alpha = 0.75", shape = "Tweedie, alpha = 0.75"), 
          distribution = function(p) qCTS(p, alpha= 0.75, c = 1, ell = .5, mu = 0), 
          alpha = 0.5) +
  geom_segment(aes(x = -5, y = -5, xend = 5, yend = 5), color = "black")+
  scale_colour_manual(name = "", 
                      values = c("Tweedie, alpha = 0.75" = "black",
                                 "Poisson-Tweedie, a = 0.5" = "orange4",
                                 "Poisson-Tweedie, a = 0.1" = "green3", 
                                 "Poisson-Tweedie, a = 0.01" = "steelblue3", 
                                 "Poisson-Tweedie, a = 0.0001"= "red2"),
                      breaks = c("Tweedie, alpha = 0.75",
                                 "Poisson-Tweedie, a = 0.0001",
                                 "Poisson-Tweedie, a = 0.01",
                                 "Poisson-Tweedie, a = 0.1", 
                                 "Poisson-Tweedie, a = 0.5")) + 
  scale_shape_manual(name = "",
                     values = c("Tweedie, alpha = 0.75" = "circle open",
                                "Poisson-Tweedie, a = 0.5" = "plus",
                                "Poisson-Tweedie, a = 0.1" = "cross",
                                "Poisson-Tweedie, a = 0.01"  = "asterisk",
                                "Poisson-Tweedie, a = 0.0001"="square open"),
                     breaks = c("Tweedie, alpha = 0.75",
                                "Poisson-Tweedie, a = 0.0001",
                                "Poisson-Tweedie, a = 0.01",
                                "Poisson-Tweedie, a = 0.1",
                                "Poisson-Tweedie, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(5, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlab("") + 
  ylab("")

qq_tweedie[[3]] 
#ggsave("qq_tweedie_alpha75.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
ggsave("qq_tweedie_alpha75.png", path = "/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")

################################################################################
################################################################################
################################################################################
#Kolmogrov-Smirinov Test ---- ks.test 


p.values_KS = list(rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100),rep(NA, 100), rep(NA, 100), rep(NA, 100))

for(i in 1:100){ 
  
  p.values_KS[[1]][i] <- ks.test(All_sim[[1]][[i]], y = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[2]][i] <- ks.test(All_sim[[2]][[i]], y = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[3]][i] <- ks.test(All_sim[[3]][[i]], y = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[4]][i] <- ks.test(All_sim[[4]][[i]], y = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[5]][i] <- ks.test(All_sim[[5]][[i]], y = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[6]][i] <- ks.test(All_sim[[6]][[i]], y = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[7]][i] <- ks.test(All_sim[[7]][[i]], y = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[8]][i] <- ks.test(All_sim[[8]][[i]], y = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[9]][i] <- ks.test(All_sim[[9]][[i]], y = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[10]][i] <- ks.test(All_sim[[10]][[i]], y = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[11]][i] <- ks.test(All_sim[[11]][[i]], y = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0 )$p.value
  p.values_KS[[12]][i] <- ks.test(All_sim[[12]][[i]], y = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0 )$p.value
  
  }



################################################################################
#Cramer-Von Test ---- cvm.test

library(goftest)

p.values_CV = list(rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100),rep(NA, 100), rep(NA, 100), rep(NA, 100))

for(i in 1:100){ 
  p.values_CV[[1]][i] <- cvm.test(All_sim[[1]][[i]], null = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[2]][i] <- cvm.test(All_sim[[2]][[i]], null = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[3]][i] <- cvm.test(All_sim[[3]][[i]], null = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[4]][i] <- cvm.test(All_sim[[4]][[i]], null = "pCTS", alpha = 0.25, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[5]][i] <- cvm.test(All_sim[[5]][[i]], null = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[6]][i] <- cvm.test(All_sim[[6]][[i]], null = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[7]][i] <- cvm.test(All_sim[[7]][[i]], null = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[8]][i] <- cvm.test(All_sim[[8]][[i]], null = "pCTS", alpha = 0.5, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[9]][i] <- cvm.test(All_sim[[9]][[i]], null = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[10]][i] <- cvm.test(All_sim[[10]][[i]], null = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[11]][i] <- cvm.test(All_sim[[11]][[i]], null = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0)$p.value
  p.values_CV[[12]][i] <- cvm.test(All_sim[[12]][[i]], null = "pCTS", alpha = 0.75, c = 1, ell = .5, mu = 0)$p.value
  }



#################################################################################

meanValues_KS = rep(NA, 12)
meanValues_CV = rep(NA, 12)

alpha_KS = c(rep(.25, 4), rep(.5, 4), rep(.75, 4))
a_KS = rep(c(0.5, 0.1, 0.01, 0.00001), 3)

for(i in 1:12){
  meanValues_KS[i] =  mean(p.values_KS[[i]])
  meanValues_CV[i] =  mean(p.values_CV[[i]])
}

result = data.frame(alpha_KS, a_KS, meanValues_KS, meanValues_CV)

save.image("testDataTweedie_a4.RData")

#################################################################################

which(p.values_KS[[4]] == max(p.values_KS[[4]]))
which(p.values_KS[[8]] == max(p.values_KS[[8]]))
which(p.values_KS[[12]] == max(p.values_KS[[12]]))


which(p.values_KS[[3]] == min(p.values_KS[[3]]))
which(p.values_KS[[7]] == min(p.values_KS[[7]]))
which(p.values_KS[[11]] == min(p.values_KS[[11]]))
#################################################################################
#################################################################################
# Comparing CDFs 
# 
# plot(x1, pCTS(x1, alpha = 0.75, c = 1, ell = 1, mu = 0))
# 
# sorted_DTS = sort(DTS_sim[,9])
# n = length(sorted_DTS)
# 
# cdf_DTS = rep(NA, 5000)
# 
# for(i in 1:5000){ 
#   cdf_DTS[i] = i/5000
# }
# 
# 
# x2 = (-700:700)/100
# 
# plot(sorted_DTS, cdf_DTS, type = "l")
# lines(x2, pPowTS(x2, alpha = 0.75, c = 1, ell = 1, mu = 0) , col = "red")
# lines(x2, pnorm(x2), col="green")

################################################################################
################################################################################
################################################################################

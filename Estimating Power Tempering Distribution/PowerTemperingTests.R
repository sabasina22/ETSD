################################################################################
# compare the densities 

library("ggplot2")
library("SymTS")


################################################################################
load("simulatedall.Rdata")
load("testdata01.Rdata")



x = (-1000:1000 )/100
################################################################################
# alpha = 0.25
pdf_power = list()

pdf_power[[1]] <- ggplot() + 
  geom_line( aes(x, y = dPowTS(x, alpha = 0.25, c = 1, ell = 1, mu = 0), color = "Power-Tempering, alpha = 0.25",  linetype = "Power-Tempering, alpha = 0.25")) +
  geom_density( aes(x = All_sim[[1]][[1]], color = "Beta-Prime-Tempering, a = 0.5",   linetype = "Beta-Prime-Tempering, a = 0.5"), adjust= 1, show.legend = F) +
  geom_density( aes(x = All_sim[[2]][[1]], color = "Beta-Prime-Tempering, a = 0.1",   linetype = "Beta-Prime-Tempering, a = 0.1"), adjust = 1, show.legend = F) +
  geom_density( aes(x = All_sim[[3]][[1]], color = "Beta-Prime-Tempering, a = 0.01",  linetype = "Beta-Prime-Tempering, a = 0.01"), adjust = 1.1, show.legend = F) +
  geom_density( aes(x = All_sim[[4]][[3]], color = "Beta-Prime-Tempering, a = 0.0001", linetype = "Beta-Prime-Tempering, a = 0.0001"), adjust = 0.9, show.legend = F) +
  scale_colour_manual(name = "", 
                      values = c("Power-Tempering, alpha = 0.25" = "black",
                                 "Beta-Prime-Tempering, a = 0.5" = "orange4",
                                 "Beta-Prime-Tempering, a = 0.1" = "green3", 
                                 "Beta-Prime-Tempering, a = 0.01" = "steelblue3", 
                                 "Beta-Prime-Tempering, a = 0.0001"= "red2"),
                      breaks = c("Power-Tempering, alpha = 0.25",
                                 "Beta-Prime-Tempering, a = 0.0001",
                                 "Beta-Prime-Tempering, a = 0.01",
                                 "Beta-Prime-Tempering, a = 0.1", 
                                 "Beta-Prime-Tempering, a = 0.5")) + 
  scale_linetype_manual(name = "", 
                        values = c("Power-Tempering, alpha = 0.25" = "solid",
                                   "Beta-Prime-Tempering, a = 0.5" =  "dotted",
                                   "Beta-Prime-Tempering, a = 0.1" ="dotdash", 
                                   "Beta-Prime-Tempering, a = 0.01"  ="twodash", 
                                   "Beta-Prime-Tempering, a = 0.0001"="longdash"),
                        breaks = c("Power-Tempering, alpha = 0.25",
                                   "Beta-Prime-Tempering, a = 0.0001",
                                   "Beta-Prime-Tempering, a = 0.01",
                                   "Beta-Prime-Tempering, a = 0.1", 
                                   "Beta-Prime-Tempering, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(25, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlim(-10,10) +
  xlab("") + 
  ylab("") 

pdf_power[[1]]

ggsave("pdf_power_alpha25.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")

################################################################################
# alpha = 0.5 
pdf_power[[2]] <- ggplot() + 
  geom_line( aes(x, y = dPowTS(x, alpha = 0.5, c = 1, ell = 1, mu = 0), color = "Power-Tempering, alpha = 0.5",  linetype = "Power-Tempering, alpha = 0.5")) +
  geom_density( aes(x = All_sim[[5]][[1]], color = "Beta-Prime-Tempering, a = 0.5",   linetype = "Beta-Prime-Tempering, a = 0.5"), adjust= 1.5, show.legend = F) +
  geom_density( aes(x = All_sim[[6]][[1]], color = "Beta-Prime-Tempering, a = 0.1",   linetype = "Beta-Prime-Tempering, a = 0.1"), adjust = 1, show.legend = F) +
  geom_density( aes(x = All_sim[[7]][[1]], color = "Beta-Prime-Tempering, a = 0.01",  linetype = "Beta-Prime-Tempering, a = 0.01"), adjust = 1, show.legend = F) +
  geom_density( aes(x = All_sim[[8]][[2]], color = "Beta-Prime-Tempering, a = 0.0001", linetype = "Beta-Prime-Tempering, a = 0.0001"), adjust = 1.1, show.legend = F) +
  scale_colour_manual(name = "", 
                      values = c("Power-Tempering, alpha = 0.5" = "black",
                                 "Beta-Prime-Tempering, a = 0.5" = "orange4",
                                 "Beta-Prime-Tempering, a = 0.1" = "green3", 
                                 "Beta-Prime-Tempering, a = 0.01" = "steelblue3", 
                                 "Beta-Prime-Tempering, a = 0.0001"= "red2"),
                      breaks = c("Power-Tempering, alpha = 0.5",
                                 "Beta-Prime-Tempering, a = 0.0001",
                                 "Beta-Prime-Tempering, a = 0.01",
                                 "Beta-Prime-Tempering, a = 0.1", 
                                 "Beta-Prime-Tempering, a = 0.5")) + 
  scale_linetype_manual(name = "", 
                        values = c("Power-Tempering, alpha = 0.5" = "solid",
                                   "Beta-Prime-Tempering, a = 0.5" =  "dotted",
                                   "Beta-Prime-Tempering, a = 0.1" ="dotdash", 
                                   "Beta-Prime-Tempering, a = 0.01"  ="twodash", 
                                   "Beta-Prime-Tempering, a = 0.0001"="longdash"),
                        breaks = c("Power-Tempering, alpha = 0.5",
                                   "Beta-Prime-Tempering, a = 0.0001",
                                   "Beta-Prime-Tempering, a = 0.01",
                                   "Beta-Prime-Tempering, a = 0.1", 
                                   "Beta-Prime-Tempering, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(25, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlim(-10,10) +
  xlab("") + 
  ylab("") 

pdf_power[[2]]

ggsave("pdf_power_alpha5.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")

################################################################################
# alpha = 0.75

pdf_power[[3]] <- ggplot() + 
  geom_line( aes(x, y = dPowTS(x, alpha = 0.75, c = 1, ell = 1, mu = 0), color = "Power-Tempering, alpha = 0.75",  linetype = "Power-Tempering, alpha = 0.75")) +
  geom_density( aes(x = All_sim[[9]][[1]], color = "Beta-Prime-Tempering, a = 0.5",   linetype = "Beta-Prime-Tempering, a = 0.5"), adjust= 2, show.legend = F) +
  geom_density( aes(x = All_sim[[10]][[1]], color = "Beta-Prime-Tempering, a = 0.1",   linetype = "Beta-Prime-Tempering, a = 0.1"), adjust = 2, show.legend = F) +
  geom_density( aes(x = All_sim[[11]][[1]], color = "Beta-Prime-Tempering, a = 0.01",  linetype = "Beta-Prime-Tempering, a = 0.01"), adjust = 1.1, show.legend = F) +
  geom_density( aes(x = All_sim[[12]][[1]], color = "Beta-Prime-Tempering, a = 0.0001", linetype = "Beta-Prime-Tempering, a = 0.0001"), adjust = 1.2, show.legend = F) +
  scale_colour_manual(name = "", 
                      values = c("Power-Tempering, alpha = 0.75" = "black",
                                 "Beta-Prime-Tempering, a = 0.5" = "orange4",
                                 "Beta-Prime-Tempering, a = 0.1" = "green3", 
                                 "Beta-Prime-Tempering, a = 0.01" = "steelblue3", 
                                 "Beta-Prime-Tempering, a = 0.0001"= "red2"),
                      breaks = c("Power-Tempering, alpha = 0.75",
                                 "Beta-Prime-Tempering, a = 0.0001",
                                 "Beta-Prime-Tempering, a = 0.01",
                                 "Beta-Prime-Tempering, a = 0.1", 
                                 "Beta-Prime-Tempering, a = 0.5")) + 
  scale_linetype_manual(name = "", 
                        values = c("Power-Tempering, alpha = 0.75" = "solid",
                                   "Beta-Prime-Tempering, a = 0.5" =  "dotted",
                                   "Beta-Prime-Tempering, a = 0.1" ="dotdash", 
                                   "Beta-Prime-Tempering, a = 0.01"  ="twodash", 
                                   "Beta-Prime-Tempering, a = 0.0001"="longdash"),
                        breaks = c("Power-Tempering, alpha = 0.75",
                                   "Beta-Prime-Tempering, a = 0.0001",
                                   "Beta-Prime-Tempering, a = 0.01",
                                   "Beta-Prime-Tempering, a = 0.1", 
                                   "Beta-Prime-Tempering, a = 0.5")) +
  theme_bw() + 
  theme(legend.key.width = unit(25, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlim(-10,10) +
  xlab("") + 
  ylab("") 


pdf_power[[3]]

ggsave("pdf_power_alpha75.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")






################################################################################
################################################################################
################################################################################
#qq-plot 
qq_power <- list()

power25= rPowTS(5000, alpha = 0.25, c=1, ell=1, mu = 0)

qq_power[[1]] <- ggplot() +
  stat_qq(aes(sample =All_sim[[1]][[1]], color = "Beta-Prime-Tempering, a = 0.5", shape = "Beta-Prime-Tempering, a = 0.5"), 
          distribution = function(p) qPowTS(p, alpha= 0.25, c = 1, ell = 1, mu = 0), 
          alpha = 0.4) +
  stat_qq(aes(sample =All_sim[[2]][[1]], color = "Beta-Prime-Tempering, a = 0.1", shape = "Beta-Prime-Tempering, a = 0.1"), 
          distribution = function(p) qPowTS(p, alpha= 0.25, c = 1, ell = 1, mu = 0),
          alpha = 0.5) +
  stat_qq(aes(sample =All_sim[[3]][[1]], color = "Beta-Prime-Tempering, a = 0.01", shape = "Beta-Prime-Tempering, a = 0.01"), 
          distribution = function(p) qPowTS(p, alpha= 0.25, c = 1, ell = 1, mu = 0), 
          alpha = 0.6) +
  stat_qq(aes(sample =All_sim[[4]][[3]], color = "Beta-Prime-Tempering, a = 0.0001", shape = "Beta-Prime-Tempering, a = 0.0001"), 
          distribution = function(p) qPowTS(p, alpha= 0.25, c = 1, ell = 1, mu = 0), 
          alpha = 0.7) +
  stat_qq(aes(sample =power25, color = "Power-Tempering, alpha = 0.25", shape = "Power-Tempering, alpha = 0.25"), 
          distribution = function(p) qPowTS(p, alpha= 0.25, c = 1, ell = 1, mu = 0), 
          alpha = 0.5) +
  geom_segment(aes(x = -50, y = -50, xend = 50, yend = 50), color = "black")+
  scale_colour_manual(name = "", 
                      values = c("Power-Tempering, alpha = 0.25" = "black",
                                 "Beta-Prime-Tempering, a = 0.5" = "orange4",
                                 "Beta-Prime-Tempering, a = 0.1" = "green3", 
                                 "Beta-Prime-Tempering, a = 0.01" = "steelblue3", 
                                 "Beta-Prime-Tempering, a = 0.0001"= "red2"),
                      breaks = c("Power-Tempering, alpha = 0.25",
                                 "Beta-Prime-Tempering, a = 0.0001",
                                 "Beta-Prime-Tempering, a = 0.01",
                                 "Beta-Prime-Tempering, a = 0.1", 
                                 "Beta-Prime-Tempering, a = 0.5")) + 
  scale_shape_manual(name = "",
                     values = c("Power-Tempering, alpha = 0.25" = "circle open",
                                "Beta-Prime-Tempering, a = 0.5" = "plus",
                                "Beta-Prime-Tempering, a = 0.1" = "cross",
                                "Beta-Prime-Tempering, a = 0.01"  = "asterisk",
                                "Beta-Prime-Tempering, a = 0.0001"="square open"),
                     breaks = c("Power-Tempering, alpha = 0.25",
                                "Beta-Prime-Tempering, a = 0.0001",
                                "Beta-Prime-Tempering, a = 0.01",
                                "Beta-Prime-Tempering, a = 0.1",
                                "Beta-Prime-Tempering, a = 0.5")) +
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

qq_power[[1]] 
ggsave("qq_power_alpha25.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")

#################################################################################


power5= rPowTS(5000, alpha = 0.5, c=1, ell=0.5, mu = 0)

qq_power[[2]] <- ggplot() +
  stat_qq(aes(sample =All_sim[[5]][[1]], color = "Beta-Prime-Tempering, a = 0.5", shape = "Beta-Prime-Tempering, a = 0.5"), 
          distribution = function(p) qPowTS(p, alpha= 0.5, c = 1, ell = 1, mu = 0), 
          alpha = 0.4) +
  stat_qq(aes(sample =All_sim[[6]][[1]], color = "Beta-Prime-Tempering, a = 0.1", shape = "Beta-Prime-Tempering, a = 0.1"), 
          distribution = function(p) qPowTS(p, alpha= 0.5, c = 1, ell = 1, mu = 0),
          alpha = 0.5) +
  stat_qq(aes(sample =All_sim[[7]][[1]], color = "Beta-Prime-Tempering, a = 0.01", shape = "Beta-Prime-Tempering, a = 0.01"), 
          distribution = function(p) qPowTS(p, alpha= 0.5, c = 1, ell = 1, mu = 0), 
          alpha = 0.6) +
  stat_qq(aes(sample =All_sim[[8]][[2]], color = "Beta-Prime-Tempering, a = 0.0001", shape = "Beta-Prime-Tempering, a = 0.0001"), 
          distribution = function(p) qPowTS(p, alpha= 0.5, c = 1, ell = 1, mu = 0), 
          alpha = 0.7) +
  stat_qq(aes(sample =power5, color = "Power-Tempering, alpha = 0.5", shape = "Power-Tempering, alpha = 0.5"), 
          distribution = function(p) qPowTS(p, alpha= 0.5, c = 1, ell = 1, mu = 0), 
          alpha = 0.5) +
  geom_segment(aes(x = -70, y = -70, xend = 70, yend = 70), color = "black")+
  scale_colour_manual(name = "", 
                      values = c("Power-Tempering, alpha = 0.5" = "black",
                                 "Beta-Prime-Tempering, a = 0.5" = "orange4",
                                 "Beta-Prime-Tempering, a = 0.1" = "green3", 
                                 "Beta-Prime-Tempering, a = 0.01" = "steelblue3", 
                                 "Beta-Prime-Tempering, a = 0.0001"= "red2"),
                      breaks = c("Power-Tempering, alpha = 0.5",
                                 "Beta-Prime-Tempering, a = 0.0001",
                                 "Beta-Prime-Tempering, a = 0.01",
                                 "Beta-Prime-Tempering, a = 0.1", 
                                 "Beta-Prime-Tempering, a = 0.5")) + 
  scale_shape_manual(name = "",
                     values = c("Power-Tempering, alpha = 0.5" = "circle open",
                                "Beta-Prime-Tempering, a = 0.5" = "plus",
                                "Beta-Prime-Tempering, a = 0.1" = "cross",
                                "Beta-Prime-Tempering, a = 0.01"  = "asterisk",
                                "Beta-Prime-Tempering, a = 0.0001"="square open"),
                     breaks = c("Power-Tempering, alpha = 0.5",
                                "Beta-Prime-Tempering, a = 0.0001",
                                "Beta-Prime-Tempering, a = 0.01",
                                "Beta-Prime-Tempering, a = 0.1",
                                "Beta-Prime-Tempering, a = 0.5")) +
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


qq_power[[2]]
ggsave("qq_power_alpha5.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")



################################################################################
power75= rPowTS(5000, alpha = 0.75, c=1, ell=0.5, mu = 0)


qq_power[[3]] <- ggplot() +
  stat_qq(aes(sample =All_sim[[9]][[1]], color = "Beta-Prime-Tempering, a = 0.5", shape = "Beta-Prime-Tempering, a = 0.5"), 
          distribution = function(p) qPowTS(p, alpha= 0.75, c = 1, ell = 1, mu = 0), 
          alpha = 0.4) +
  stat_qq(aes(sample =All_sim[[10]][[1]], color = "Beta-Prime-Tempering, a = 0.1", shape = "Beta-Prime-Tempering, a = 0.1"), 
          distribution = function(p) qPowTS(p, alpha= 0.75, c = 1, ell = 1, mu = 0),
          alpha = 0.5) +
  stat_qq(aes(sample =All_sim[[11]][[1]], color = "Beta-Prime-Tempering, a = 0.01", shape = "Beta-Prime-Tempering, a = 0.01"), 
          distribution = function(p) qPowTS(p, alpha= 0.75, c = 1, ell = 1, mu = 0), 
          alpha = 0.6) +
  stat_qq(aes(sample =All_sim[[12]][[1]], color = "Beta-Prime-Tempering, a = 0.0001", shape = "Beta-Prime-Tempering, a = 0.0001"), 
          distribution = function(p) qPowTS(p, alpha= 0.75, c = 1, ell = 1, mu = 0), 
          alpha = 0.7) +
  stat_qq(aes(sample = power75, color = "Power-Tempering, alpha = 0.75", shape = "Power-Tempering, alpha = 0.75"), 
          distribution = function(p) qPowTS(p, alpha= 0.75, c = 1, ell = 1, mu = 0), 
          alpha = 0.5) +
  geom_segment(aes(x = -50, y = -50, xend = 50, yend = 50), color = "black")+
  scale_colour_manual(name = "", 
                      values = c("Power-Tempering, alpha = 0.75" = "black",
                                 "Beta-Prime-Tempering, a = 0.5" = "orange4",
                                 "Beta-Prime-Tempering, a = 0.1" = "green3", 
                                 "Beta-Prime-Tempering, a = 0.01" = "steelblue3", 
                                 "Beta-Prime-Tempering, a = 0.0001"= "red2"),
                      breaks = c("Power-Tempering, alpha = 0.75",
                                 "Beta-Prime-Tempering, a = 0.0001",
                                 "Beta-Prime-Tempering, a = 0.01",
                                 "Beta-Prime-Tempering, a = 0.1", 
                                 "Beta-Prime-Tempering, a = 0.5")) + 
  scale_shape_manual(name = "",
                     values = c("Power-Tempering, alpha = 0.75" = "circle open",
                                "Beta-Prime-Tempering, a = 0.5" = "plus",
                                "Beta-Prime-Tempering, a = 0.1" = "cross",
                                "Beta-Prime-Tempering, a = 0.01"  = "asterisk",
                                "Beta-Prime-Tempering, a = 0.0001"="square open"),
                     breaks = c("Power-Tempering, alpha = 0.75",
                                "Beta-Prime-Tempering, a = 0.0001",
                                "Beta-Prime-Tempering, a = 0.01",
                                "Beta-Prime-Tempering, a = 0.1",
                                "Beta-Prime-Tempering, a = 0.5")) +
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

qq_power[[3]]

#ggsave("qq_power_alpha75.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")
ggsave("qq_power_alpha75.png", path = "/Users/sinasaba/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")

################################################################################
################################################################################






################################################################################
#Kolmogrov-Smirinov Test ---- ks.test 


p.values_KS = list(rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100),rep(NA, 100), rep(NA, 100), rep(NA, 100))

t1 = proc.time()
for(i in 1:100){ 
  p.values_KS[[1]][i] <- ks.test(All_sim[[1]][[i]], y = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[2]][i] <- ks.test(All_sim[[2]][[i]], y = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[3]][i] <- ks.test(All_sim[[3]][[i]], y = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[4]][i] <- ks.test(All_sim[[4]][[i]], y = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[5]][i] <- ks.test(All_sim[[5]][[i]], y = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[6]][i] <- ks.test(All_sim[[6]][[i]], y = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[7]][i] <- ks.test(All_sim[[7]][[i]], y = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[8]][i] <- ks.test(All_sim[[8]][[i]], y = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[9]][i] <- ks.test(All_sim[[9]][[i]], y = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[10]][i] <- ks.test(All_sim[[10]][[i]], y = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[11]][i] <- ks.test(All_sim[[11]][[i]], y = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value
  p.values_KS[[12]][i] <- ks.test(All_sim[[12]][[i]], y = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value
}
t2 = proc.time()

################################################################################
#Cramer-Von Test ---- cvm.test

library(goftest)

p.values_CV = list(rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100), rep(NA, 100),rep(NA, 100), rep(NA, 100), rep(NA, 100))

for(i in 1:100){ 
  p.values_CV[[1]][i] <- cvm.test(All_sim[[1]][[i]], null = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[2]][i] <- cvm.test(All_sim[[2]][[i]], null = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[3]][i] <- cvm.test(All_sim[[3]][[i]], null = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[4]][i] <- cvm.test(All_sim[[4]][[i]], null = "pPowTS", alpha = 0.25, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[5]][i] <- cvm.test(All_sim[[5]][[i]], null = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[6]][i] <- cvm.test(All_sim[[6]][[i]], null = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[7]][i] <- cvm.test(All_sim[[7]][[i]], null = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[8]][i] <- cvm.test(All_sim[[8]][[i]], null = "pPowTS", alpha = 0.50, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[9]][i] <- cvm.test(All_sim[[9]][[i]], null = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[10]][i] <- cvm.test(All_sim[[10]][[i]], null = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[11]][i] <- cvm.test(All_sim[[11]][[i]], null = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value
  p.values_CV[[12]][i] <- cvm.test(All_sim[[12]][[i]], null = "pPowTS", alpha = 0.75, c = 1, ell = 1, mu = 0)$p.value

}


################################################################################

meanValues_KS = rep(NA, 12)
meanValues_CV = rep(NA, 12)

alpha_KS = c(rep(.25, 4), rep(.5, 4), rep(.75, 4))
a_KS = rep(c(0.5, 0.1, 0.01, 0.00001), 3)

for(i in 1:12){
  meanValues_KS[i] =  mean(p.values_KS[[i]])
  meanValues_CV[i] =  mean(p.values_CV[[i]])
}

result_KS = data.frame(alpha_KS, a_KS, meanValues_KS, meanValues_CV)

################################################################################
################################################################################
################################################################################

save.image("testdata.RData")







































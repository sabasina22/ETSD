# compare the densities 

library("ggplot2")
library("SymTS")


################################################################################
load("simulatedall.Rdata")
load("testdata01.Rdata")
load("simulatedDataPower75_CLT.Rdata")


x = (-1000:1000 )/100



################################################################################
# alpha = 0.75

ggplot() + 
  geom_line( aes(x, y = dPowTS(x, alpha = 0.75, c = 1, ell = 5, mu = 0), color = "Power-Tempering, alpha = 0.75",  linetype = "Power-Tempering, alpha = 0.75")) +
  #geom_density( aes(x = All_sim[[9]][[1]], color = "Beta-Prime-Tempering, a = 0.5",   linetype = "Beta-Prime-Tempering, a = 0.5"), adjust= 2, show.legend = F) +
  #geom_density( aes(x = All_sim[[10]][[1]], color = "Beta-Prime-Tempering, a = 0.1",   linetype = "Beta-Prime-Tempering, a = 0.1"), adjust = 2, show.legend = F) +
  #geom_density( aes(x = All_sim[[11]][[1]], color = "Beta-Prime-Tempering, a = 0.01",  linetype = "Beta-Prime-Tempering, a = 0.01"), adjust = 1.1, show.legend = F) +
  #geom_density( aes(x = All_sim[[12]][[1]], color = "Beta-Prime-Tempering, a = 0.0001", linetype = "Beta-Prime-Tempering, a = 0.0001"), adjust = 1, show.legend = F) +
  geom_density( aes(x = All_sim_CLT[[1]][[1]], color = "Beta-Prime-Tempering, a = 0.0001, CLT", linetype = "Beta-Prime-Tempering, a = 0.0001, CLT"), adjust = 1, show.legend = F) +
  #scale_colour_manual(name = "", 
  #                    values = c("Power-Tempering, alpha = 0.75" = "black",
  #                               "Beta-Prime-Tempering, a = 0.5" = "orange4",
  #                               "Beta-Prime-Tempering, a = 0.1" = "green3", 
  #                               "Beta-Prime-Tempering, a = 0.01" = "steelblue3", 
  #                               "Beta-Prime-Tempering, a = 0.0001"= "red2",
  #                               "Beta-Prime-Tempering, a = 0.0001, CLT"= "purple4"),
  #                    breaks = c("Power-Tempering, alpha = 0.75",
  #                               "Beta-Prime-Tempering, a = 0.0001",
  #                               "Beta-Prime-Tempering, a = 0.01",
  #                               "Beta-Prime-Tempering, a = 0.1", 
  #                               "Beta-Prime-Tempering, a = 0.5",
  #                               "Beta-Prime-Tempering, a = 0.0001, CLT")) + 
  #scale_linetype_manual(name = "", 
  #                       values = c("Power-Tempering, alpha = 0.75" = "solid",
  #                                  "Beta-Prime-Tempering, a = 0.5" =  "dotted",
  #                                  "Beta-Prime-Tempering, a = 0.1" ="dotdash", 
  #                                  "Beta-Prime-Tempering, a = 0.01"  ="twodash", 
  #                                  "Beta-Prime-Tempering, a = 0.0001"="longdash",
  #                                  "Beta-Prime-Tempering, a = 0.0001, CLT" = "solid"),
  #                       breaks = c("Power-Tempering, alpha = 0.75",
  #                                  "Beta-Prime-Tempering, a = 0.0001",
  #                                  "Beta-Prime-Tempering, a = 0.01",
  #                                  "Beta-Prime-Tempering, a = 0.1", 
  #                                  "Beta-Prime-Tempering, a = 0.5", 
  #                                  "Beta-Prime-Tempering, a = 0.0001, CLT")) +
   theme_bw() + 
  theme(legend.key.width = unit(25, "mm"),
        legend.position = c(0,1), 
        legend.justification = c(0, 1), 
        legend.box.background = element_blank(), 
        legend.background = element_blank(),
        panel.grid.major = element_blank(), 
        panel.grid.minor = element_blank()) +
  xlim(-6,6) +
  xlab("") + 
  ylab("") 




ggsave("pdf_power_alpha75CLT.png", path = "/Users/ssaba3/Library/CloudStorage/GoogleDrive-sina9saba99@gmail.com/My Drive/Research/DTS/Research/typing/Thesis/pictures")





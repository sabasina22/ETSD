
load("simulatedDataTweedienew.RData")


for(i in 1:12){
  print(alldata[[i]]$N_prob)
  print(alldata[[i]]$accepted)
  print(alldata[[i]]$accepted/alldata[[i]]$N_prob)
  print(alldata[[i]]$N)
  print("------------------")
}

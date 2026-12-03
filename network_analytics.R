### Network Analytics - computer homeworks (R part)
### NOTE: the path below must be adapted; the data file is not included in the repository.

### Part I
my.network <- read.csv("my networkbis.csv")
View(my.network)

#degree distribution
rel_freq <- prop.table(table(my.network$degree))
rel_freq
cum_freq <- cumsum(rel_freq)
cum_freq

#barplot for the freq. rel
barplot(
  rel_freq,
  names.arg = names(rel_freq),
  xlab = "Degree",
  ylab = "Relative Frequency",
  ylim = c(0, max(rel_freq)),
  col = "lightblue"
)

#plot for the cum sum
plot(
  as.numeric(names(cum_freq)), as.numeric(cum_freq),
  type = "s",
  xlab = "Degree",
  ylab = "Cumulative Frequency",
  col = "blue"
)

#clustering (indiv.)
freq_rel <- prop.table(table(round(my.network$clustering, 4)))
round(freq_rel, 4)
barplot(
  freq_rel,
  names.arg = names(freq_rel),
  xlab = "Clustering (indiv.)",
  ylab = "Relative Frequency",
  ylim = c(0, max(freq_rel)),
  col = "lightgreen"
)

#checking that by plotting it with the histogram, the result is equivalent
hist(my.network$clustering, freq = FALSE)

#degree centrality
deg_centr <- my.network$degree/119
freq_rel_deg_centr <- prop.table(table(round(deg_centr, 4)))
round(freq_rel_deg_centr, 4)
barplot(
  freq_rel_deg_centr,
  names.arg = names(freq_rel_deg_centr),
  xlab = "Degree centrality",
  ylab = "Relative Frequency",
  ylim = c(0, max(freq_rel_deg_centr)),
  col = "yellow"
) #not needed
hist(
  deg_centr,
  xlab = "Degree centrality",
  ylab = "Relative Frequency",
  freq = TRUE,
  col = "cornflowerblue",
  main = "")

#closeness centrality
freq_rel_clos_centr <- prop.table(table(round(my.network$closnesscentrality, 2)))
round(freq_rel_clos_centr)
#need to work with classes
hist(
  my.network$closnesscentrality,
  xlab = "Closeness centrality",
  ylab = "Frequency",
  col = "pink",
  main = "",
  freq = TRUE)

#betweenness centrality
freq_rel_bet_centr <- prop.table(table(round(my.network$betweenesscentrality, 2)))
round(freq_rel_bet_centr, 2)
#need to work with classes aswell
hist(
  my.network$betweenesscentrality,
  xlab = "Betweennes centrality",
  ylab = "Frequency",
  col = "darkseagreen",
  main = "",
  freq = TRUE)

#eigenvector centrality
freq_rel_bet_eig <- prop.table(table(round(my.network$eigencentrality, 2)))
round(freq_rel_bet_eig, 2)
#need to work with classes aswell
hist(
  my.network$eigencentrality,
  xlab = "Eigenvector centrality",
  ylab = "Frequency",
  col = "darkviolet",
  main = "",
  freq = TRUE)

#individuals with highest of these measures
max(my.network$clustering)
which(my.network$clustering==max(my.network$clustering))
min(my.network$clustering)
which(my.network$clustering==min(my.network$clustering))
max(deg_centr)
which(my.network$degree==6)
min(deg_centr)
which(my.network$degree==0)
max(my.network$closnesscentrality)
which(my.network$closnesscentrality==max(my.network$closnesscentrality))
min(my.network$closnesscentrality)
which(my.network$closnesscentrality==min(my.network$closnesscentrality))
max(my.network$betweenesscentrality)
which(my.network$betweenesscentrality==max(my.network$betweenesscentrality))
min(my.network$betweenesscentrality)
which(my.network$betweenesscentrality==min(my.network$betweenesscentrality))
max(my.network$eigencentrality)
which(my.network$eigencentrality==max(my.network$eigencentrality))
min(my.network$eigencentrality)
which(my.network$eigencentrality==min(my.network$eigencentrality))

### Part II
#degree distribution
rel_freq <- prop.table(table(my.network$degree))
rel_freq
cum_freq <- cumsum(rel_freq)
cum_freq

#barplot for the freq. rel
barplot(
  rel_freq,
  names.arg = names(rel_freq),
  xlab = "Degree",
  ylab = "Relative Frequency",
  ylim = c(0, max(rel_freq)),
  col = "darkolivegreen"
)

#checking whether it's scale free
degree_vals <- as.numeric(names(rel_freq))
freq_vals <- as.numeric(rel_freq)

#removing degree = 0
nonzero_idx <- degree_vals > 0
degree_vals_nz <- degree_vals[nonzero_idx]
freq_vals_nz <- freq_vals[nonzero_idx]

#log-log plot
plot(
  log(degree_vals), log(freq_vals),
  xlab = "log(Degree)",
  ylab = "log(Relative Frequency)",
  main = "",
  pch = 16
  #type = "l"
)

#fitting the linear regression on the log-log
log_deg <- log(degree_vals_nz)
log_freq <- log(freq_vals_nz)
model <- lm(log_freq ~ log_deg)
summary(model)
abline(model, col = "darkred", lwd = 2)

#scatterplot degree vs clustering
plot(
  my.network$degree, my.network$Clustering.Coefficient,
  xlab = "Degree",
  ylab = "Clustering coefficient",
  main = "",
  pch = 16
)

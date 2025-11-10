#TP 1
#I
#1 Estimateur de l'espérance
#moyenne_estimee<-mean(xi)
#2 Simulation d'un vecteur x de taille 104 de loi N(0,1) en utilisant la commande rnorm.
set.seed(123)
n<-10000
x<-rnorm(n, mean = 0, sd = 1)
head(x,n = 20)
#3 Calcul de l’estimateur de l’espérance sur ce vecteur x.
moyenne_estimee<-mean(x)
#4 vecteur moyenne avec boucle
moyenne <- rep(NA,1e4)
for(i in 1:1e4){
  moyenne[i] <- mean(x[1:i])
}
#5Tracer la courbe de la variable moyenne à l’aide de la fonction plot.
plot(moyenne)
# 6. Ajouter la droite d’équation y = 0 sur le graphique précédent en pointillés.
install.packages("ggplot2")
library(ggplot2)

#II Biaisé or not biaisé?
#1
moyenne <- rep(NA,1e3)
for(i in 1:1e3){
  x <- rnorm(1e4,0,1)
  moyenne[i] <- mean(x)
}
#2 Nuage de points de la variable moyenne
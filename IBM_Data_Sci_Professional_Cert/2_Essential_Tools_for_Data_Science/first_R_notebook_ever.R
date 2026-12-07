library (datasets)
data(iris)

library(ggplot2)
# Plotting sepal vs petal length in iris dataset
ggplot(aes(x=Sepal.Length, y=Petal.Length,),data=iris)+geom_point()+ggtitle("Sepal vs Petal Length")+labs(x = "Sepal", y = "Petal")

# Some more plots, but first making some connectons
ggplot(aes(x=Species, y=Sepal.Length,fill=Species),data = iris) +
    geom_boxplot(alpha=0.3) +
    theme(legend.position="none")
ggplot(aes(x=Species, y=Petal.Length,fill=Species),data = iris) +
    geom_boxplot(alpha=0.3) +
    theme(legend.position="none")
ggplot(aes(x=Species, y=Petal.Width,fill=Species),data = iris) +
    geom_boxplot(alpha=0.3) +
    theme(legend.position="none")

library(GGally)
ggpairs(iris, mapping=ggplot2::aes(colour = Species))

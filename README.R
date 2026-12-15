```r
#1
setwd("/Users/yunablum")

#2
data <- read.table("Data/file1.txt", header = TRUE, sep = "\t")

#3
#group is a factor with two modalities
result <- vector()
for(i in 1:nrow(data)){
    result[i]<-t.test(data[i,]~group)$p.value
}

#4
result <- apply(data, 1, function(x){t.test(x~group)$p.value})

#5
p.adjust(result, method = "BH")
```

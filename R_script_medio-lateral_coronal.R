# install and load required packages
install.packages("ggplot2")
install.packages("readxl")
install.packages("dplyr")
library(ggplot2)
library(readxl)
library(dplyr)

# set file directory for Excel file with coordinates of quantification for single section
BnnnmM/F_A/Bn_sn_data <- read_excel("<insert directory>")

# plot coordiantes on Y and X axes to see is data is read correctly, then, proceed to formatting
BnnnmM/F_A/Bn_sn_plot <- ggplot (BnnnmM/F_A/Bn_sn_data, aes(x = X, y = Y, color = Type)) +
  geom_point(size = 1.50) +
  scale_color_manual(values = c("DAPI"="lightgray", "phenotype1"="#8BD346", 
                                "phenotype2"="#EFDF48", "phenotype3"="#F9A52C",
                                "phenotype4"="#D64E12", "phenotype5"="#1F63AA",
                                "phenotype6" = "#D34F7D")) +
  labs(title="BnnnnM slide A/Bn section n (Bregma -n,nn)") +
  theme_void() + 
  theme(legend.title = element_blank()) + 
  scale_y_reverse()
print(BnnnmM/F_A/Bn_sn_plot)

# load .csv files with coordinates of ROIs made in ImageJ, centroid is calculated for placement of subnucleus label
BnnnnM/F_A/Bn_sn_IF <- read.csv("<insert directory>")
BnnnnM/F_A/Bn_sn_IF_centroid <- BnnnnM/F_A/Bn_sn_IF %>%
  summarise(centroid_X = mean(X), centroid_Y = mean(Y))
BnnnnM/F_A/Bn_sn_PBP_1 <- read.csv("<insert directory>")
BnnnnM/F_A/Bn_sn_PBP_1_centroid <- BnnnnM/F_A/Bn_sn_PBP_1 %>%
  summarise(centroid_X = mean(X), centroid_Y = mean(Y))
BnnnnM/F_A/Bn_sn_PBP_2 <- read.csv("<insert directory>")
BnnnnM/F_A/Bn_sn_PBP_2_centroid <- BnnnnM/F_A/Bn_sn_PBP_2 %>%
  summarise(centroid_X = mean(X), centroid_Y = mean(Y))
BnnnnM/F_A/Bn_sn_PN_1 <- read.csv("<insert directory>")
BnnnnM/F_A/Bn_sn_PN_1_centroid <- BnnnnM/F_A/Bn_sn_PN_1 %>%
  summarise(centroid_X = mean(X), centroid_Y = mean(Y))
BnnnnM/F_A/Bn_sn_PN_2 <- read.csv("<insert directory>")
BnnnnM/F_A/Bn_sn_PN_2_centroid <- BnnnnM/F_A/Bn_sn_PN_2 %>%
  summarise(centroid_X = mean(X), centroid_Y = mean(Y))
BnnnnM/F_A/Bn_sn_RLi <- read.csv("<insert directory>")
BnnnnM/F_A/Bn_sn_RLi_centroid <- BnnnnM/F_A/Bn_sn_RLi %>%
  summarise(centroid_X = mean(X), centroid_Y = mean(Y))
BnnnnM/F_A/Bn_sn_CLi <- read.csv("<insert directory>")
BnnnnM/F_A/Bn_sn_CLi_centroid <- BnnnnM/F_A/Bn_sn_RLi %>%
  summarise(centroid_X = mean(X), centroid_Y = mean(Y))

#project ROIs and labeling of VTA subnuclei onto schematic of coordinates
BnnnnM/F_A/Bn_sn_ROIs <- BnnnnM/F_A/Bn_sn_plot + 
  geom_polygon(data = BnnnnM/F_A/Bn_sn_IF, fill = "transparent", color = "black", linetype = "dashed", size = 0.75) +
  geom_text(data = BnnnnM/F_A/Bn_sn_IF_centroid, aes(x=centroid_X, y=centroid_Y, label = "IF"), 
            size = 4, color = "black", fontface = "italic") +
  geom_polygon(data = BnnnnM/F_A/Bn_sn_PBP_1, fill = "transparent", color = "black", linetype = "dashed", size = 0.75) +
  geom_text(data = BnnnnM/F_A/Bn_sn_PBP_1_centroid, aes(x=centroid_X, y=centroid_Y, label = "PBP"), 
            size = 4, color = "black", fontface = "italic") +
  geom_polygon(data = BnnnnM/F_A/Bn_sn_PBP_2, fill = "transparent", color = "black", linetype = "dashed", size = 0.75) +
  geom_text(data = BnnnnM/F_A/Bn_sn_PBP_2_centroid, aes(x=centroid_X, y=centroid_Y, label = "PBP"), 
            size = 4, color = "black", fontface = "italic") +
  geom_polygon(data = BnnnnM/F_A/Bn_sn_PN_1, fill = "transparent", color = "black", linetype = "dashed", size = 0.75) +
  geom_text(data = BnnnnM/F_A/Bn_sn_PN_1_centroid, aes(x=centroid_X, y=centroid_Y, label = "PN"), 
            size = 4, color = "black", fontface = "italic") +
  geom_polygon(data = BnnnnM/F_A/Bn_sn_PN_2, fill = "transparent", color = "black", linetype = "dashed", size = 0.75) +
  geom_text(data = BnnnnM/F_A/Bn_sn_PN_2_centroid, aes(x=centroid_X, y=centroid_Y, label = "PN"), 
            size = 4, color = "black", fontface = "italic") + 
  geom_polygon(data = BnnnnM/F_A/Bn_sn_RLi, fill = "transparent", color = "black", linetype = "dashed", size = 0.75) +
  geom_text(data = BnnnnM/F_A/Bn_sn_RLi_centroid, aes(x=centroid_X, y=centroid_Y, label = "RLi"), 
            size = 4, color = "black", fontface = "italic") + 
  geom_polygon(data = BnnnnM/F_A/Bn_sn_CLi, fill = "transparent", color = "black", linetype = "dashed", size = 0.75) +
  geom_text(data = BnnnnM/F_A/Bn_sn_CLi_centroid, aes(x=centroid_X, y=centroid_Y, label = "CLi"), 
            size = 4, color = "black", fontface = "italic")
print(BnnnmM/F_A/Bn_sn_ROIs)

# adding scale bar, specify pixels/µm (dependent on magnification used) and length
pixels_per_um <- 4.8461
scalebar <- 200*pixels_per_um
BnnnmM/F_A/Bn_sn_scalebar <- BnnnmM/F_A/Bn_sn_ROIs + geom_segment(
  data = BnnnmM/F_A/Bn_sn_data,
  aes(x = max(X), y=max(Y)-scalebar, 
      xend=max(X)+scalebar,
      yend=max(Y)-scalebar),
  color="black", 
  size=1)

ggsave("20239999_VTA_coronal_schematic_BnnnmM/F_A/Bn_sn.pdf", 
       plot=<insert object name>,
       dpi=300)
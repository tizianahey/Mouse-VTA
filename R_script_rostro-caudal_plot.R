# install and load required packages
install.packages("ggplot2")
install.packages("readxl")
install.packages("dplyr")
install.packages("ggthemes")
library(ggplot2)
library(readxl)
library(dplyr)
library(ggthemes)

# set file directory for Excel file with raw quantification data
GABA_neuron_data <- read_excel("<insert directory>")

# set boundaries for rostral, medial, and caudal VTA
Bregma_boundaries <- c(-3.16, -3.88)

#quick visualization of plot as scatter plot
GABA_neuron_plot <- ggplot(data = GABA_neuron_data, 
                                           aes(x = Bregma), group = Mouse) + 
  geom_line(aes(y=phenotype1), color = "#8BD346") + 
  geom_line(aes(y=phenotype2), color = "#EFDF48") +
  geom_line(aes(y=phenotype3), color = "#F9A52C") +
  geom_line(aes(y=phenotype4), color = "#D64E12") + 
  geom_line(aes(y=phenotype5), color = "#1F63AA") + 
  geom_line(aes(y-phenotype6), color = "#D34F7D") + 
  labs(x = "Bregma coordinates (mm)", y = "Number of neurons") + 
  xlim(-4.16, -2.54)
print(GABA_Marker1_marker2_neuron_plot)

# smooth plot with 95% confidence interval, labeling of axes, limiting axis range, and formatting of plot
GABA_marker1_marker2_neuron_plot_smooth <- ggplot(data = GABA_marker1_marker2_neuron_data, 
                                                  aes(x=Bregma), group=Mouse) + 
  geom_smooth(aes(y=phenotype1), method="loess", color="#8BD346", se=TRUE, level = 0.95, fill="#63AB1E") +
  geom_smooth(aes(y=phenotype2), method="loess", color="#EFDF48", se=TRUE, level = 0.95, fill="#C7B720") +
  geom_smooth(aes(y=phenotype3), method="loess", color="#F9A52C", se=TRUE, level = 0.95, fill="#D17D04") +
  geom_smooth(aes(y=phenotype4), method="loess", color="#D64E12", se=TRUE, level = 0.95, fill="#AE2600") +
  geom_smooth(aes(y=phenotype5), method="loess", color="#1F63AA", se=TRUE, level=0.95, fill="#003B82") + 
  geom_smooth(aes(y=phenotype6), method="loess", color="#D34F7D", se=TRUE, level=0.95, fill="#AB2755") + 
  xlim(-4.16, -2.54) + 
  labs(x = "Bregma coordinates", y = "Number of neurons") + 
  coord_cartesian(ylim=c(0, 400)) + scale_x_reverse() + 
  theme_hc() + 
  geom_vline(xintercept=Bregma_boundaries, linetype="dashed", color="lightgray")
print(GABA_marker1_marker2_neuron_plot_smooth)

# same as previous plot, however with data points added
GABA_marker1_marker2_neuron_plot_smooth_datapoints <- ggplot(data = GABA_marker1_marker2_neuron_data, 
                                                  aes(x=Bregma), group=Mouse) + 
  geom_smooth(aes(y=phenotype1), method="loess", color="#8BD346", se=TRUE, level = 0.95, fill="#63AB1E") +
  geom_point(aes(y=phenotype1), color="#8BD346") + 
  geom_smooth(aes(y=phenotype2), method="loess", color="#EFDF48", se=TRUE, level = 0.95, fill="#C7B720") +
  geom_point(aes(y=phenotype2), color="#EFDF48") + 
  geom_smooth(aes(y=phenotype3), method="loess", color="#F9A52C", se=TRUE, level = 0.95, fill="#D17D04") +
  geom_point(aes(y=phenotype3), color="#F9A52C") + 
  geom_smooth(aes(y=phenotype4), method="loess", color="#D64E12", se=TRUE, level = 0.95, fill="#AE2600") +
  geom_point(aes(y=phenotype4), color="#D64E12") + 
  geom_smooth(aes(y=phenotype5), method="loess", color="#1F63AA", se=TRUE, level=0.95, fill="#003B82") + 
  geom_point(aes(y=phenotype5), color="#1F63AA") + 
  geom_smooth(aes(y=phenotype6), method="loess", color="#D34F7D", se=TRUE, level=0.95, fill="#AB2755") + 
  geom_point(aes(y=phenotype6), color="#D34F7D") +
  xlim(-4.16, -2.54) + 
  labs(x = "Bregma coordinates", y = "Number of neurons") + 
  coord_cartesian(ylim=c(0, 400)) + scale_x_reverse() + 
  theme_hc() + 
  geom_vline(xintercept=Bregma_boundaries, linetype="dashed", color="lightgray")
print(GABA_marker1_marker2_neuron_plot_smooth_datapoints)

# save final plot as pdf
ggsave("20239999_GABA_subclass_PA_plot_<insert probe panel>.pdf",
       <insert object name>,
       dpi=300)
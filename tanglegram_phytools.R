############################################################
# TANGLEGRAM WORKFLOW
############################################################

library(ape)
library(phytools)
library(TreeDist)

# ==============================
# EDIT THESE FILE NAMES
# ==============================

tree1_file <- "tree1.nexus"
tree2_file <- "tree2.nexus"

outgroup_taxon <- "Rhodnius_pictipes_NC_043846"

# ==============================
# READ TREES
# ==============================

tree1 <- read.nexus(tree1_file)
tree2 <- read.nexus(tree2_file)

# ==============================
# CLEAN TIP LABELS
# ==============================

tree1$tip.label <- gsub("'", "", tree1$tip.label)
tree2$tip.label <- gsub("'", "", tree2$tip.label)

tree1$tip.label <- trimws(tree1$tip.label)
tree2$tip.label <- trimws(tree2$tip.label)

# ==============================
# CHECK TAXA
# ==============================

if (!identical(sort(tree1$tip.label), sort(tree2$tip.label))) {
  stop("ERROR: Trees do not contain identical taxa.")
}

cat("✔ Taxa sets identical\n")

# ==============================
# ROOTING
# ==============================

tree1 <- root(tree1, outgroup = outgroup_taxon, resolve.root = TRUE)
tree2 <- root(tree2, outgroup = outgroup_taxon, resolve.root = TRUE)

# ==============================
# RF DISTANCE
# ==============================

rf_norm <- TreeDist::RobinsonFoulds(tree1, tree2, normalize = TRUE)

cat("Normalized RF distance =", rf_norm, "\n")

# ==============================
# ALIGN VISUAL ORDER
# ==============================

tree2 <- rotateConstr(tree2, tree1$tip.label)

# ==============================
# GENERATE TANGLEGRAM
# ==============================

obj <- cophylo(tree1, tree2, rotate = FALSE)

plot(obj,
     link.type = "curved",
     link.lwd = 1.5,
     fsize = 0.6)

title(main = paste("Tanglegram (RF =", round(rf_norm, 3), ")"))

# ==============================
# EXPORT SVG
# ==============================

svg("Tanglegram_Output.svg", width = 14, height = 8)

plot(obj,
     link.type = "curved",
     link.lwd = 1.5,
     fsize = 0.6)

title(main = paste("Tanglegram (RF =", round(rf_norm, 3), ")"))

dev.off()

cat("✔ SVG exported successfully\n")


install.packages('datarium')

data("marketing", package = "datarium") # Importation du dataset.

marketing # Afficher le dataset.

corr_matrix <- cor(marketing) # Calculer la matrice de corrélation.

corr_matrix # Afficher la matrice de corrélation.

corrplot(corr_matrix, type='upper') # Visualisation graphique de la matrice de corrélation.

# Régression linéaire simple

# On choisit de voir l'effet de youtube sur sales (car d'après la matrice, ces deux variables sont les plus corrélées)

# Représentation du nuage des individus.
plot(marketing$youtube, marketing$sales, xlab = "youtube", ylab = "sales", main = "Scatter Plot of sales vs youtube") # *****

model <- lm(sales ~ youtube, data = marketing)

summary(model)

# Dessiner la droite de régression.
abline(model, col='blue', lw = 2) # Pour que cette méthode fonctionne, il faut garder la fenêtre ouverte par ***** et exécuter cette ligne.

confint(model, level = 0.99) # Intervalle de confiance des paramètres, ici alpha = 1%.

# On essaie de prédire la valeur de sales pour youtube = 150.

new_youtube <- data.frame(youtube = 150)

predict(model, newdata = new_youtube, interval='confidence', level=0.99) # On affiche aussi l'intervalle de confiance de la prédiction, ici alpha = 1%.

# Régression multiple en considérant toutes les variables. 

model <- lm(sales~., data = marketing)

summary(model)

help(confint) # Pour obtenir plus de détails concernant le fonctionnement de la méthode confint.

confint(model, level = 0.99)

new_prediction <- data.frame(youtube = 50, facebook=30, newspaper=70)

predict(model, newdata = new_prediction, interval='confidence', level=0.99)

# On remarque que la p-value de newspaper = 0.86 > 0.01 (ou 0.05 tout dépend du seuil alpha choisi), on accepte l'hypothèse nulle. newspapers n'a pas d'effet linéaire sur sales.

# Puisque newspaper n'a pas un effet linéaire sur sales, on construit un noveau modèle sans considérer la variable newspaper.

model <- lm(sales~youtube+facebook, data = marketing)

summary(model)

confint(model, level = 0.99)

new_prediction <- data.frame(youtube = 50, facebook=30)

predict(model, newdata = new_prediction, interval='confidence', level=0.99)
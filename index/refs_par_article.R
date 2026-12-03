# refs_par_article.R
# Références de chaque chapitre-article et bibliographie générale (règles de la FESP).
#
# La FESP demande que chaque article inséré contienne ses références et que la
# bibliographie générale de la fin comprenne toutes les références du manuscrit.
# Pandoc ne produit qu'une liste par document : sans ce script, chaque ligne
# <div id="refs"></div> reçoit la liste complète.
#
# Usage
#   1. Dans chaque article, sous le titre « References » :   <div id="refs"></div>
#   2. Dans le premier bloc de code de index.Rmd :           source("refs_par_article.R")
#
# Au rendu PDF, chaque ligne <div id="refs"></div> d'un chapitre numéroté est remplacée
# par les références citées dans ce chapitre. La liste complète s'imprime à la fin, sous
# « Bibliographie ». Les entrées de chaque article sont tirées de la liste complète :
# les suffixes d'année (2019a, 2019b) sont donc les mêmes dans le texte et dans les listes.
#
# Un article rendu seul (manuscrit de revue) n'est pas touché : il ne lit pas index.Rmd.

# Clés du ou des fichiers .bib
refs_cles_bib <- function(bib) {
  l <- unlist(lapply(bib, readLines, encoding = "UTF-8", warn = FALSE))
  m <- regmatches(l, regexec("^\\s*@[A-Za-z]+\\s*\\{\\s*([^,[:space:]]+)\\s*,", l))
  vapply(m[lengths(m) == 2], function(v) v[2], "")
}

# Clés citées dans un texte (les commentaires HTML ne comptent pas : pandoc les ignore)
refs_cles_citees <- function(txt, cles_bib) {
  txt <- gsub("(?s)<!--.*?-->", " ", txt, perl = TRUE)
  m <- regmatches(txt, gregexpr("(?<![[:alnum:]\\\\])@[[:alnum:]_][[:alnum:]_:.#$%&+?<>~/-]*", txt, perl = TRUE))[[1]]
  res <- character(0)
  for (k in unique(sub("^@", "", m))) {
    # ponctuation de fin de phrase collée à la clé (« @cle. »)
    while (nchar(k) > 1 && !(k %in% cles_bib) && grepl("[[:punct:]]$", k)) k <- substr(k, 1, nchar(k) - 1)
    if (k %in% cles_bib) res <- c(res, k)
  }
  unique(res)
}

# Liste complète mise en forme par pandoc : une entrée en LaTeX par clé, dans l'ordre de la bibliographie
refs_liste_complete <- function(cles, bib, csl = NULL, lang = NULL) {
  d <- tempfile("refs_")
  dir.create(d)
  on.exit(unlink(d, recursive = TRUE), add = TRUE)
  entree <- file.path(d, "refs.md")
  sortie <- file.path(d, "refs_liste.tex")
  q <- function(p) sprintf("'%s'", gsub("'", "''", p, fixed = TRUE))
  blocs <- split(cles, ceiling(seq_along(cles) / 8))
  yaml <- c("---",
            "bibliography:", paste0("  - ", q(normalizePath(bib))),
            if (!is.null(csl)) paste0("csl: ", q(normalizePath(csl))),
            if (!is.null(lang)) paste0("lang: ", q(lang)),
            "nocite: |",
            paste0("  ", vapply(blocs, function(b) paste0("@", b, collapse = ", "), ""), c(rep(",", length(blocs) - 1), "")),
            "---", "")
  writeLines(enc2utf8(yaml), entree, useBytes = TRUE)
  rmarkdown::pandoc_convert(entree, to = "latex", from = "markdown", output = sortie,
                            citeproc = TRUE, options = "--wrap=none")
  l <- readLines(sortie, encoding = "UTF-8", warn = FALSE)
  # Une entrée = une ligne de repère qui porte {ref-cle}, puis son texte jusqu'au repère suivant.
  # Le repère change selon la version de pandoc (\hypertarget ou \bibitem) ; {ref-cle} y est toujours.
  rep <- grep("^\\\\(leavevmode|bibitem).*\\{ref-[^}]+\\}", l)
  if (!length(rep)) stop("aucune entrée lue dans la sortie de pandoc")
  cle <- sub("^.*\\{ref-([^}]+)\\}.*$", "\\1", l[rep])
  bornes <- c(rep[-1] - 1, length(l))
  entrees <- vapply(seq_along(rep), function(i) {
    corps <- trimws(l[seq(rep[i], bornes[i])][-1])
    paste(corps[nzchar(corps) & !grepl("^\\\\end\\{", corps)], collapse = " ")
  }, "")
  stats::setNames(entrees, cle)
}

# Liste d'un article, dans le même environnement que la bibliographie générale (template.tex)
refs_bloc <- function(entrees) {
  c("",
    "```{=latex}",
    "\\begin{cslreferences}",
    as.vector(rbind(entrees, "")),
    "\\end{cslreferences}",
    "```",
    "")
}

# Texte tricoté du livre -> même texte, où chaque article a sa propre liste
refs_par_article <- function(x) {
  if (!knitr::is_latex_output()) return(x)
  l <- strsplit(paste(x, collapse = "\n"), "\n", fixed = TRUE)[[1]]
  marques <- grep("^\\s*<div id=\"refs\">\\s*</div>\\s*$", l)
  if (!length(marques)) return(x)
  meta <- rmarkdown::metadata
  bib <- unlist(meta$bibliography)
  if (is.null(bib)) return(x)

  # Titres de niveau 1, hors de l'en-tête YAML et des blocs de code
  hors <- logical(length(l))
  if (length(l) && grepl("^---\\s*$", l[1])) {
    f <- grep("^(---|\\.\\.\\.)\\s*$", l)
    f <- f[f > 1][1]
    if (!is.na(f)) hors[seq_len(f)] <- TRUE
  }
  cloture <- grepl("^\\s*(```|~~~)", l)
  hors <- hors | cloture | (cumsum(cloture) %% 2 == 1)
  h1 <- which(!hors & grepl("^# ", l))

  # Chapitres numérotés qui portent une ligne <div id="refs"></div>
  articles <- list()
  for (m in marques) {
    avant <- h1[h1 < m]
    if (!length(avant)) next
    debut <- max(avant)
    if (grepl("\\{([^}]*\\s)?(-|\\.unnumbered)(\\s[^}]*)?\\}\\s*$", l[debut])) next
    apres <- h1[h1 > m]
    fin <- if (length(apres)) min(apres) - 1 else length(l)
    articles[[length(articles) + 1]] <- list(marque = m, debut = debut, fin = fin)
  }
  if (!length(articles)) return(x)

  cles_bib <- refs_cles_bib(bib)
  texte <- paste(l, collapse = "\n")
  nocite <- unlist(regmatches(texte, gregexpr("(?m)^nocite:.*(?:\\n[ \\t]+.*)*", texte, perl = TRUE)))
  toutes <- if (any(grepl("@*", nocite, fixed = TRUE))) cles_bib else refs_cles_citees(texte, cles_bib)
  liste <- refs_liste_complete(toutes, bib, meta$csl, meta$lang)

  # Remplacement de la dernière ligne vers la première, pour garder les numéros de ligne valides
  for (a in rev(articles)) {
    cles <- refs_cles_citees(paste(l[a$debut:a$fin], collapse = "\n"), cles_bib)
    manque <- setdiff(cles, names(liste))
    if (length(manque)) stop("entrées absentes de la liste complète : ", paste(manque, collapse = ", "))
    entrees <- unname(liste[names(liste) %in% cles])
    l <- append(l[-a$marque], refs_bloc(entrees), after = a$marque - 1)
  }
  paste(l, collapse = "\n")
}

# Branchement : le texte tricoté passe par refs_par_article() avant d'aller à pandoc.
# En cas d'échec, le rendu continue sans listes par article et un avertissement le dit.
local({
  ancien <- knitr::knit_hooks$get("document")
  knitr::knit_hooks$set(document = function(x) {
    x <- ancien(x)
    tryCatch(refs_par_article(x), error = function(e) {
      warning("refs_par_article : les références par article n'ont pas été produites (",
              conditionMessage(e), ")", call. = FALSE)
      x
    })
  })
})

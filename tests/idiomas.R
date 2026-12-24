# Syntax tree checks for the book's code. Each rule reads the parse data of an
# R chunk, so it sees named arguments across lines, pipes and namespaces.
# Extend the tables below from the ggplot2, dplyr and tidyr NEWS when a new
# version renames or supersedes something.

suppressPackageStartupMessages(library(dplyr))
library(stringr)

import::from(purrr, map, map2, list_rbind)
import::from(readr, read_lines)
import::from(tibble, tibble, tribble)
import::from(utils, getParseData, getParseText)

# Rules ------------------------------------------------------------------------

.linewidth_funs <- paste0(
  "^(geom_(line|path|segment|hline|vline|abline|step|area|ribbon|smooth|rect|",
  "bar|col|histogram|density|polygon|curve|errorbar|linerange|crossbar|",
  "contour|density_2d|freqpoly|function|quantile|rug|spoke|tile)|",
  "stat_(smooth|function|ecdf|density)|element_(line|rect))$"
)

.old_guide_args <- paste0(
  "^(title\\.(position|theme|hjust|vjust)|label|label\\.(position|theme|hjust|vjust)|",
  "keywidth|keyheight|barwidth|barheight|frame\\.(colour|color|linewidth|linetype)|",
  "ticks|ticks\\.(colour|color|linewidth|length))$"
)

.colour_scale_funs <- "^scale_(colou?r|fill)_(continuous|discrete|binned)$"
.palette_options <- "^ggplot2\\.(continuous|discrete|binned)\\.(colour|fill)$"

.arg_rules <- tribble(
  ~fun                            , ~arg                              , ~rule                                                                                   ,
  .linewidth_funs                 , "^size$"                          , "size: use linewidth"                                                                   ,
  "^(scale_|sec_axis$|dup_axis$)" , "^trans$"                         , "trans: use transform"                                                                  ,
  ".*"                            , "^lwd$"                           , "lwd: use linewidth"                                                                    ,
  ".*"                            , "^fun\\.(y|ymin|ymax)$"           , "fun.y/fun.ymin/fun.ymax: use fun, fun.min, fun.max"                                    ,
  "^guide_"                       , .old_guide_args                   , "argumento de guide_*(): use guide_*(theme = theme_sub_legend(...))"                    ,
  "^theme$"                       , "^legend\\.(title|text)\\.align$" , "legend.*.align: use hjust em element_text()"                                           ,
  "^theme_sub_legend$"            , "^(title|text)\\.align$"          , "*.align: use hjust em element_text()"                                                  ,
  "^geom_label$"                  , "^label\\.size$"                  , "label.size: use linewidth"                                                             ,
  "^geom_violin$"                 , "^draw_quantiles$"                , "draw_quantiles: use quantile.*"                                                        ,
  "^geom_boxplot$"                , "^fatten$"                        , "fatten: use median.linewidth"                                                          ,
  "^geom_crossbar$"               , "^fatten$"                        , "fatten: use middle.linewidth"                                                          ,
  "^geom_pointrange$"             , "^fatten$"                        , "fatten: use size"                                                                      ,
  "^facet_wrap$"                  , "^switch$"                        , "switch: use strip.position"                                                            ,
  "^facet_wrap$"                  , "^as\\.table$"                    , "as.table: use dir: \"lt\" (TRUE) ou \"lb\" (FALSE); com dir = \"v\", \"tl\" ou \"tr\"" ,
  "^coord_radial$"                , "^direction$"                     , "direction: use reverse"                                                                ,
  .colour_scale_funs              , "^type$"                          , "type: use palette com nome, vetor ou função, ou palette.* no tema"                     ,
  "^options$"                     , .palette_options                  , "opção de paleta: use palette na escala ou no tema"
)

.fun_rules <- c(
  aes_string = "aes_string(): use aes()",
  aes_ = "aes_(): use aes()",
  qplot = "qplot(): use ggplot()",
  stat = "stat(): use after_stat()",
  coord_flip = "coord_flip(): troque x e y",
  coord_trans = "coord_trans(): use coord_transform()",
  geom_errorbarh = "geom_errorbarh(): use geom_errorbar(orientation = \"y\")",
  borders = "borders(): use annotation_borders()",
  is.ggplot = "is.ggplot(): use is_ggplot()",
  theme_set = "theme_set(): use set_theme()",
  theme_update = "theme_update(): use set_theme(get_theme() + ...)",
  theme_replace = "theme_replace(): use set_theme(get_theme() %+replace% ...)",
  theme_get = "theme_get(): use get_theme()",
  last_plot = "last_plot(): use get_last_plot()",
  layer_data = "layer_data(): use get_layer_data()",
  layer_grob = "layer_grob(): use get_layer_grob()",
  layer_scales = "layer_scales(): use get_panel_scales()",
  expand_limits = "expand_limits(): use limits = ~ range(.x, valor) na escala",
  coord_polar = "coord_polar(): use coord_radial()",
  coord_map = "coord_map(): use coord_sf()",
  annotation_logticks = "annotation_logticks(): use guide_axis_logticks()",
  xlab = "xlab(): use labs()",
  ylab = "ylab(): use labs()",
  ggtitle = "ggtitle(): use labs()",
  gather = "gather(): use pivot_longer()",
  spread = "spread(): use pivot_wider()",
  melt = "melt(): use pivot_longer()",
  dcast = "dcast(): use pivot_wider()",
  subset = "subset(): use filter()",
  with = "with(): use o tidyverse",
  ifelse = "ifelse(): use if_else()",
  merge = "merge(): use *_join()",
  aggregate = "aggregate(): use summarise()",
  tapply = "tapply(): use summarise()",
  sapply = "sapply(): use purrr",
  lapply = "lapply(): use purrr",
  data.frame = "data.frame(): use tibble()",
  expand.grid = "expand.grid(): use tidyr::expand_grid()",
  transmute = "transmute(): use mutate(.keep = \"none\")",
  case_match = "case_match(): use recode_values() ou replace_values()",
  recode = "recode(): use recode_values() ou replace_values()",
  recode_factor = "recode_factor(): use recode_values() e fct_relevel()",
  top_n = "top_n(): use slice_max() ou slice_min()",
  sample_n = "sample_n(): use slice_sample(n = )",
  sample_frac = "sample_frac(): use slice_sample(prop = )",
  do = "do(): use reframe()",
  separate = "separate(): use separate_wider_delim() ou separate_wider_position()",
  separate_rows = "separate_rows(): use separate_longer_delim()",
  map_df = "map_df(): use list_rbind(map())",
  map_dfr = "map_dfr(): use list_rbind(map())",
  map2_dfr = "map2_dfr(): use list_rbind(map2())",
  imap_dfr = "imap_dfr(): use list_rbind(imap())",
  pmap_dfr = "pmap_dfr(): use list_rbind(pmap())",
  map_dfc = "map_dfc(): use list_cbind(map())",
  fct_explicit_na = "fct_explicit_na(): use fct_na_value_to_level()"
)

# Scoped verbs (mutate_at(), summarise_if(), rename_all() and the rest).
.scoped_verbs <- paste0(
  "^(mutate|summari[sz]e|transmute|select|filter|group_by|arrange|distinct)_",
  "(at|if|all)$"
)
.scoped_rename <- "^rename_(at|if|all)$"

# Verbs that take .by, and joins that take join_by().
.by_verbs <- "^(summari[sz]e|reframe|mutate|filter|slice(_[a-z]+)?)$"
.join_funs <- "^(left|right|inner|full|semi|anti|nest)_join$"

# Book convention, separate from API changes: theme() still works in ggplot2.
# Polar axes and strip.placement.x/y have no theme_sub_*() argument.
.subtheme_prefixes <- "^(axis|legend|panel|plot|strip)\\."
.no_subtheme <- "\\.(r|theta)$|^strip\\.placement\\.[xy]$"

.text_annotation <- "annotate\\(\\s*[\"'](text|label)[\"']|geom\\s*=\\s*[\"'](text|label)[\"']"

.download_funs <- paste0(
  "^(read_(country|region|state|meso_region|micro_region|municipality|",
  "census_tract|neighborhood|metro_area|urban_area|tracts|population)|",
  "get_series|gbcbd_get_series|download\\.file)$"
)
.download_pkgs <- c("geobr", "censobr", "GetBCBData", "rbcb", "realestatebr")
.download_rule <- "download durante o render: use cache ou dadosgg"
.url_pattern <- "^[\"']https?://"

# Parse data helpers -----------------------------------------------------------

no_findings <- function() {
  return(tibble(line = integer(), rule = character()))
}

children_of <- function(pd, id) {
  kids <- pd[pd$parent == id, ]
  return(kids[order(kids$line1, kids$col1), ])
}

# One row per function call: the call's name and the id of its node.
list_calls <- function(pd) {
  parents <- setNames(pd$parent, pd$id)
  calls <- pd[pd$token == "SYMBOL_FUNCTION_CALL", ]
  return(tibble(
    fun = calls$text,
    line = calls$line1,
    call_id = unname(parents[as.character(parents[as.character(calls$id)])])
  ))
}

# Names of the calls that enclose a node, from the inside out.
enclosing_funs <- function(pd, calls, id) {
  parents <- setNames(pd$parent, pd$id)
  funs <- character()
  current <- id
  while (current > 0) {
    funs <- c(funs, calls$fun[calls$call_id == current])
    current <- parents[[as.character(current)]]
  }
  return(funs)
}

# One row per named argument, with the text of the value it receives.
list_args <- function(pd, calls) {
  subs <- pd[pd$token == "SYMBOL_SUB", ]
  rows <- map(seq_len(nrow(subs)), function(i) {
    siblings <- children_of(pd, subs$parent[[i]])
    position <- match(subs$id[[i]], siblings$id)
    value_row <- siblings[position + 2, ]
    has_value <- isTRUE(value_row$token == "expr")
    return(tibble(
      arg = subs$text[[i]],
      line = subs$line1[[i]],
      arg_id = subs$id[[i]],
      call_id = subs$parent[[i]],
      value = if (has_value) getParseText(pd, value_row$id) else ""
    ))
  })
  args <- list_rbind(rows)
  if (nrow(args) == 0) {
    return(tibble(
      arg = character(),
      line = integer(),
      arg_id = integer(),
      call_id = integer(),
      value = character(),
      fun = character()
    ))
  }
  named <- left_join(args, select(calls, fun, call_id), by = "call_id")
  return(mutate(named, fun = coalesce(fun, "")))
}

# Rule groups ------------------------------------------------------------------

check_arg_rules <- function(args) {
  hits <- map(seq_len(nrow(.arg_rules)), function(i) {
    rule <- .arg_rules[i, ]
    matched <- args[
      str_detect(args$arg, rule$arg) & str_detect(args$fun, rule$fun),
    ]
    return(tibble(line = matched$line, rule = rep(rule$rule, nrow(matched))))
  })
  return(list_rbind(hits))
}

check_mapped_size <- function(pd, calls, args) {
  mapped <- filter(args, fun == "aes", arg == "size")
  in_line_geom <- map(mapped$call_id, function(id) {
    outer <- setdiff(enclosing_funs(pd, calls, id), "aes")
    return(any(str_detect(outer, .linewidth_funs)))
  })
  flagged <- mapped[as.logical(unlist(in_line_geom)), ]
  return(tibble(
    line = flagged$line,
    rule = rep("size em aes() de geom de linha: use linewidth", nrow(flagged))
  ))
}

check_value_rules <- function(args) {
  numeric_position <- filter(
    args,
    arg == "legend.position" | (fun == "theme_sub_legend" & arg == "position"),
    str_starts(value, "c\\(")
  )
  guide_false <- filter(
    args,
    (fun == "guides" & value == "FALSE") |
      (str_starts(fun, "scale_") & arg == "guide" & value == "FALSE")
  )
  return(bind_rows(
    tibble(
      line = numeric_position$line,
      rule = rep(
        "posição numérica da legenda: use position.inside",
        nrow(numeric_position)
      )
    ),
    tibble(
      line = guide_false$line,
      rule = rep("guide = FALSE: use \"none\"", nrow(guide_false))
    )
  ))
}

# Non-text annotations have no size.unit, so only text and label annotations count.
check_size_pt <- function(pd, args) {
  sized <- filter(
    args,
    fun %in% c("geom_text", "geom_label", "annotate"),
    arg == "size",
    str_detect(value, "(^|[^[:alnum:]_.])\\.pt\\b")
  )
  is_text <- map(seq_len(nrow(sized)), function(i) {
    if (sized$fun[[i]] != "annotate") {
      return(TRUE)
    }
    call_text <- getParseText(pd, sized$call_id[[i]])
    return(str_detect(call_text, .text_annotation))
  })
  flagged <- sized[as.logical(unlist(is_text)), ]
  return(tibble(
    line = flagged$line,
    rule = rep("size com .pt: use size.unit = \"pt\"", nrow(flagged))
  ))
}

check_flat_theme <- function(args) {
  flat <- filter(
    args,
    fun %in% c("theme", "update_theme", "replace_theme"),
    str_detect(arg, .subtheme_prefixes),
    !str_detect(arg, .no_subtheme)
  )
  component <- str_extract(flat$arg, "^[a-z]+")
  replacement <- if_else(
    flat$fun == "theme",
    str_glue("theme_sub_{component}*()"),
    str_glue("set_theme(get_theme() + theme_sub_{component}*())")
  )
  return(tibble(
    line = flat$line,
    rule = as.character(
      str_glue("convenção do livro: troque {flat$arg} por {replacement}")
    )
  ))
}

# ggplot2 only warns about these, and the book hides warnings from the page.
check_unknown_subtheme <- function(args) {
  subthemes <- filter(
    args,
    str_detect(fun, "^theme_sub_"),
    # .arg_rules already names the replacement of title.align and text.align.
    !str_detect(arg, "\\.align$"),
    fun %in% getNamespaceExports("ggplot2")
  )
  is_known <- map2(subthemes$fun, subthemes$arg, function(fun, arg) {
    return(arg %in% names(formals(getExportedValue("ggplot2", fun))))
  })
  hits <- subthemes[!as.logical(unlist(is_known)), ]
  return(tibble(
    line = hits$line,
    rule = as.character(
      str_glue("{hits$arg}: argumento desconhecido em {hits$fun}()")
    )
  ))
}

check_margin <- function(pd, calls) {
  margins <- filter(calls, fun == "margin")
  flagged <- map(seq_len(nrow(margins)), function(i) {
    siblings <- children_of(pd, margins$call_id[[i]])
    first <- siblings[which(siblings$token == "'('")[[1]] + 1, ]
    is_vector <- first$token == "expr" &&
      str_detect(getParseText(pd, first$id), "^(rep|c)\\(")
    return(is_vector)
  })
  hits <- margins[as.logical(unlist(flagged)), ]
  return(tibble(
    line = hits$line,
    rule = rep(
      "margin() com vetor: use margin_auto() ou quatro valores",
      nrow(hits)
    )
  ))
}

check_fun_rules <- function(calls) {
  hits <- filter(calls, fun %in% names(.fun_rules))
  scoped <- filter(calls, str_detect(fun, .scoped_verbs))
  renamed <- filter(calls, str_detect(fun, .scoped_rename))
  return(bind_rows(
    tibble(line = hits$line, rule = unname(.fun_rules[hits$fun])),
    tibble(
      line = scoped$line,
      rule = as.character(str_glue("{scoped$fun}(): use across() ou pick()"))
    ),
    tibble(
      line = renamed$line,
      rule = as.character(str_glue("{renamed$fun}(): use rename_with()"))
    )
  ))
}

# Name of the call an expression ends in, following a pipe to its last step.
head_call <- function(pd, calls, id) {
  kids <- children_of(pd, id)
  if (any(kids$token == "PIPE")) {
    return(head_call(pd, calls, kids$id[[nrow(kids)]]))
  }
  return(calls$fun[calls$call_id == id])
}

# The data a verb receives: the left side of a pipe or its first argument.
data_input <- function(pd, call_id) {
  outer <- children_of(pd, pd$parent[pd$id == call_id])
  if (any(outer$token == "PIPE") && outer$id[[nrow(outer)]] == call_id) {
    return(outer$id[[1]])
  }
  kids <- children_of(pd, call_id)
  first <- kids[which(kids$token == "'('")[[1]] + 1, ]
  if (isTRUE(first$token == "expr")) {
    return(first$id)
  }
  return(NA_integer_)
}

check_group_by <- function(pd, calls) {
  verbs <- filter(calls, str_detect(fun, .by_verbs))
  grouped <- map(verbs$call_id, function(id) {
    input <- data_input(pd, id)
    return(!is.na(input) && "group_by" %in% head_call(pd, calls, input))
  })
  hits <- verbs[as.logical(unlist(grouped)), ]
  return(tibble(
    line = hits$line,
    rule = as.character(str_glue("group_by() antes de {hits$fun}(): use .by"))
  ))
}

check_joins <- function(args) {
  hits <- filter(
    args,
    str_detect(fun, .join_funs),
    arg == "by",
    !str_detect(value, "^join_by\\(")
  )
  return(tibble(
    line = hits$line,
    rule = rep("by = em join: use join_by()", nrow(hits))
  ))
}

# A TRUE ~ case at the end of case_when() is what .default replaced.
check_case_when_true <- function(pd, calls) {
  tildes <- pd[pd$token == "'~'", ]
  flagged <- map(tildes$parent, function(id) {
    lhs <- children_of(pd, id)[1, ]
    is_true <- lhs$token == "expr" &&
      getParseText(pd, lhs$id) %in% c("TRUE", "T")
    outer <- enclosing_funs(pd, calls, id)
    return(is_true && length(outer) > 0 && outer[[1]] == "case_when")
  })
  hits <- tildes[as.logical(unlist(flagged)), ]
  return(tibble(
    line = hits$line1,
    rule = rep("TRUE ~ em case_when(): use .default", nrow(hits))
  ))
}

check_bare_across <- function(pd, calls, args) {
  across_calls <- filter(calls, fun == "across")
  bare <- map(across_calls$call_id, function(id) {
    kids <- children_of(pd, id)
    has_fns <- any(args$call_id == id & args$arg == ".fns")
    return(
      !any(kids$token == "','") && !has_fns && sum(kids$token == "expr") > 1
    )
  })
  hits <- across_calls[as.logical(unlist(bare)), ]
  return(tibble(
    line = hits$line,
    rule = rep("across() sem função: use pick()", nrow(hits))
  ))
}

check_tokens <- function(pd) {
  dots <- pd[
    pd$token == "SYMBOL" & str_detect(pd$text, "^\\.\\.[A-Za-z_.]+\\.\\.$"),
  ]
  magrittr <- pd[pd$token == "SPECIAL" & pd$text == "%>%", ]
  old_plus <- pd[pd$token == "SPECIAL" & pd$text == "%+%", ]
  reshape <- pd[
    pd$token %in% c("SYMBOL", "SYMBOL_PACKAGE") & pd$text == "reshape2",
  ]
  return(bind_rows(
    tibble(
      line = dots$line1,
      rule = rep("..var..: use after_stat()", nrow(dots))
    ),
    tibble(line = magrittr$line1, rule = rep("%>%: use |>", nrow(magrittr))),
    tibble(line = old_plus$line1, rule = rep("%+%: use +", nrow(old_plus))),
    tibble(
      line = reshape$line1,
      rule = rep("reshape2: use tidyr", nrow(reshape))
    )
  ))
}

check_assignment <- function(pd) {
  assigns <- pd[pd$token %in% c("LEFT_ASSIGN", "EQ_ASSIGN"), ]
  flagged <- map(seq_len(nrow(assigns)), function(i) {
    target <- children_of(pd, assigns$parent[[i]])[1, ]
    return(str_detect(getParseText(pd, target$id), "[$\\[]"))
  })
  hits <- assigns[as.logical(unlist(flagged)), ]
  return(tibble(
    line = hits$line1,
    rule = rep("atribuição com $ ou [: use mutate()", nrow(hits))
  ))
}

check_downloads <- function(pd, calls) {
  funs <- filter(calls, str_detect(fun, .download_funs))
  namespaced <- pd[pd$token == "SYMBOL_PACKAGE" & pd$text %in% .download_pkgs, ]
  urls <- pd[pd$token == "STR_CONST" & str_detect(pd$text, .url_pattern), ]
  lines <- unique(c(funs$line, namespaced$line1, urls$line1))
  return(tibble(line = lines, rule = rep(.download_rule, length(lines))))
}

# Entry points -----------------------------------------------------------------

check_code <- function(code, evaluated = TRUE) {
  parsed <- parse(text = code, keep.source = TRUE)
  pd <- getParseData(parsed)
  if (
    is.null(pd) ||
      !any(pd$token == "SYMBOL_FUNCTION_CALL" | pd$token == "SYMBOL")
  ) {
    return(no_findings())
  }
  pd <- pd[pd$parent >= 0 | pd$token != "COMMENT", ]
  calls <- list_calls(pd)
  args <- list_args(pd, calls)
  found <- bind_rows(
    no_findings(),
    check_arg_rules(args),
    check_mapped_size(pd, calls, args),
    check_value_rules(args),
    check_size_pt(pd, args),
    check_flat_theme(args),
    check_unknown_subtheme(args),
    check_margin(pd, calls),
    check_fun_rules(calls),
    check_group_by(pd, calls),
    check_joins(args),
    check_case_when_true(pd, calls),
    check_bare_across(pd, calls, args),
    check_tokens(pd),
    check_assignment(pd),
    if (evaluated) check_downloads(pd, calls)
  )
  return(arrange(distinct(found), line))
}

# One row per R chunk. Other fences are skipped, and display-only ```r blocks
# count as chunks that do not run.
list_chunks <- function(lines) {
  chunks <- list()
  open_at <- NA_integer_
  fence <- ""
  is_r <- FALSE
  for (i in seq_along(lines)) {
    ticks <- str_extract(lines[[i]], "^\\s*`{3,}")
    if (is.na(ticks)) {
      next
    }
    ticks <- str_trim(ticks)
    if (is.na(open_at)) {
      open_at <- i
      fence <- ticks
      is_r <- str_detect(lines[[i]], "^\\s*`{3,}\\s*(\\{r\\b|r\\s*$)")
    } else if (ticks == fence && str_trim(lines[[i]]) == fence) {
      if (is_r) {
        chunks <- c(chunks, list(tibble(start = open_at, end = i)))
      }
      open_at <- NA_integer_
    }
  }
  return(list_rbind(chunks))
}

runs_at_render <- function(header, body) {
  no_eval_header <- str_detect(header, "eval\\s*=\\s*(FALSE|F)\\b")
  no_eval_option <- any(str_detect(body, "^\\s*#\\|\\s*eval:\\s*false\\s*$"))
  is_display <- !str_detect(header, "\\{r\\b")
  return(!(no_eval_header || no_eval_option || is_display))
}

check_chunk <- function(lines, start, end) {
  if (end == start + 1) {
    return(no_findings())
  }
  body <- lines[(start + 1):(end - 1)]
  offset <- start
  parses <- tryCatch(
    {
      parse(text = body, keep.source = FALSE)
      TRUE
    },
    error = function(error) {
      return(FALSE)
    }
  )
  if (!parses) {
    return(tibble(line = offset + 1L, rule = "chunk não faz parse"))
  }
  result <- check_code(body, evaluated = runs_at_render(lines[[start]], body))
  return(mutate(result, line = line + offset))
}

check_lines <- function(lines) {
  chunks <- list_chunks(lines)
  if (nrow(chunks) == 0) {
    return(no_findings())
  }
  return(list_rbind(map2(chunks$start, chunks$end, \(start, end) {
    return(check_chunk(lines, start, end))
  })))
}

check_file <- function(path) {
  found <- check_lines(read_lines(path))
  return(mutate(found, file = path, .before = 1))
}

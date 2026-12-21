# Exemplia gratia

A miller can weigh out the bran for a batch of whole wheat bread without knowing when the baker plans to add it. Can someone predict the size of the loaf with the same information?

This collection follows questions like that into mathematics. The index works in the other direction too, as in the [isomorphismes parameters archive](https://isomorphismes.tumblr.com/tagged/parameters). One situation belongs under several concepts. One concept earns its place in several situations.

**[Exemplia-gratia.html](Exemplia-gratia.html)** is a single offline reading copy. Save the raw file and open it in a browser. No installation, server or network connection is needed to run the comparisons. The source links open online.

| Situation | A mathematical question that arises | Evidence |
| --- | --- | --- |
| Two schedules for adding bran | Which instructions commute? When can two histories be treated as the same state? | [Cappelli et al., Tables 1b, 4b and 5](https://doi.org/10.1016/j.jcs.2019.102852) |
| Zebrafish moving between rooms | Which questions survive averaging permutation matrices? | [Séguret et al., Figure 4](https://journals.plos.org/plosone/article/figure?id=10.1371/journal.pone.0206193.g004) |
| Air channels in bread | How does a path in a slice sit inside the loaf? When does a cluster reach the outside? | [Wang, Table 5-1](https://api.research-repository.uwa.edu.au/ws/portalfiles/portal/4598992/Wang_Shuo_2015.pdf#page=126) and [dough scans](https://doi.org/10.1016/j.foodres.2014.07.025) |
| Islands drawn as points | Does the count change if we hold scale fixed and discard features without an outline? | [2012 post](https://isomorphismes.wordpress.com/2012/08/05/topology-of-the-united-states/) |
| A dress search and college rankings | Which changes of the scoring functional preserve the ranking? | [2014 post](https://isomorphismes.tumblr.com/post/98244572999/covectors) and [Huggins & Pachter](https://arxiv.org/pdf/0805.1026) |

## The unit of the index

[uses.tsv](uses.tsv) has one row per use of a concept in a situation. Give the operation and the question it answers, then say what the abstraction leaves undecided. Each row points to a passage and a source. The role column separates a calculation used by the source from an interpretation or proof added here. Where the source gives an anecdote, a historical quotation or an experimental result, preserve that distinction in the passage.

For example, in the 10% formulation the investigators returned 31 g of bran and middlings after two or five minutes of an eight-minute knead. At minute five the inventories agree. After identical remaining treatment the reported mean specific volumes are 3.13 and 2.90 L/kg. The investigators tested the effect of timing. Asking whether the observation factors through ingredient totals and time is our mathematical reading of their test.

An entry can also show what the simplified record **does** retain. A table of distance rank against exit rank gives the mean number of zebrafish in the right position. It can lose the number of departures in which every fish was in the right position. The notebook gives two constructed logs proving the difference. The observed percentages come from the paper separately.

## A substitution to try

The [coupled substitution sketch](https://github.com/walnut-burgundy/reify/blob/0163a846e4b71d6495deb857447512001ced5197/docs/examples/coupled-substitution.idric) motivates two tests here. The notebook implements them locally.

* Switch from loaf volume per kilogram to crumb density. The object measured, units, data and statistical conclusion must change together.
* Switch from five fish to twenty. The source lacks individual tracking at twenty. The individual comparison must disappear. There are still group observations.

When adding an entry, keep the practical question, observations, assumptions, operation, result, limitation and specific source together. Let the mathematics emerge from the part that can actually be compared or transformed. If the nouns could be replaced without affecting anything in the argument, look for the detail that the replacement loses.

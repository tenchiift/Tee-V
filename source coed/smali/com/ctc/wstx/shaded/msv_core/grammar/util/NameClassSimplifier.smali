###### Class com.ctc.wstx.shaded.msv_core.grammar.util.NameClassSimplifier (com.ctc.wstx.shaded.msv_core.grammar.util.NameClassSimplifier)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassSimplifier;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static simplify(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 12

    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->calc(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "\u0000"

    if-eqz v3, :cond_49

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    if-eq v5, v4, :cond_2f

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Z

    move-result v5

    iget-object v6, v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    invoke-virtual {p0, v6, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-ne v5, v6, :cond_41

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_2f
    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    if-eq v5, v4, :cond_41

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Z

    move-result v5

    invoke-virtual {p0, v4, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-ne v5, v6, :cond_41

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_41
    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    if-eq v3, v4, :cond_d

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_49
    invoke-virtual {p0, v4, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_57

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v2, v4, v4}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_57
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_5d
    :goto_5d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v7, v2

    :goto_6e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    iget-object v9, v8, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_83

    goto :goto_6e

    :cond_83
    iget-object v9, v8, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    if-ne v9, v4, :cond_88

    goto :goto_6e

    :cond_88
    if-nez v7, :cond_90

    new-instance v7, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-direct {v7, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    goto :goto_6e

    :cond_90
    new-instance v9, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    new-instance v10, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    invoke-direct {v10, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    invoke-direct {v9, v7, v10}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v7, v9

    goto :goto_6e

    :cond_9c
    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-direct {v6, v5, v4}, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ba

    if-nez v7, :cond_af

    new-instance v7, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    invoke-direct {v7, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    goto :goto_ba

    :cond_af
    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;

    new-instance v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    invoke-direct {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v8, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v7, v6

    :cond_ba
    :goto_ba
    if-eqz v7, :cond_5d

    if-nez v3, :cond_c0

    move-object v3, v7

    goto :goto_5d

    :cond_c0
    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    invoke-direct {v5, v3, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v3, v5

    goto :goto_5d

    :cond_c7
    invoke-virtual {p0, v4, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d8

    if-nez v3, :cond_d2

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    goto :goto_d8

    :cond_d2
    new-instance p0, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v3, p0

    :cond_d8
    :goto_d8
    if-nez v3, :cond_dd

    sget-object p0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->NONE:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object p0

    :cond_dd
    return-object v3
.end method

###### Class jh.b0 (jh.b0)
.class public final Ljh/b0;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljh/j;Ljh/j;)V
    .registers 8

    new-instance v0, Ljh/j;

    iget-object v1, p1, Ljh/j;->b:Lng/j;

    invoke-direct {v0, p0, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljh/j;->n:Z

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iput-object v1, v0, Ljh/j;->c:Lfg/c;

    iget v1, p1, Ljh/j;->e:I

    iput v1, v0, Ljh/j;->e:I

    iget v1, p1, Ljh/j;->f:I

    iput v1, v0, Ljh/j;->f:I

    iget-object v1, p1, Ljh/j;->j:Ljava/lang/String;

    iput-object v1, v0, Ljh/j;->j:Ljava/lang/String;

    iget-object v1, p1, Ljh/j;->k:Ljava/lang/Integer;

    iput-object v1, v0, Ljh/j;->k:Ljava/lang/Integer;

    iget-object v1, p1, Ljh/j;->l:Ljava/lang/String;

    iput-object v1, v0, Ljh/j;->l:Ljava/lang/String;

    iget-object v1, p1, Ljh/j;->m:Ljava/lang/String;

    iput-object v1, v0, Ljh/j;->m:Ljava/lang/String;

    iget v1, p1, Ljh/j;->q:I

    iput v1, v0, Ljh/j;->q:I

    iget-object v1, p1, Ljh/j;->p:Ljava/util/HashMap;

    if-eqz v1, :cond_66

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    :cond_5c
    invoke-static {v2}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    goto :goto_67

    :cond_66
    const/4 v2, 0x0

    :goto_67
    iput-object v2, v0, Ljh/j;->p:Ljava/util/HashMap;

    iget-object p0, p0, Ljh/j;->d:Lag/y;

    invoke-virtual {p0, v0}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object p0, p1, Ljh/j;->d:Lag/y;

    invoke-virtual {p0}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_74
    move-object p1, p0

    check-cast p1, Lag/y$a;

    invoke-virtual {p1}, Lag/y$a;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_87

    invoke-virtual {p1}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljh/j;

    invoke-static {v0, p1}, Ljh/b0;->a(Ljh/j;Ljh/j;)V

    goto :goto_74

    :cond_87
    return-void
.end method

.method public static b(Ljava/util/List;)V
    .registers 6

    new-instance v0, Ljava/util/LinkedList;

    check-cast p0, Ljava/util/Collection;

    invoke-direct {v0, p0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_54

    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljh/j;

    iget-object v1, p0, Ljh/j;->d:Lag/y;

    invoke-virtual {v1}, Lag/y;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    iget-object v2, p0, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_50

    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Lag/y;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2e

    goto :goto_4c

    :cond_2e
    invoke-virtual {v1}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_32
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4c

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget-object v3, v3, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_32

    goto :goto_50

    :cond_4c
    :goto_4c
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, p0, Ljh/j;->o:Ljava/lang/Boolean;

    :cond_50
    :goto_50
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    goto :goto_7

    :cond_54
    return-void
.end method

.method public static c()Ljava/lang/String;
    .registers 4

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v1, "vod-series"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_3f

    const v0, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v2, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3a

    :cond_36
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_3a
    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_3f
    return-object v0
.end method

.method public static d()Ljava/lang/String;
    .registers 4

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v1, "vod-video"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_3f

    const v0, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v2, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3a

    :cond_36
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_3a
    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_3f
    return-object v0
.end method

.method public static e(Ljava/util/List;)V
    .registers 4

    new-instance v0, Ljava/util/LinkedList;

    check-cast p0, Ljava/util/Collection;

    invoke-direct {v0, p0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    const/4 p0, 0x0

    :goto_8
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f

    invoke-virtual {v0}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    add-int/lit8 v2, p0, 0x1

    iput p0, v1, Ljh/j;->r:I

    iget-object p0, v1, Ljh/j;->d:Lag/y;

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    move p0, v2

    goto :goto_8

    :cond_1f
    return-void
.end method

###### Class th.c (th.c)
.class public Lth/c;
.super Lth/o;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lth/o<",
        "Landroidx/recyclerview/widget/RecyclerView$d0;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final f:Landroid/app/Activity;

.field public g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lth/c$c;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p2}, Lth/o;-><init>(Lpc/a;)V

    iput-object p1, p0, Lth/c;->f:Landroid/app/Activity;

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lth/c;->g:Ljava/util/List;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const p2, 0x7f13032a

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lth/c;->h:Ljava/lang/String;

    return-void
.end method

.method public static g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;
    .registers 7

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    if-eqz p0, :cond_2f

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_29

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_29
    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_2f
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_40
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_68

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_68
    new-instance v2, Lng/i;

    const/16 v3, 0x644

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget-object v4, Lah/c;->d:Lah/c;

    invoke-direct {v2, v4, v1, v3}, Lng/i;-><init>(Lah/c;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {v2, v0}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_7c
    return-object p0
.end method

.method public static j(I)Ljava/util/ArrayList;
    .registers 3

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-virtual {v1, p0}, Lah/k;->e(I)Lah/b;

    move-result-object p0

    iget-object p0, p0, Lah/b;->a:Ljava/util/List;

    check-cast p0, Ljava/util/Collection;

    invoke-virtual {v0, p0}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Lsh/s1;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lsh/s1;-><init>(I)V

    invoke-static {p0, v0}, Lth/c;->g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public static k(Lth/c;Ljava/util/List;)V
    .registers 8

    iput-object p1, p0, Lth/c;->g:Ljava/util/List;

    new-instance v3, Lsh/x;

    iget-object v0, p0, Lth/c;->f:Landroid/app/Activity;

    invoke-direct {v3, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v0, Lkg/n0;

    const/4 v5, 0x3

    const/4 v4, 0x0

    move-object v2, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lkg/n0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static l(I)Ljava/util/List;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-virtual {v1, p0}, Lah/k;->e(I)Lah/b;

    move-result-object p0

    iget-object p0, p0, Lah/b;->d:Ljava/util/AbstractMap;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Lng/i;

    sget-object v4, Lah/c;->d:Lah/c;

    const/4 v5, 0x4

    invoke-direct {v3, v4, v2, v5}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v4, Llh/m;

    const/16 v5, 0x8

    invoke-direct {v4, v5}, Llh/m;-><init>(I)V

    invoke-static {v2, v4}, Lth/c;->g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v3, v2}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_41
    new-instance p0, Lth/c$h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, p0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static m(Ljava/util/ArrayList;)V
    .registers 10

    sget-object v0, Lah/k;->a:Lah/k;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lah/k;->e(I)Lah/b;

    move-result-object v0

    iget-object v2, v0, Lah/b;->e:Ljava/util/AbstractMap;

    iget-object v3, v0, Lah/b;->d:Ljava/util/AbstractMap;

    iget-object v4, v0, Lah/b;->c:Ljava/util/AbstractMap;

    iget-object v0, v0, Lah/b;->b:Ljava/util/AbstractMap;

    new-instance v5, Lng/i;

    sget-object v6, Lah/c;->q:Lah/c;

    const/4 v7, 0x0

    const/4 v8, 0x6

    invoke-direct {v5, v6, v7, v8}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v5, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v5, v1}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v1, v5

    if-ltz v1, :cond_2e

    new-instance v1, Lng/i;

    sget-object v5, Lah/c;->t:Lah/c;

    invoke-direct {v1, v5, v7, v8}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_45

    new-instance v1, Lng/i;

    sget-object v5, Lah/c;->e:Lah/c;

    invoke-direct {v1, v5, v7, v8}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v1, v0}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_45
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5c

    new-instance v0, Lng/i;

    sget-object v1, Lah/c;->h:Lah/c;

    invoke-direct {v0, v1, v7, v8}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v0, v1}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5c
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_73

    new-instance v0, Lng/i;

    sget-object v1, Lah/c;->k:Lah/c;

    invoke-direct {v0, v1, v7, v8}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v0, v1}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_73
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8a

    new-instance v0, Lng/i;

    sget-object v1, Lah/c;->n:Lah/c;

    invoke-direct {v0, v1, v7, v8}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v0, v1}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8a
    return-void
.end method

.method public static n(Ljava/util/ArrayList;)V
    .registers 9

    sget-object v0, Lah/k;->a:Lah/k;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lah/k;->e(I)Lah/b;

    move-result-object v0

    iget-object v1, v0, Lah/b;->e:Ljava/util/AbstractMap;

    iget-object v2, v0, Lah/b;->d:Ljava/util/AbstractMap;

    iget-object v3, v0, Lah/b;->c:Ljava/util/AbstractMap;

    iget-object v0, v0, Lah/b;->b:Ljava/util/AbstractMap;

    new-instance v4, Lng/i;

    sget-object v5, Lah/c;->r:Lah/c;

    const/4 v6, 0x0

    const/4 v7, 0x6

    invoke-direct {v4, v5, v6, v7}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v4, Lkg/g3;->P0:Lkg/g3;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v5, v4

    if-ltz v5, :cond_2f

    new-instance v4, Lng/i;

    sget-object v5, Lah/c;->u:Lah/c;

    invoke-direct {v4, v5, v6, v7}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2f
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_46

    new-instance v4, Lng/i;

    sget-object v5, Lah/c;->f:Lah/c;

    invoke-direct {v4, v5, v6, v7}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v4, v0}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_46
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5d

    new-instance v0, Lng/i;

    sget-object v4, Lah/c;->i:Lah/c;

    invoke-direct {v0, v4, v6, v7}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-virtual {v0, v3}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5d
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_74

    new-instance v0, Lng/i;

    sget-object v3, Lah/c;->l:Lah/c;

    invoke-direct {v0, v3, v6, v7}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {v0, v2}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_74
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8b

    new-instance v0, Lng/i;

    sget-object v2, Lah/c;->o:Lah/c;

    invoke-direct {v0, v2, v6, v7}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {v0, v1}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8b
    return-void
.end method

.method public static o(I)Ljava/util/List;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-virtual {v1, p0}, Lah/k;->e(I)Lah/b;

    move-result-object p0

    iget-object p0, p0, Lah/b;->b:Ljava/util/AbstractMap;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Lng/i;

    sget-object v4, Lah/c;->d:Lah/c;

    const/4 v5, 0x4

    invoke-direct {v3, v4, v2, v5}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v4, Lsh/h1;

    invoke-direct {v4, v5}, Lsh/h1;-><init>(I)V

    invoke-static {v2, v4}, Lth/c;->g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v3, v2}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_3f
    new-instance p0, Lth/c$i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, p0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static p(I)Ljava/util/List;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-virtual {v1, p0}, Lah/k;->e(I)Lah/b;

    move-result-object p0

    iget-object p0, p0, Lah/b;->e:Ljava/util/AbstractMap;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Lng/i;

    sget-object v4, Lah/c;->d:Lah/c;

    const/4 v5, 0x4

    invoke-direct {v3, v4, v2, v5}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v4, Log/q;

    const/4 v5, 0x6

    invoke-direct {v4, v5}, Log/q;-><init>(I)V

    invoke-static {v2, v4}, Lth/c;->g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v3, v2}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_40
    new-instance p0, Lth/c$j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, p0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static q(I)Ljava/util/ArrayList;
    .registers 8

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    sget-object v1, Lah/k;->a:Lah/k;

    sget-object v2, Lng/b;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v5, Lah/i;

    invoke-direct {v5, p0, v0}, Lah/i;-><init>(ILjava/util/TreeSet;)V

    const/16 v6, 0xe

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lah/k;->d(Lah/k;Ljava/util/List;Lpc/l;ZLpc/l;I)V

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Log/t;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Log/t;-><init>(I)V

    invoke-static {p0, v0}, Lth/c;->g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public static s(I)Ljava/util/List;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-virtual {v1, p0}, Lah/k;->e(I)Lah/b;

    move-result-object p0

    iget-object p0, p0, Lah/b;->c:Ljava/util/AbstractMap;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Lng/i;

    sget-object v4, Lah/c;->d:Lah/c;

    const/4 v5, 0x4

    invoke-direct {v3, v4, v2, v5}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v4, Loh/v3;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Loh/v3;-><init>(I)V

    invoke-static {v2, v4}, Lth/c;->g(Ljava/util/List;Lpc/l;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v3, v2}, Lng/i;->q(Ljava/util/Collection;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_40
    new-instance p0, Lth/c$k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, p0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a()V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lth/c$d;

    invoke-direct {v2, p0}, Lth/c$d;-><init>(Lth/c;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_23

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_23
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final b(Ljava/lang/Object;)Z
    .registers 5

    instance-of v0, p1, Lng/h;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    :cond_6
    instance-of v0, p1, Lng/i;

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    check-cast p1, Lng/i;

    iget-object p1, p1, Lng/i;->k:Ljava/util/HashSet;

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/util/HashSet;->size()I

    move-result p1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    if-lez p1, :cond_1a

    return v1

    :cond_1a
    return v2
.end method

.method public final c()Lmh/s;
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    new-instance v0, Lmh/s;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmh/s;-><init>(I)V

    new-instance v1, Log/y;

    const/16 v2, 0x8

    invoke-direct {v1, v2}, Log/y;-><init>(I)V

    new-instance v2, Lth/c$e;

    invoke-direct {v2, p0, v1}, Lth/c$e;-><init>(Lth/c;Log/y;)V

    new-instance v1, Lmh/s$a;

    const-class v3, Lng/h;

    invoke-direct {v1, v3, v2}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    iget-object v2, v0, Lmh/s;->j:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Loh/r1;

    const/4 v3, 0x5

    invoke-direct {v1, v3}, Loh/r1;-><init>(I)V

    new-instance v3, Lth/c$f;

    invoke-direct {v3, p0, v1}, Lth/c$f;-><init>(Lth/c;Loh/r1;)V

    new-instance v1, Lmh/s$a;

    const-class v4, Lng/i;

    invoke-direct {v1, v4, v3}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Log/z;

    const/4 v3, 0x7

    invoke-direct {v1, v3}, Log/z;-><init>(I)V

    new-instance v3, Lth/c$g;

    invoke-direct {v3, p0, v1}, Lth/c$g;-><init>(Lth/c;Log/z;)V

    new-instance v1, Lmh/s$a;

    const/4 v4, 0x0

    invoke-direct {v1, v4, v3}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public final d()V
    .registers 10

    iget-object v0, p0, Lth/c;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lth/o;->e:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    iget-object v0, p0, Lth/o;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void

    :cond_13
    iget-object v0, p0, Lth/c;->g:Ljava/util/List;

    invoke-static {v0}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lth/c$c;

    iget-object v1, p0, Lth/c;->g:Ljava/util/List;

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ldc/s;->X(ILjava/util/List;)Ljava/util/List;

    move-result-object v4

    iget-object v1, v0, Lth/c$c;->a:Lng/c;

    if-nez v1, :cond_28

    iget-object v1, v0, Lth/c$c;->b:Lng/e;

    :cond_28
    move-object v7, v1

    iput-object v4, p0, Lth/c;->g:Ljava/util/List;

    new-instance v6, Lsh/x;

    iget-object v0, p0, Lth/c;->f:Landroid/app/Activity;

    invoke-direct {v6, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v3, Lkg/n0;

    const/4 v8, 0x3

    move-object v5, p0

    invoke-direct/range {v3 .. v8}, Lkg/n0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public final e(Ljava/lang/Object;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lng/i;

    iget-object v3, v0, Lth/c;->f:Landroid/app/Activity;

    const/4 v4, 0x0

    if-eqz v2, :cond_5d

    check-cast v1, Lng/i;

    iget-object v1, v1, Lng/i;->i:Lah/c;

    sget-object v2, Lah/c;->x:Lah/c;

    if-ne v1, v2, :cond_7a

    new-instance v5, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300be

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x6

    invoke-direct {v5, v1, v4, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f13006a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v1, 0x55

    invoke-direct {v11, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lag/d;

    const/16 v2, 0x13

    invoke-direct {v1, v2}, Lag/d;-><init>(I)V

    const v22, 0xffde

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v5, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_5d
    instance-of v2, v1, Lng/c;

    if-eqz v2, :cond_69

    check-cast v1, Lng/c;

    const/16 v2, 0xc

    invoke-static {v1, v3, v4, v2}, Loh/u;->c(Lng/c;Landroid/app/Activity;Lpc/a;I)V

    return-void

    :cond_69
    instance-of v2, v1, Lng/e;

    if-eqz v2, :cond_7a

    move-object v3, v1

    check-cast v3, Lng/e;

    const/4 v7, 0x0

    const/16 v8, 0x1c

    iget-object v4, v0, Lth/c;->f:Landroid/app/Activity;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    :cond_7a
    return-void
.end method

.method public final h(Ljava/lang/Object;)V
    .registers 6

    instance-of v0, p1, Lng/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lth/c;->g:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    new-instance v2, Lth/c$c;

    check-cast p1, Lng/c;

    const/4 v3, 0x2

    invoke-direct {v2, v3, p1, v1}, Lth/c$c;-><init>(ILng/c;Lng/e;)V

    invoke-static {v0, v2}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {p0, p1}, Lth/c;->k(Lth/c;Ljava/util/List;)V

    return-void

    :cond_19
    instance-of v0, p1, Lng/e;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lth/c;->g:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    new-instance v2, Lth/c$c;

    check-cast p1, Lng/e;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1, p1}, Lth/c$c;-><init>(ILng/c;Lng/e;)V

    invoke-static {v0, v2}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {p0, p1}, Lth/c;->k(Lth/c;Ljava/util/List;)V

    return-void

    :cond_31
    instance-of v0, p1, Lng/h;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lth/o;->c:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3a
    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lth/c;->h:Ljava/lang/String;

    return-object v0
.end method

.method public r(Ljava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    sget v0, Ljg/a;->b:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    const/4 v2, 0x6

    if-ne v0, v1, :cond_51

    new-instance v0, Lng/i;

    sget-object v1, Lah/c;->a:Lah/c;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lng/i;

    sget-object v1, Lah/c;->b:Lah/c;

    invoke-direct {v0, v1, v3, v2}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lng/i;

    sget-object v1, Lah/c;->c:Lah/c;

    invoke-direct {v0, v1, v3, v2}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    const/4 v1, 0x1

    if-nez v0, :cond_3e

    sget-object v0, Lkg/g3;->C3:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v0, v4

    if-ltz v0, :cond_3e

    new-instance v0, Lng/i;

    sget-object v4, Lah/c;->w:Lah/c;

    invoke-direct {v0, v4, v3, v2}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3e
    sget-object v0, Lkg/g3;->f3:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    if-ltz v1, :cond_51

    new-instance v0, Lng/i;

    sget-object v1, Lah/c;->x:Lah/c;

    invoke-direct {v0, v1, v3, v2}, Lng/i;-><init>(Lah/c;Ljava/lang/String;I)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_51
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-static {v0, v2}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

###### Class th.c.a (th.c$a)
.class public final Lth/c$a;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0aea

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lth/c$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0ae4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/c$a;->c:Landroid/widget/TextView;

    const v0, 0x7f0a0afe

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/c$a;->d:Landroid/widget/TextView;

    const v0, 0x7f0a0afb

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lth/c$a;->e:Landroid/widget/TextView;

    return-void
.end method

###### Class th.c.b (th.c$b)
.class public final Lth/c$b;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/widget/TextView;

.field public final f:Landroid/widget/TextView;

.field public final g:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0aea

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lth/c$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0afe

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/c$b;->c:Landroid/widget/TextView;

    const v0, 0x7f0a0afb

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/c$b;->d:Landroid/widget/TextView;

    const v0, 0x7f0a0afd

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/c$b;->e:Landroid/widget/TextView;

    const v0, 0x7f0a0ae2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lth/c$b;->f:Landroid/widget/TextView;

    const v0, 0x7f0a0a8a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lth/c$b;->g:Landroid/view/View;

    return-void
.end method

###### Class th.c.C0367c (th.c$c)
.class public final Lth/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Lng/c;

.field public final b:Lng/e;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v1, v0, v0}, Lth/c$c;-><init>(ILng/c;Lng/e;)V

    return-void
.end method

.method public constructor <init>(ILng/c;Lng/e;)V
    .registers 6

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_b

    move-object p3, v1

    :cond_b
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lth/c$c;->a:Lng/c;

    iput-object p3, p0, Lth/c$c;->b:Lng/e;

    return-void
.end method

###### Class th.c.d (th.c$d)
.class public final Lth/c$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lth/c;


# direct methods
.method public constructor <init>(Lth/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/c$d;->a:Lth/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lth/c$d;->a:Lth/c;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Lth/o;->b:Lpc/q;

    invoke-virtual {v0}, Lth/c;->i()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ldc/u;->a:Ldc/u;

    invoke-interface {v2, v3, v4, v1}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0, v4}, Lth/c;->k(Lth/c;Ljava/util/List;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class th.c.e (th.c$e)
.class public final Lth/c$e;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lth/c$b;",
        "Lng/h;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lth/c;


# direct methods
.method public constructor <init>(Lth/c;Log/y;)V
    .registers 3

    iput-object p1, p0, Lth/c$e;->c:Lth/c;

    const p1, 0x7f0d006e

    invoke-direct {p0, p1, p2}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 14

    check-cast p1, Lth/c$b;

    check-cast p2, Lng/h;

    iget-object v0, p1, Lth/c$b;->c:Landroid/widget/TextView;

    invoke-virtual {p2}, Lng/h;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p2, Lng/h;->h:I

    const-string v1, " \u2014 "

    const-string v2, "."

    const-string v3, " "

    const v4, 0x7f13005d

    const/4 v5, 0x0

    if-eqz v0, :cond_4d

    iget v6, p2, Lng/h;->i:I

    if-eqz v6, :cond_4d

    iget-object v6, p2, Lng/h;->j:Ljava/lang/String;

    if-eqz v6, :cond_4d

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget v4, p2, Lng/h;->h:I

    iget v6, p2, Lng/h;->i:I

    iget-object v7, p2, Lng/h;->j:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {v8, v1, v7}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_d0

    :cond_4d
    if-eqz v0, :cond_7a

    iget v0, p2, Lng/h;->i:I

    if-eqz v0, :cond_7a

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget v1, p2, Lng/h;->h:I

    iget v4, p2, Lng/h;->i:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d0

    :cond_7a
    iget v0, p2, Lng/h;->i:I

    if-eqz v0, :cond_a9

    iget-object v2, p2, Lng/h;->j:Ljava/lang/String;

    if-eqz v2, :cond_a9

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget v2, p2, Lng/h;->i:I

    iget-object v4, p2, Lng/h;->j:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d0

    :cond_a9
    if-eqz v0, :cond_ca

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget v1, p2, Lng/h;->i:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d0

    :cond_ca
    iget-object v0, p2, Lng/h;->j:Ljava/lang/String;

    if-eqz v0, :cond_cf

    goto :goto_d0

    :cond_cf
    move-object v0, v5

    :goto_d0
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lth/c$b;->d:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p1, Lth/c$b;->d:Landroid/widget/TextView;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_e2

    const/4 v0, 0x0

    goto :goto_e4

    :cond_e2
    const/16 v0, 0x8

    :goto_e4
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lth/c$b;->e:Landroid/widget/TextView;

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v6

    invoke-static {v6, v7}, Lvh/j1;->n(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v6

    sget-boolean v4, Lvh/j1;->a:Z

    invoke-static {v6, v7, v4}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lth/c$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lth/c$b;->f:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, p2, Lng/h;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v0

    if-eqz v0, :cond_143

    iget-object v1, p1, Lth/c$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v1, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    iget-object v1, p1, Lth/c$b;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p1, Lth/c$b;->f:Landroid/widget/TextView;

    invoke-virtual {v0}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lth/c$b;->f:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_143
    invoke-virtual {p2}, Lng/h;->A()Lfg/c;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v5, v0, v1}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_153

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_154

    :cond_153
    const/4 v0, 0x0

    :goto_154
    iget-object v4, p1, Lth/c$b;->g:Landroid/view/View;

    int-to-double v5, v0

    invoke-virtual {p2}, Lng/h;->q()I

    move-result v0

    int-to-double v7, v0

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    mul-double v7, v7, v9

    cmpl-double v0, v5, v7

    if-ltz v0, :cond_168

    const/4 v2, 0x0

    :cond_168
    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v2, p0, Lth/c$e;->c:Lth/c;

    new-instance v3, Loh/c4;

    const/4 v4, 0x3

    invoke-direct {v3, v4, v2, p2}, Loh/c4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v0, p0, Lth/c$e;->c:Lth/c;

    new-instance v2, Lsh/k4;

    invoke-direct {v2, v0, p2, v1}, Lsh/k4;-><init>(Ljava/lang/Object;Ljava/lang/Comparable;I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

###### Class th.c.f (th.c$f)
.class public final Lth/c$f;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lth/c$a;",
        "Lng/i;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lth/c;


# direct methods
.method public constructor <init>(Lth/c;Loh/r1;)V
    .registers 3

    iput-object p1, p0, Lth/c$f;->c:Lth/c;

    const p1, 0x7f0d006b

    invoke-direct {p0, p1, p2}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Lth/c$a;

    check-cast p2, Lng/i;

    iget-object v0, p2, Lng/i;->m:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_17

    iget-object v0, p2, Lng/c;->a:Log/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, v0, Log/i;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_17
    instance-of v1, v0, Lgg/a;

    if-eqz v1, :cond_25

    iget-object v1, p1, Lth/c$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    check-cast v0, Lgg/a;

    iget v0, v0, Lgg/a;->a:I

    invoke-virtual {v1, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->d(I)V

    goto :goto_34

    :cond_25
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_34

    iget-object v1, p1, Lth/c$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    :cond_34
    :goto_34
    iget-object v0, p1, Lth/c$a;->d:Landroid/widget/TextView;

    iget-object v1, p1, Lth/c$a;->c:Landroid/widget/TextView;

    iget-object v2, p2, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p2, Lng/i;->k:Ljava/util/HashSet;

    const/4 v2, 0x0

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    goto :goto_48

    :cond_47
    const/4 v0, 0x0

    :goto_48
    if-lez v0, :cond_4c

    const/4 v0, 0x0

    goto :goto_4e

    :cond_4c
    const/16 v0, 0x8

    :goto_4e
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, p2, Lng/i;->k:Ljava/util/HashSet;

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v2

    :cond_5b
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lvh/m1;->e(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lth/c$a;->e:Landroid/widget/TextView;

    if-eqz v0, :cond_75

    iget-object v1, p2, Lng/i;->l:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_75
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Lsh/h0;

    const/4 v2, 0x1

    iget-object v3, p0, Lth/c$f;->c:Lth/c;

    invoke-direct {v1, v2, v3, p2}, Lsh/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Lsh/r3;

    invoke-direct {v0, v2, v3, p2}, Lsh/r3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

###### Class th.c.g (th.c$g)
.class public final Lth/c$g;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Lth/c$a;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Lth/c;


# direct methods
.method public constructor <init>(Lth/c;Log/z;)V
    .registers 3

    iput-object p1, p0, Lth/c$g;->c:Lth/c;

    const p1, 0x7f0d006d

    invoke-direct {p0, p1, p2}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Lth/c$a;

    instance-of v0, p2, Lng/c;

    const/16 v1, 0x8

    if-eqz v0, :cond_30

    move-object v0, p2

    check-cast v0, Lng/c;

    iget-object v2, v0, Lng/c;->d:Ljava/lang/String;

    if-eqz v2, :cond_15

    iget-object v3, p1, Lth/c$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v3, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b(Ljava/lang/String;)V

    goto :goto_23

    :cond_15
    iget-object v2, v0, Lng/c;->a:Log/i;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p1, Lth/c$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iget-object v3, v0, Lng/c;->a:Log/i;

    iget v3, v3, Log/i;->b:I

    invoke-virtual {v2, v3}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    :goto_23
    iget-object v2, p1, Lth/c$a;->d:Landroid/widget/TextView;

    iget-object v0, v0, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lth/c$a;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4a

    :cond_30
    instance-of v0, p2, Lng/e;

    if-eqz v0, :cond_4a

    iget-object v0, p1, Lth/c$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-object v2, p2

    check-cast v2, Lng/e;

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    iget-object v0, p1, Lth/c$a;->d:Landroid/widget/TextView;

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lth/c$a;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_4a
    :goto_4a
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Lth/d;

    iget-object v2, p0, Lth/c$g;->c:Lth/c;

    invoke-direct {v1, p2, v2}, Lth/d;-><init>(Ljava/lang/Object;Lth/c;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Lth/e;

    invoke-direct {v0, p2, v2}, Lth/e;-><init>(Ljava/lang/Object;Lth/c;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

###### Class th.d (th.d)
.class public final synthetic Lth/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lth/c;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lth/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/d;->a:Ljava/lang/Object;

    iput-object p2, p0, Lth/d;->b:Lth/c;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lth/d;->a:Ljava/lang/Object;

    if-eqz p1, :cond_9

    iget-object v0, p0, Lth/d;->b:Lth/c;

    invoke-virtual {v0, p1}, Lth/c;->h(Ljava/lang/Object;)V

    :cond_9
    return-void
.end method

###### Class th.e (th.e)
.class public final synthetic Lth/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lth/c;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lth/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/e;->a:Ljava/lang/Object;

    iput-object p2, p0, Lth/e;->b:Lth/c;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 3

    iget-object p1, p0, Lth/e;->a:Ljava/lang/Object;

    if-eqz p1, :cond_9

    iget-object v0, p0, Lth/e;->b:Lth/c;

    invoke-virtual {v0, p1}, Lth/c;->e(Ljava/lang/Object;)V

    :cond_9
    const/4 p1, 0x1

    return p1
.end method

###### Class th.c.h (th.c$h)
.class public final Lth/c$h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lng/i;

    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    check-cast p2, Lng/i;

    iget-object p2, p2, Lng/c;->b:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class th.c.i (th.c$i)
.class public final Lth/c$i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lng/i;

    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    check-cast p2, Lng/i;

    iget-object p2, p2, Lng/c;->b:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class th.c.j (th.c$j)
.class public final Lth/c$j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lng/i;

    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    check-cast p2, Lng/i;

    iget-object p2, p2, Lng/c;->b:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class th.c.k (th.c$k)
.class public final Lth/c$k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lng/i;

    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    check-cast p2, Lng/i;

    iget-object p2, p2, Lng/c;->b:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

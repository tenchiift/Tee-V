###### Class hh.b (hh.b)
.class public final Lhh/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/r1;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lah/r1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lhh/b;->a:Lcc/n;

    return-void
.end method

.method public static a(Ljava/util/List;)Ljava/util/List;
    .registers 13

    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_163

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_163

    :cond_d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sget-object v1, Lhh/b;->a:Lcc/n;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/16 v3, 0x2c

    const/16 v4, 0x2f

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v0, v5, :cond_71

    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_2a

    goto :goto_42

    :cond_2a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    const-wide v8, 0x1d6200000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x1d7200000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_42
    invoke-static {v0, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    if-nez v7, :cond_71

    invoke-static {v0, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    if-nez v7, :cond_71

    invoke-static {}, Lvh/z;->c()Z

    move-result p0

    if-nez p0, :cond_59

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_59
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    if-eqz p0, :cond_6c

    invoke-static {p0}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_6c
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_71
    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v0, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_80
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_af

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_93

    goto :goto_ab

    :cond_93
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    const-wide v9, 0x1d8300000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x1d9300000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_ab
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_80

    :cond_af
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v7, 0x0

    :cond_b9
    :goto_b9
    if-ge v7, v2, :cond_100

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Ljava/lang/String;

    invoke-static {v8, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v9

    if-eqz v9, :cond_e1

    invoke-virtual {p0, v8}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    new-array v9, v5, [C

    aput-char v4, v9, v6

    invoke-static {v8, v9}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object v9

    new-instance v10, Lah/s1;

    const/4 v11, 0x4

    invoke-direct {v10, v11}, Lah/s1;-><init>(I)V

    invoke-static {v9, v10}, Lwc/q;->D(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v9

    invoke-static {p0, v9}, Ldc/p;->Q(Ljava/util/HashSet;Lwc/f;)V

    :cond_e1
    invoke-static {v8, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v9

    if-eqz v9, :cond_b9

    invoke-virtual {p0, v8}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    new-array v9, v5, [C

    aput-char v3, v9, v6

    invoke-static {v8, v9}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object v8

    new-instance v9, Lah/t1;

    const/4 v10, 0x3

    invoke-direct {v9, v10}, Lah/t1;-><init>(I)V

    invoke-static {v8, v9}, Lwc/q;->D(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v8

    invoke-static {p0, v8}, Ldc/p;->Q(Ljava/util/HashSet;Lwc/f;)V

    goto :goto_b9

    :cond_100
    invoke-static {}, Lvh/z;->c()Z

    move-result v0

    if-eqz v0, :cond_157

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_113
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_132

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_113

    :cond_132
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_136
    :goto_136
    if-ge v6, v1, :cond_157

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v6, v6, 0x1

    check-cast v2, Lcc/j;

    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, [Ljava/lang/String;

    if-eqz v2, :cond_136

    invoke-virtual {p0, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {p0, v2}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    goto :goto_136

    :cond_157
    invoke-virtual {p0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15e

    goto :goto_163

    :cond_15e
    invoke-static {p0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_163
    :goto_163
    const/4 p0, 0x0

    return-object p0
.end method

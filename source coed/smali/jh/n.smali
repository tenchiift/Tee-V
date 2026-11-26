###### Class jh.n (jh.n)
.class public final Ljh/n;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/io/BufferedReader;


# direct methods
.method public constructor <init>(Ljava/io/BufferedReader;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/n;->a:Ljava/io/BufferedReader;

    return-void
.end method

.method public static a(Ljh/j;Ljh/j;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Ljh/j;->d:Lag/y;

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iget v2, v1, Lfg/c;->j:I

    if-gtz v2, :cond_15

    iget v1, v1, Lfg/c;->k:I

    if-gtz v1, :cond_15

    if-eqz p2, :cond_f

    goto :goto_15

    :cond_f
    iput-object p0, p1, Ljh/j;->a:Ljh/j;

    invoke-virtual {v0, p1}, Lag/y;->add(Ljava/lang/Object;)Z

    return-void

    :cond_15
    :goto_15
    const/4 v1, 0x0

    if-eqz p2, :cond_51

    invoke-virtual {v0}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1c
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljh/j;

    iget-object v4, v4, Ljh/j;->m:Ljava/lang/String;

    invoke-static {v4, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    move-object v1, v3

    :cond_35
    check-cast v1, Ljh/j;

    if-nez v1, :cond_89

    new-instance v1, Ljh/j;

    sget-object v2, Lng/j;->f:Lng/j;

    invoke-direct {v1, p0, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    if-nez p3, :cond_47

    iget-object p0, p1, Ljh/j;->c:Lfg/c;

    iget-object p0, p0, Lfg/c;->a:Ljava/lang/String;

    goto :goto_48

    :cond_47
    move-object p0, p3

    :goto_48
    invoke-virtual {v1, p0}, Ljh/j;->k(Ljava/lang/String;)V

    iput-object p2, v1, Ljh/j;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_89

    :cond_51
    invoke-virtual {v0}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_55
    move-object v2, p2

    check-cast v2, Lag/y$a;

    invoke-virtual {v2}, Lag/y$a;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_74

    invoke-virtual {v2}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljh/j;

    iget-object v3, v3, Ljh/j;->c:Lfg/c;

    iget-object v3, v3, Lfg/c;->a:Ljava/lang/String;

    iget-object v4, p1, Ljh/j;->c:Lfg/c;

    iget-object v4, v4, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_55

    move-object v1, v2

    :cond_74
    check-cast v1, Ljh/j;

    if-nez v1, :cond_89

    new-instance v1, Ljh/j;

    sget-object p2, Lng/j;->f:Lng/j;

    invoke-direct {v1, p0, p2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object p0, p1, Ljh/j;->c:Lfg/c;

    iget-object p0, p0, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_89
    :goto_89
    if-eqz p3, :cond_98

    iget-object p0, v1, Ljh/j;->c:Lfg/c;

    iget-object p0, p0, Lfg/c;->a:Ljava/lang/String;

    invoke-static {p0, p3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_98

    invoke-virtual {v1, p3}, Ljh/j;->k(Ljava/lang/String;)V

    :cond_98
    iput-object v1, p1, Ljh/j;->a:Ljh/j;

    iget-object p0, v1, Ljh/j;->d:Lag/y;

    invoke-virtual {p0, p1}, Lag/y;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final b()Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljh/j;

    sget-object v1, Lng/j;->f:Lng/j;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v1, Lfh/g;->a:Lcc/n;

    new-instance v1, Lfh/h;

    iget-object v3, p0, Ljh/n;->a:Ljava/io/BufferedReader;

    invoke-direct {v1, v3, v2}, Lfh/h;-><init>(Ljava/io/BufferedReader;Lgc/d;)V

    new-instance v3, Lfh/g;

    new-instance v3, Ljava/util/EnumMap;

    const-class v4, Lfh/g$b;

    invoke-direct {v3, v4}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    new-instance v4, Lfh/j;

    invoke-direct {v4}, Lfh/j;-><init>()V

    invoke-static {v1}, Lag/w;->i(Lpc/p;)Lwc/i;

    move-result-object v1

    move-object v5, v2

    :cond_24
    :goto_24
    invoke-virtual {v1}, Lwc/i;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1a2

    invoke-virtual {v1}, Lwc/i;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_24

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x23

    if-ne v8, v9, :cond_43

    invoke-static {v6, v3}, Lfh/g;->a(Ljava/lang/String;Ljava/util/EnumMap;)V

    goto :goto_24

    :cond_43
    sget-object v8, Lvg/z;->a:Ljava/util/List;

    check-cast v8, Ljava/lang/Iterable;

    instance-of v9, v8, Ljava/util/Collection;

    if-eqz v9, :cond_55

    move-object v9, v8

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_55

    goto :goto_24

    :cond_55
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_59
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_24

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v6, v9, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_59

    sget-object v8, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {v3, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_24

    invoke-static {v9}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7c

    goto :goto_24

    :cond_7c
    sget-object v9, Lfh/g$b;->u:Lfh/g$b;

    invoke-virtual {v3, v9}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const-string v10, "playlist"

    invoke-virtual {v10, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_99

    sget-object v9, Lfh/g$b;->w:Lfh/g$b;

    invoke-virtual {v3, v9}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_97

    goto :goto_99

    :cond_97
    const/4 v9, 0x0

    goto :goto_9a

    :cond_99
    :goto_99
    const/4 v9, 0x1

    :goto_9a
    new-instance v10, Ljh/j;

    if-eqz v9, :cond_a1

    sget-object v11, Lng/j;->f:Lng/j;

    goto :goto_a3

    :cond_a1
    sget-object v11, Lng/j;->g:Lng/j;

    :goto_a3
    invoke-direct {v10, v2, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v3, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v8, v10, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4, v8, v7}, Lfh/j;->c(Lfg/c;I)V

    sget-object v7, Lfh/g$b;->m:Lfh/g$b;

    invoke-virtual {v3, v7}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_ce

    iget-object v8, v10, Ljh/j;->c:Lfg/c;

    iput-object v7, v8, Lfg/c;->p:Ljava/lang/String;

    :cond_ce
    if-eqz v9, :cond_e0

    sget-object v7, Lng/j;->d:Lng/j;

    iput-object v7, v10, Ljh/j;->b:Lng/j;

    invoke-static {v6}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Ljh/j;->l:Ljava/lang/String;

    goto/16 :goto_19d

    :cond_e0
    invoke-static {v6}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v10, Ljh/j;->j:Ljava/lang/String;

    sget-object v6, Lfh/g$b;->Q:Lfh/g$b;

    invoke-virtual {v3, v6}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/16 v7, 0xa

    if-eqz v6, :cond_104

    invoke-static {v7, v6}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_104

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget-object v8, v10, Ljh/j;->c:Lfg/c;

    iput v6, v8, Lfg/c;->j:I

    :cond_104
    sget-object v6, Lfh/g$b;->R:Lfh/g$b;

    invoke-virtual {v3, v6}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_11c

    invoke-static {v7, v6}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_11c

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget-object v7, v10, Ljh/j;->c:Lfg/c;

    iput v6, v7, Lfg/c;->k:I

    :cond_11c
    sget-object v6, Lfh/g$b;->W:Ljc/a;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_122
    :goto_122
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_140

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfh/g$b;

    iget-object v8, v7, Lfh/g$b;->c:Ljava/lang/String;

    if-eqz v8, :cond_122

    invoke-virtual {v3, v7}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_122

    iget-object v7, v7, Lfh/g$b;->c:Ljava/lang/String;

    invoke-virtual {v10, v7, v8}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_122

    :cond_140
    sget-object v6, Lfh/g$b;->S:Lfh/g$b;

    invoke-virtual {v3, v6}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_14e

    iget-object v7, v10, Ljh/j;->c:Lfg/c;

    iput-object v6, v7, Lfg/c;->s:Ljava/lang/String;

    :cond_14e
    sget-object v6, Lfh/g$b;->T:Lfh/g$b;

    invoke-virtual {v3, v6}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_15c

    iget-object v7, v10, Ljh/j;->c:Lfg/c;

    iput-object v6, v7, Lfg/c;->t:Ljava/lang/String;

    :cond_15c
    sget-object v6, Lfh/g$b;->O:Lfh/g$b;

    invoke-virtual {v3, v6}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    sget-object v7, Lfh/g$b;->P:Lfh/g$b;

    invoke-virtual {v3, v7}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    sget-object v8, Lfh/g$b;->g:Lfh/g$b;

    invoke-virtual {v3, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_19a

    if-nez v5, :cond_17b

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    :cond_17b
    invoke-virtual {v3, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljh/j;

    if-nez v9, :cond_196

    new-instance v9, Ljh/j;

    sget-object v11, Lng/j;->f:Lng/j;

    invoke-direct {v9, v2, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v9, v8}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-interface {v5, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_196
    invoke-static {v9, v10, v6, v7}, Ljh/n;->a(Ljh/j;Ljh/j;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_19d

    :cond_19a
    invoke-static {v0, v10, v6, v7}, Ljh/n;->a(Ljh/j;Ljh/j;Ljava/lang/String;Ljava/lang/String;)V

    :goto_19d
    invoke-virtual {v3}, Ljava/util/EnumMap;->clear()V

    goto/16 :goto_24

    :cond_1a2
    if-eqz v5, :cond_1aa

    invoke-virtual {v5}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    if-nez v1, :cond_1ac

    :cond_1aa
    sget-object v1, Ldc/u;->a:Ldc/u;

    :cond_1ac
    iget-object v2, v0, Ljh/j;->d:Lag/y;

    invoke-virtual {v2, v1}, Lag/y;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b5
    move-object v3, v1

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1cb

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget v4, v0, Ljh/j;->e:I

    iput v4, v3, Ljh/j;->e:I

    iput-object v0, v3, Ljh/j;->a:Ljh/j;

    goto :goto_1b5

    :cond_1cb
    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

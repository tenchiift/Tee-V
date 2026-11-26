###### Class ah.v0 (ah.v0)
.class public final Lah/v0;
.super Lah/p;


# direct methods
.method public static e(Ljava/util/List;Ljava/lang/Integer;)V
    .registers 7

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v2

    iget-object v3, v2, Lah/m1;->m:Ljava/lang/Integer;

    if-eqz v3, :cond_24

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_25

    :cond_24
    const/4 v3, 0x0

    :goto_25
    if-nez p1, :cond_28

    goto :goto_2e

    :cond_28
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v3, v4, :cond_b

    :goto_2e
    if-nez p1, :cond_31

    goto :goto_39

    :cond_31
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_39

    const/4 v4, 0x0

    goto :goto_3a

    :cond_39
    :goto_39
    move-object v4, p1

    :goto_3a
    iput-object v4, v2, Lah/m1;->m:Ljava/lang/Integer;

    sget-object v2, Lcc/r;->a:Lcc/r;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lag/g0;->c:Lcc/n;

    iget-object v2, v2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v2}, Lah/v1$a;->a()V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    :cond_57
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_66

    new-instance p0, Lah/v;

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0, p1}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0}, Lag/g0;->d(Lpc/a;)V

    :cond_66
    return-void
.end method

.method public static f(JLng/e;)Lfg/c;
    .registers 4

    if-eqz p2, :cond_11

    const-string v0, "ext"

    invoke-virtual {p2, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    goto :goto_11

    :cond_b
    const/4 v0, 0x0

    invoke-static {p2, p0, p1, v0}, Lah/v0;->m(Lng/e;JZ)Lfg/c;

    move-result-object p0

    return-object p0

    :cond_11
    :goto_11
    const/4 p0, 0x0

    return-object p0
.end method

.method public static g(Lng/e;JZ)Lfg/c;
    .registers 5

    if-eqz p0, :cond_10

    const-string v0, "ext"

    invoke-virtual {p0, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    goto :goto_10

    :cond_b
    invoke-static {p0, p1, p2, p3}, Lah/v0;->m(Lng/e;JZ)Lfg/c;

    move-result-object p0

    return-object p0

    :cond_10
    :goto_10
    const/4 p0, 0x0

    return-object p0
.end method

.method public static i()Lah/v0$a;
    .registers 8

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "92"

    invoke-static {v0}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_4f

    :cond_17
    const/4 v1, 0x1

    :try_start_18
    new-array v1, v1, [C

    const/4 v2, 0x0

    const/16 v3, 0x2f

    aput-char v3, v1, v2

    const/4 v3, 0x6

    invoke-static {v0, v1, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x3

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v3, Lah/v0$a;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v4, v0

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    invoke-direct {v3, v1, v4, v5, v2}, Lah/v0$a;-><init>(IJI)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_4e} :catch_4f

    return-object v3

    :catch_4f
    :goto_4f
    const/4 v0, 0x0

    return-object v0
.end method

.method public static j(Lah/v0;Lng/e;JJIZI)Ljava/util/List;
    .registers 20

    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_8

    const v0, 0x7fffffff

    goto :goto_a

    :cond_8
    move/from16 v0, p6

    :goto_a
    and-int/lit8 v1, p8, 0x10

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    const/4 v1, 0x0

    goto :goto_13

    :cond_11
    move/from16 v1, p7

    :goto_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {p0}, Lcg/z;->a()Z

    move-result p0

    if-nez p0, :cond_21

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0

    :cond_21
    iget-object p0, p1, Lng/e;->q:Ljava/util/List;

    move-object v3, p0

    check-cast v3, Ljava/util/Collection;

    const/4 v4, 0x0

    if-eqz v3, :cond_2f

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3e

    :cond_2f
    sget-object p0, Lah/s0;->a:Lfg/b;

    if-eqz p0, :cond_35

    move-object v5, p0

    goto :goto_36

    :cond_35
    move-object v5, v4

    :goto_36
    iget-object v10, p1, Lng/e;->a:Ljava/lang/String;

    move-wide v6, p2

    move-wide v8, p4

    invoke-virtual/range {v5 .. v10}, Lfg/b;->c(JJLjava/lang/String;)Ljava/util/List;

    move-result-object p0

    :cond_3e
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7c

    sget-object v3, Lah/r0;->a:Lah/r0$b;

    invoke-static {p1}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_7c

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_50
    :goto_50
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    move-object v6, p0

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_50

    invoke-virtual {p1, v5}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    goto :goto_50

    :cond_6c
    sget-object p0, Lah/s0;->a:Lfg/b;

    if-eqz p0, :cond_71

    goto :goto_72

    :cond_71
    move-object p0, v4

    :goto_72
    iget-object v10, v5, Lng/e;->a:Ljava/lang/String;

    move-object v5, p0

    move-wide v6, p2

    move-wide v8, p4

    invoke-virtual/range {v5 .. v10}, Lfg/b;->c(JJLjava/lang/String;)Ljava/util/List;

    move-result-object p0

    goto :goto_50

    :cond_7c
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_89

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, p1}, Lah/j2;->c(JLng/e;)Z

    move-result v3

    goto :goto_f3

    :cond_89
    iget-boolean v3, p1, Lng/e;->k:Z

    if-eqz v3, :cond_eb

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long v3, p2, v5

    if-gez v3, :cond_eb

    move-object v3, p0

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ed

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lfg/c;

    iget-wide v5, v5, Lfg/c;->g:J

    :cond_b9
    :goto_b9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_cd

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfg/c;

    iget-wide v7, v7, Lfg/c;->g:J

    cmp-long v9, v5, v7

    if-lez v9, :cond_b9

    move-wide v5, v7

    goto :goto_b9

    :cond_cd
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v9

    sub-long/2addr v7, v9

    cmp-long v3, v5, v7

    if-lez v3, :cond_eb

    sget-object v3, Lah/j2;->a:Lag/x;

    invoke-static {v5, v6, p1}, Lah/j2;->c(JLng/e;)Z

    move-result v3

    goto :goto_f3

    :cond_eb
    const/4 v3, 0x0

    goto :goto_f3

    :cond_ed
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :goto_f3
    if-eqz v3, :cond_104

    sget-object p0, Lah/s0;->a:Lfg/b;

    if-eqz p0, :cond_fb

    move-object v5, p0

    goto :goto_fc

    :cond_fb
    move-object v5, v4

    :goto_fc
    iget-object v10, p1, Lng/e;->a:Ljava/lang/String;

    move-wide v6, p2

    move-wide v8, p4

    invoke-virtual/range {v5 .. v10}, Lfg/b;->c(JJLjava/lang/String;)Ljava/util/List;

    move-result-object p0

    :cond_104
    check-cast p0, Ljava/lang/Iterable;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10f
    :goto_10f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_148

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lfg/c;

    const/4 v5, 0x1

    if-ne v1, v5, :cond_12e

    iget-wide v6, v4, Lfg/c;->g:J

    cmp-long v8, v6, p4

    if-gez v8, :cond_12c

    iget-wide v6, v4, Lfg/c;->h:J

    cmp-long v4, v6, p2

    if-lez v4, :cond_12c

    goto :goto_13c

    :cond_12c
    const/4 v5, 0x0

    goto :goto_13c

    :cond_12e
    if-nez v1, :cond_142

    iget-wide v6, v4, Lfg/c;->g:J

    cmp-long v8, v6, p2

    if-ltz v8, :cond_12c

    iget-wide v6, v4, Lfg/c;->h:J

    cmp-long v4, v6, p4

    if-gez v4, :cond_12c

    :goto_13c
    if-eqz v5, :cond_10f

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10f

    :cond_142
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_148
    invoke-static {p1, v0}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static m(Lng/e;JZ)Lfg/c;
    .registers 16

    sget-object v0, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    :cond_a
    const-wide/32 v2, 0x2255100

    if-nez p3, :cond_13

    sub-long v4, p1, v2

    move-wide v7, v4

    goto :goto_14

    :cond_13
    move-wide v7, p1

    :goto_14
    iget-object v0, p0, Lng/e;->q:Ljava/util/List;

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    if-eqz v4, :cond_21

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_30

    :cond_21
    sget-object v0, Lah/s0;->a:Lfg/b;

    if-eqz v0, :cond_27

    move-object v6, v0

    goto :goto_28

    :cond_27
    move-object v6, v1

    :goto_28
    iget-object v11, p0, Lng/e;->a:Ljava/lang/String;

    add-long v9, v7, v2

    invoke-virtual/range {v6 .. v11}, Lfg/b;->c(JJLjava/lang/String;)Ljava/util/List;

    move-result-object v0

    :cond_30
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6e

    sget-object v4, Lah/r0;->a:Lah/r0$b;

    invoke-static {p0}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_6e

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_42
    :goto_42
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    move-object v6, v0

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_42

    invoke-virtual {p0, v5}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5e

    goto :goto_42

    :cond_5e
    sget-object v0, Lah/s0;->a:Lfg/b;

    if-eqz v0, :cond_64

    move-object v6, v0

    goto :goto_65

    :cond_64
    move-object v6, v1

    :goto_65
    iget-object v11, v5, Lng/e;->a:Ljava/lang/String;

    add-long v9, v7, v2

    invoke-virtual/range {v6 .. v11}, Lfg/b;->c(JJLjava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_42

    :cond_6e
    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_74
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lfg/c;

    const/4 v3, 0x1

    if-ne p3, v3, :cond_8b

    iget-wide v2, v2, Lfg/c;->g:J

    cmp-long v4, v2, p1

    if-lez v4, :cond_74

    goto :goto_99

    :cond_8b
    if-nez p3, :cond_9b

    iget-wide v3, v2, Lfg/c;->g:J

    cmp-long v5, v3, p1

    if-gtz v5, :cond_74

    iget-wide v2, v2, Lfg/c;->h:J

    cmp-long v4, v2, p1

    if-lez v4, :cond_74

    :goto_99
    move-object v1, v0

    goto :goto_a1

    :cond_9b
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_a1
    :goto_a1
    check-cast v1, Lfg/c;

    return-object v1
.end method

.method public static n(Z)Lhh/o;
    .registers 5

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    invoke-virtual {v0}, Landroidx/lifecycle/w;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lhh/o;

    if-eqz v1, :cond_b

    return-object v1

    :cond_b
    new-instance v1, Lhh/o;

    invoke-direct {v1, p0}, Lhh/o;-><init>(Z)V

    sget-object v2, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->a()Z

    move-result v2

    if-nez v2, :cond_19

    return-object v1

    :cond_19
    invoke-virtual {v0, v1}, Landroidx/lifecycle/x;->j(Ljava/lang/Object;)V

    if-eqz p0, :cond_23

    sget-object v0, Lah/j2;->a:Lag/x;

    invoke-static {}, Lah/j2;->a()V

    :cond_23
    sget-object v0, Lag/g0;->c:Lcc/n;

    if-eqz p0, :cond_32

    const/16 v0, 0x1f4

    :goto_29
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    goto :goto_34

    :cond_32
    const/4 v0, 0x1

    goto :goto_29

    :goto_34
    new-instance v0, Lah/t0;

    invoke-direct {v0, p0, v1}, Lah/t0;-><init>(ZLhh/o;)V

    invoke-static {v2, v3, v0}, Lag/g0;->c(JLpc/a;)V

    return-object v1
.end method

.method public static o(JLng/e;)Lng/h;
    .registers 12

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lng/h;

    sget-object v3, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->a()Z

    move-result v3

    if-eqz v3, :cond_25

    sget-object v3, Lkg/g3;->v3:Lkg/g3;

    invoke-virtual {v3, v0}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_25

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f1303a2

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_27

    :cond_25
    const-string v0, " "

    :goto_27
    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v3

    div-long v3, p0, v3

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    mul-long v5, v5, v3

    const-wide/16 v3, 0x3e8

    div-long/2addr v5, v3

    long-to-int v6, v5

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    div-long/2addr p0, v7

    const-wide/16 v7, 0x1

    add-long/2addr p0, v7

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    mul-long v7, v7, p0

    div-long/2addr v7, v3

    long-to-int p0, v7

    iget-object p1, p2, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v2, v6, v0, p0, p1}, Lng/h;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    const/4 p0, 0x6

    iput p0, v2, Lng/h;->g:I

    return-object v2
.end method


# virtual methods
.method public final a()V
    .registers 1

    invoke-virtual {p0}, Lah/v0;->l()V

    return-void
.end method

.method public final c()V
    .registers 1

    invoke-virtual {p0}, Lah/v0;->l()V

    return-void
.end method

.method public final h(Lng/e;IJ)Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "IJ)",
            "Ljava/util/List<",
            "Lfg/c;",
            ">;"
        }
    .end annotation

    move/from16 v0, p2

    if-eqz p1, :cond_2f

    const/4 v1, 0x1

    if-ge v0, v1, :cond_8

    goto :goto_2f

    :cond_8
    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v1

    int-to-long v3, v0

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    mul-long v5, v5, v3

    sub-long v3, p3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    const/4 v12, 0x0

    const/16 v13, 0x18

    const/4 v11, 0x0

    move-object v5, p0

    move-object v6, p1

    move-wide/from16 v9, p3

    invoke-static/range {v5 .. v13}, Lah/v0;->j(Lah/v0;Lng/e;JJIZI)Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Ldc/s;->t0(ILjava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_2f
    :goto_2f
    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public final k(Ljava/util/Collection;Lng/e;JJZ)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lng/h;",
            ">;",
            "Lng/e;",
            "JJZ)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->clear()V

    const-string v0, "ext"

    invoke-virtual {p2, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    goto :goto_14

    :cond_c
    sget-object v0, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-nez v0, :cond_15

    :goto_14
    return-void

    :cond_15
    xor-int/lit8 v8, p7, 0x1

    const/16 v9, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p2

    move-wide v3, p3

    move-wide v5, p5

    invoke-static/range {v1 .. v9}, Lah/v0;->j(Lah/v0;Lng/e;JJIZI)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    new-instance p3, Ljava/util/ArrayList;

    invoke-static {p2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p4

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_31
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_46

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lfg/c;

    new-instance v0, Lng/h;

    invoke-direct {v0, p4}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_31

    :cond_46
    invoke-interface {p1, p3}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public final l()V
    .registers 9

    const/16 v0, 0x14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v4, v0

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v6

    new-instance v0, Lah/u0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lah/n;

    const/4 v1, 0x1

    invoke-direct {v3, v1, v0, p0}, Lah/n;-><init>(ZLjava/lang/Runnable;Lah/p;)V

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lah/p;->b(Ljava/lang/Runnable;JJ)V

    return-void
.end method

###### Class ah.v0.a (ah.v0$a)
.class public final Lah/v0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:J


# direct methods
.method public constructor <init>(IJI)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lah/v0$a;->a:I

    iput p4, p0, Lah/v0$a;->b:I

    iput-wide p2, p0, Lah/v0$a;->c:J

    return-void
.end method

###### Class ah.v0.b (ah.v0$b)
.class public final Lah/v0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    sget-object v0, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-static {}, Lsh/p3$a;->a()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class ah.t0 (ah.t0)
.class public final synthetic Lah/t0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lhh/o;


# direct methods
.method public synthetic constructor <init>(ZLhh/o;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/t0;->a:Z

    iput-object p2, p0, Lah/t0;->b:Lhh/o;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-boolean v0, p0, Lah/t0;->a:Z

    iget-object v1, p0, Lah/t0;->b:Lhh/o;

    const/4 v2, 0x0

    if-eqz v0, :cond_1c

    :try_start_7
    sget v3, Ljg/a;->b:I

    or-int/lit8 v3, v3, 0x20

    sget v4, Ljg/a;->b:I

    if-eq v3, v4, :cond_1c

    sput v3, Ljg/a;->b:I

    sget-object v3, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v3, Lbg/d;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lbg/d;-><init>(I)V

    invoke-static {v3}, Lah/d1;->b(Lpc/l;)V

    :cond_1c
    new-instance v3, Lhh/m;

    invoke-direct {v3, v1}, Lhh/m;-><init>(Lhh/o;)V
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_30

    if-eqz v0, :cond_28

    sget-object v0, Lah/j2;->a:Lag/x;

    invoke-static {}, Lah/j2;->a()V

    :cond_28
    sget-object v0, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/x;->j(Ljava/lang/Object;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :catchall_30
    move-exception v1

    if-eqz v0, :cond_38

    sget-object v0, Lah/j2;->a:Lag/x;

    invoke-static {}, Lah/j2;->a()V

    :cond_38
    sget-object v0, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/x;->j(Ljava/lang/Object;)V

    throw v1
.end method

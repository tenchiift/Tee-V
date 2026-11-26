###### Class ah.q5 (ah.q5)
.class public final Lah/q5;
.super Lah/p;


# instance fields
.field public final b:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Lah/q5$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lah/p;-><init>()V

    new-instance v0, Lag/z;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    iput-object v0, p0, Lah/q5;->b:Lag/z;

    return-void
.end method


# virtual methods
.method public final a()V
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

    new-instance v3, Lah/p5;

    const/4 v0, 0x0

    invoke-direct {v3, p0, v0}, Lah/p5;-><init>(Ljava/lang/Object;I)V

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lah/p;->b(Ljava/lang/Runnable;JJ)V

    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method

.method public final e(Lng/h;Z)V
    .registers 7

    new-instance v0, Lah/q5$a;

    invoke-virtual {p1}, Lng/h;->A()Lfg/c;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lah/q5$a;-><init>(Lfg/c;Z)V

    invoke-virtual {v0}, Lah/q5$a;->a()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lah/q5;->b:Lag/z;

    invoke-virtual {v1, p1, v0}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x7

    const/4 v0, 0x0

    if-eqz p2, :cond_51

    sget-object p2, Lcg/l;->q:Lcg/l;

    new-instance v2, Lah/m5;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lah/m5;-><init>(I)V

    invoke-virtual {v1, v2}, Lag/z;->b(Lpc/l;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lah/q5$a;

    iget-object v3, v3, Lah/q5$a;->a:Lfg/c;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_31

    :cond_43
    new-instance v1, Lcg/t;

    invoke-direct {v1, v2}, Lcg/t;-><init>(Ljava/util/List;)V

    new-instance v2, Lcg/w;

    invoke-direct {v2, v0, v0, v1, p1}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {p2, v2}, Lcg/l;->a(Lcg/w;)V

    return-void

    :cond_51
    sget-object p2, Lcg/l;->r:Lcg/l;

    new-instance v2, Lah/g4;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lah/g4;-><init>(I)V

    invoke-virtual {v1, v2}, Lag/z;->b(Lpc/l;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lah/q5$a;

    iget-object v3, v3, Lah/q5$a;->a:Lfg/c;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6c

    :cond_7e
    new-instance v1, Lcg/t;

    invoke-direct {v1, v2}, Lcg/t;-><init>(Ljava/util/List;)V

    new-instance v2, Lcg/w;

    invoke-direct {v2, v0, v0, v1, p1}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {p2, v2}, Lcg/l;->a(Lcg/w;)V

    return-void
.end method

.method public final f(Lfg/c;)Z
    .registers 11

    iget-object v0, p0, Lah/q5;->b:Lag/z;

    iget v0, v0, Lag/z;->a:I

    const/4 v1, 0x0

    if-nez v0, :cond_8

    goto :goto_54

    :cond_8
    iget-object v0, p0, Lah/q5;->b:Lag/z;

    iget v2, v0, Lag/z;->a:I

    if-nez v2, :cond_f

    goto :goto_54

    :cond_f
    iget-object v2, v0, Lag/z;->b:Ljava/lang/Object;

    const/4 v3, 0x1

    if-eqz v2, :cond_55

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_28

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_28

    goto :goto_54

    :cond_28
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lah/q5$a;

    iget-object v4, v2, Lah/q5$a;->a:Lfg/c;

    iget-object v4, v4, Lfg/c;->i:Ljava/lang/String;

    iget-object v5, p1, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    iget-object v2, v2, Lah/q5$a;->a:Lfg/c;

    iget-wide v4, v2, Lfg/c;->g:J

    iget-wide v6, p1, Lfg/c;->g:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_50

    const/4 v2, 0x1

    goto :goto_51

    :cond_50
    const/4 v2, 0x0

    :goto_51
    if-eqz v2, :cond_2c

    return v3

    :cond_54
    :goto_54
    return v1

    :cond_55
    monitor-enter v0

    :try_start_56
    iget-object v2, v0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    instance-of v4, v2, Ljava/util/Collection;

    if-eqz v4, :cond_6e

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6e

    goto :goto_9a

    :catchall_6c
    move-exception p1

    goto :goto_9c

    :cond_6e
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_72
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lah/q5$a;

    iget-object v5, v4, Lah/q5$a;->a:Lfg/c;

    iget-object v5, v5, Lfg/c;->i:Ljava/lang/String;

    iget-object v6, p1, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_96

    iget-object v4, v4, Lah/q5$a;->a:Lfg/c;

    iget-wide v4, v4, Lfg/c;->g:J

    iget-wide v6, p1, Lfg/c;->g:J
    :try_end_90
    .catchall {:try_start_56 .. :try_end_90} :catchall_6c

    cmp-long v8, v4, v6

    if-nez v8, :cond_96

    const/4 v4, 0x1

    goto :goto_97

    :cond_96
    const/4 v4, 0x0

    :goto_97
    if-eqz v4, :cond_72

    const/4 v1, 0x1

    :cond_9a
    :goto_9a
    monitor-exit v0

    return v1

    :goto_9c
    monitor-exit v0

    throw p1
.end method

.method public final g()Lcc/j;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcc/j<",
            "Lah/q5$a;",
            "Lng/e;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lah/q5;->b:Lag/z;

    iget v0, v0, Lag/z;->a:I

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto/16 :goto_1af

    :cond_9
    iget-object v0, p0, Lah/q5;->b:Lag/z;

    new-instance v2, Lah/t1;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Lah/t1;-><init>(I)V

    iget v3, v0, Lag/z;->a:I

    if-nez v3, :cond_17

    :cond_15
    move-object v3, v1

    goto :goto_66

    :cond_17
    iget-object v3, v0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v3, :cond_3c

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lah/t1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_66

    :cond_3c
    monitor-enter v0

    :try_start_3d
    iget-object v3, v0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_49
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_64

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Lah/t1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_5d
    .catchall {:try_start_3d .. :try_end_5d} :catchall_61

    if-eqz v5, :cond_49

    move-object v3, v4

    goto :goto_65

    :catchall_61
    move-exception v1

    goto/16 :goto_1b6

    :cond_64
    move-object v3, v1

    :goto_65
    monitor-exit v0

    :goto_66
    check-cast v3, Lah/q5$a;

    const/4 v0, 0x7

    if-nez v3, :cond_118

    iget-object v2, p0, Lah/q5;->b:Lag/z;

    new-instance v3, Lah/n5;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lah/n5;-><init>(I)V

    invoke-virtual {v2, v3}, Lag/z;->b(Lpc/l;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_86
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lah/q5$a;

    invoke-virtual {v5}, Lah/q5$a;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_86

    :cond_9a
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1af

    invoke-virtual {v2, v4}, Lag/z;->h(Ljava/util/ArrayList;)V

    sget-object v3, Lcg/l;->q:Lcg/l;

    new-instance v4, Lah/o5;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lah/o5;-><init>(I)V

    invoke-virtual {v2, v4}, Lag/z;->b(Lpc/l;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_be
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lah/q5$a;

    iget-object v6, v6, Lah/q5$a;->a:Lfg/c;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_be

    :cond_d0
    new-instance v4, Lcg/t;

    invoke-direct {v4, v5}, Lcg/t;-><init>(Ljava/util/List;)V

    new-instance v5, Lcg/w;

    invoke-direct {v5, v1, v1, v4, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v3, v5}, Lcg/l;->a(Lcg/w;)V

    sget-object v3, Lcg/l;->r:Lcg/l;

    new-instance v4, Lah/f;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Lah/f;-><init>(I)V

    invoke-virtual {v2, v4}, Lag/z;->b(Lpc/l;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lah/q5$a;

    iget-object v5, v5, Lah/q5$a;->a:Lfg/c;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    :cond_10a
    new-instance v2, Lcg/t;

    invoke-direct {v2, v4}, Lcg/t;-><init>(Ljava/util/List;)V

    new-instance v4, Lcg/w;

    invoke-direct {v4, v1, v1, v2, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v3, v4}, Lcg/l;->a(Lcg/w;)V

    return-object v1

    :cond_118
    iget-object v2, p0, Lah/q5;->b:Lag/z;

    invoke-virtual {v3}, Lah/q5$a;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean v2, v3, Lah/q5$a;->b:Z

    if-eqz v2, :cond_162

    sget-object v2, Lcg/l;->q:Lcg/l;

    iget-object v4, p0, Lah/q5;->b:Lag/z;

    new-instance v5, Lah/c4;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Lah/c4;-><init>(I)V

    invoke-virtual {v4, v5}, Lag/z;->b(Lpc/l;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_142
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_154

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lah/q5$a;

    iget-object v6, v6, Lah/q5$a;->a:Lfg/c;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_142

    :cond_154
    new-instance v4, Lcg/t;

    invoke-direct {v4, v5}, Lcg/t;-><init>(Ljava/util/List;)V

    new-instance v5, Lcg/w;

    invoke-direct {v5, v1, v1, v4, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v2, v5}, Lcg/l;->a(Lcg/w;)V

    goto :goto_19e

    :cond_162
    sget-object v2, Lcg/l;->r:Lcg/l;

    iget-object v4, p0, Lah/q5;->b:Lag/z;

    new-instance v5, Lah/d4;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Lah/d4;-><init>(I)V

    invoke-virtual {v4, v5}, Lag/z;->b(Lpc/l;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_17f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_191

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lah/q5$a;

    iget-object v6, v6, Lah/q5$a;->a:Lfg/c;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17f

    :cond_191
    new-instance v4, Lcg/t;

    invoke-direct {v4, v5}, Lcg/t;-><init>(Ljava/util/List;)V

    new-instance v5, Lcg/w;

    invoke-direct {v5, v1, v1, v4, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v2, v5}, Lcg/l;->a(Lcg/w;)V

    :goto_19e
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v2, v3, Lah/q5$a;->a:Lfg/c;

    iget-object v2, v2, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v0, v2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v0

    if-nez v0, :cond_1b0

    :cond_1af
    :goto_1af
    return-object v1

    :cond_1b0
    new-instance v1, Lcc/j;

    invoke-direct {v1, v3, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :goto_1b6
    monitor-exit v0

    throw v1
.end method

###### Class ah.q5.a (ah.q5$a)
.class public final Lah/q5$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lfg/c;

.field public final b:Z


# direct methods
.method public constructor <init>(Lfg/c;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/q5$a;->a:Lfg/c;

    iput-boolean p2, p0, Lah/q5$a;->b:Z

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lah/q5$a;->a:Lfg/c;

    iget-object v1, v0, Lfg/c;->i:Ljava/lang/String;

    iget-wide v2, v0, Lfg/c;->g:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

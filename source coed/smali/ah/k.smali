###### Class ah.k (ah.k)
.class public final Lah/k;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lah/k;

.field public static final b:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/k;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lah/k;->a:Lah/k;

    new-instance v0, Lah/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lah/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/k;->b:Lcc/n;

    return-void
.end method

.method public static a()V
    .registers 4

    sget-object v0, Lah/k;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    sget-object v2, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "arch/struct/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lstudio/scillarium/ottnavigator/a$a;->b(Ljava/lang/String;)V

    goto :goto_c

    :cond_30
    sget-object v0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v0, "arch/continue"

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/a$a;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static b(Lng/e;ZI)Ljava/util/List;
    .registers 11

    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    :cond_5
    const/4 p2, 0x0

    :try_start_6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->f:Lah/v0;

    if-eqz p1, :cond_2c

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    const/4 p1, 0x7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v4

    :goto_26
    add-long/2addr v2, v4

    move-wide v5, v2

    goto :goto_35

    :catch_29
    move-exception v0

    move-object p0, v0

    goto :goto_5b

    :cond_2c
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    goto :goto_26

    :goto_35
    invoke-virtual {p0}, Lng/e;->p()J

    move-result-wide v3

    const/4 v7, 0x1

    move-object v2, p0

    invoke-virtual/range {v0 .. v7}, Lah/v0;->k(Ljava/util/Collection;Lng/e;JJZ)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result p0

    const/4 p1, 0x1

    if-gt p0, p1, :cond_4a

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_4a
    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    invoke-static {p0, p2}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_5a} :catch_29

    return-object p0

    :goto_5b
    invoke-static {p0, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0
.end method

.method public static d(Lah/k;Ljava/util/List;Lpc/l;ZLpc/l;I)V
    .registers 10

    and-int/lit8 p0, p5, 0x1

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p0, p5, 0x2

    if-eqz p0, :cond_b

    move-object p2, v0

    :cond_b
    and-int/lit8 p0, p5, 0x4

    if-eqz p0, :cond_11

    const/4 p0, 0x2

    goto :goto_12

    :cond_11
    const/4 p0, 0x4

    :goto_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_17

    const/4 p3, 0x0

    :cond_17
    sget-object p5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    new-instance p5, Ljava/util/LinkedHashSet;

    invoke-direct {p5}, Ljava/util/LinkedHashSet;-><init>()V

    if-nez p1, :cond_3e

    if-eqz p3, :cond_30

    sget-object p1, Lng/b;->b:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_3e

    :cond_30
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->e:Lah/i0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/i0;->k()Ljava/util/List;

    move-result-object p1

    :cond_3e
    :goto_3e
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_44
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_83

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    xor-int/lit8 v2, p3, 0x1

    const/16 v3, 0x3c

    invoke-static {v1, v0, v2, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_65
    :goto_65
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    if-eqz p2, :cond_7f

    invoke-interface {p2, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_65

    :cond_7f
    invoke-virtual {p5, v1}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_65

    :cond_83
    invoke-virtual {p5}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8c

    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void

    :cond_8c
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-static {p5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    new-instance p5, Lah/h;

    invoke-direct {p5, p3, p4}, Lah/h;-><init>(ZLpc/l;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, p0, p5}, Lah/e2;->d(Ljava/util/List;ILpc/l;)V

    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void
.end method


# virtual methods
.method public final c()Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/h;",
            ">;"
        }
    .end annotation

    sget-object v0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v0, "arch/continue"

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/a$a;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_d

    return-object v1

    :cond_d
    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->g:Lah/q5;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lcg/l;->l:Lcg/l;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v2

    if-nez v2, :cond_29

    goto :goto_2f

    :cond_29
    iget-object v2, v2, Lcg/w;->d:Lcg/r;

    check-cast v2, Lcg/t;

    if-nez v2, :cond_32

    :goto_2f
    sget-object v2, Ldc/u;->a:Ldc/u;

    goto :goto_34

    :cond_32
    iget-object v2, v2, Lcg/t;->b:Ljava/util/List;

    :goto_34
    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3e

    move-object v3, v2

    :cond_3e
    if-eqz v3, :cond_84

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_46
    :goto_46
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_84

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfg/c;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    iget-object v5, v3, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v4, v5}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v4

    if-nez v4, :cond_62

    goto :goto_46

    :cond_62
    iget-wide v5, v3, Lfg/c;->g:J

    invoke-virtual {v4}, Lng/e;->p()J

    move-result-wide v7

    cmp-long v4, v5, v7

    if-ltz v4, :cond_46

    iget-wide v4, v3, Lfg/c;->g:J

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    cmp-long v8, v4, v6

    if-gtz v8, :cond_46

    new-instance v4, Lng/h;

    invoke-direct {v4, v3}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v1, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_84
    sget-object v2, Lkg/g3;->C3:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v2, v4

    const/4 v4, 0x0

    if-nez v2, :cond_1a2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Byte;

    aput-object v2, v5, v4

    aput-object v6, v5, v3

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lah/k5;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v5, Ldc/r;

    invoke-direct {v5, v2}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v2, Lah/f;

    invoke-direct {v2, v4}, Lah/f;-><init>(I)V

    invoke-static {v5, v2}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    const/16 v5, 0x64

    invoke-static {v2, v5}, Lwc/q;->E(Lwc/h;I)Lwc/h;

    move-result-object v2

    invoke-static {v2}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object v2

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    check-cast v2, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_d0
    :goto_d0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcg/v$a;

    iget-object v9, v9, Lcg/v$a;->f:Lfg/c;

    iget v9, v9, Lfg/c;->k:I

    if-eqz v9, :cond_d0

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    :cond_e7
    const/16 v7, 0x32

    invoke-static {v6, v7}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_f3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_126

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcg/v$a;

    iget-object v8, v7, Lcg/v$a;->f:Lfg/c;

    iget-object v8, v8, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_10a

    goto :goto_112

    :cond_10a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_112
    invoke-virtual {v5, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_120

    new-instance v9, Ljava/util/LinkedHashSet;

    invoke-direct {v9}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v5, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_120
    check-cast v9, Ljava/util/Set;

    invoke-interface {v9, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f3

    :cond_126
    invoke-virtual {v5}, Ljava/util/HashMap;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_13a

    new-instance v11, Lah/g;

    invoke-direct {v11, v4, v5, v1}, Lah/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v12, 0xf

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v7, p0

    invoke-static/range {v7 .. v12}, Lah/k;->d(Lah/k;Ljava/util/List;Lpc/l;ZLpc/l;I)V

    :cond_13a
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_143
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_173

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcg/v$a;

    iget v8, v7, Lcg/v$a;->d:I

    int-to-double v8, v8

    iget-object v7, v7, Lcg/v$a;->f:Lfg/c;

    iget-wide v10, v7, Lfg/c;->h:J

    iget-wide v12, v7, Lfg/c;->g:J

    sub-long/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(J)J

    move-result-wide v10

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    long-to-int v7, v10

    int-to-double v10, v7

    const-wide v12, 0x3fee666666666666L    # 0.95

    mul-double v10, v10, v12

    cmpl-double v7, v8, v10

    if-lez v7, :cond_16f

    goto :goto_143

    :cond_16f
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_143

    :cond_173
    const/16 v2, 0x14

    invoke-static {v5, v2}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_188
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_19f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcg/v$a;

    new-instance v7, Lng/h;

    iget-object v6, v6, Lcg/v$a;->f:Lfg/c;

    invoke-direct {v7, v6}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_188

    :cond_19f
    invoke-virtual {v1, v5}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    :cond_1a2
    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v2

    if-eqz v2, :cond_1c5

    sget-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v2, :cond_1b6

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_1c2

    :cond_1b6
    sget-object v2, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v2, v3}, Lkg/g3;->l(Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    sput-object v5, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_1c2
    if-nez v2, :cond_1c5

    goto :goto_1c6

    :cond_1c5
    const/4 v3, 0x0

    :goto_1c6
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1cf
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/h;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    iget-object v5, v5, Lng/h;->a:Ljava/lang/String;

    invoke-static {v6, v5}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v5

    if-nez v5, :cond_1ec

    goto :goto_1cf

    :cond_1ec
    if-nez v3, :cond_1f5

    invoke-virtual {v5}, Lng/e;->r()Z

    move-result v5

    if-eqz v5, :cond_1f5

    goto :goto_1cf

    :cond_1f5
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1cf

    :cond_1f9
    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v0}, Lstudio/scillarium/ottnavigator/a$a;->c(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method public final declared-synchronized e(I)Lah/b;
    .registers 16

    const-string v0, "arch/struct/"

    monitor-enter p0

    :try_start_3
    sget-object v1, Lah/k;->b:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_1ba

    if-nez v1, :cond_38

    :try_start_15
    new-instance v2, Lah/b;

    sget-object v3, Ldc/u;->a:Ldc/u;

    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    new-instance v6, Ljava/util/TreeMap;

    invoke-direct {v6}, Ljava/util/TreeMap;-><init>()V

    new-instance v7, Ljava/util/TreeMap;

    invoke-direct {v7}, Ljava/util/TreeMap;-><init>()V

    invoke-direct/range {v2 .. v7}, Lah/b;-><init>(Ljava/util/List;Ljava/util/AbstractMap;Ljava/util/AbstractMap;Ljava/util/AbstractMap;Ljava/util/AbstractMap;)V
    :try_end_30
    .catchall {:try_start_15 .. :try_end_30} :catchall_35

    monitor-exit p0

    return-object v2

    :goto_32
    move-object v4, p0

    goto/16 :goto_1be

    :catchall_35
    move-exception v0

    move-object p1, v0

    goto :goto_32

    :cond_38
    :try_start_38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/a$a;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/b;
    :try_end_4c
    .catchall {:try_start_38 .. :try_end_4c} :catchall_1ba

    if-eqz v1, :cond_50

    monitor-exit p0

    return-object v1

    :cond_50
    :try_start_50
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    new-instance v1, Ljava/util/concurrent/ArrayBlockingQueue;

    const v2, 0x186a0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(IZ)V

    new-instance v8, Lah/i;

    invoke-direct {v8, v1, p1}, Lah/i;-><init>(Ljava/util/concurrent/ArrayBlockingQueue;I)V
    :try_end_63
    .catchall {:try_start_50 .. :try_end_63} :catchall_1ba

    const/16 v9, 0xb

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v4, p0

    :try_start_69
    invoke-static/range {v4 .. v9}, Lah/k;->d(Lah/k;Ljava/util/List;Lpc/l;ZLpc/l;I)V

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_84
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_192

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/h;

    invoke-virtual {v2}, Lng/h;->A()Lfg/c;

    move-result-object v5

    invoke-virtual {v5}, Lfg/c;->g()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_d4

    check-cast v6, Ljava/lang/Iterable;

    new-instance v11, Ldc/r;

    invoke-direct {v11, v6}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v6, Lah/j;

    invoke-direct {v6, v3}, Lah/j;-><init>(I)V

    invoke-static {v11, v6}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v6

    new-instance v11, Lwc/f$a;

    invoke-direct {v11, v6}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_af
    invoke-virtual {v11}, Lwc/f$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d4

    invoke-virtual {v11}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_ce

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7, v6, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ce

    :catchall_ca
    move-exception v0

    :goto_cb
    move-object p1, v0

    goto/16 :goto_1be

    :cond_ce
    :goto_ce
    check-cast v12, Ljava/util/ArrayList;

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_af

    :cond_d4
    sget-object v6, Lah/m;->a:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    iget v12, v5, Lfg/c;->f:I

    const/16 v13, 0x76c

    if-gt v13, v12, :cond_13e

    if-gt v12, v11, :cond_13e

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-lt v12, v6, :cond_fd

    sget-object v6, Lah/m;->b:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_12b

    :cond_fd
    iget v6, v5, Lfg/c;->f:I

    const/16 v11, 0x7e4

    if-lt v6, v11, :cond_106

    const-string v6, "2020+"

    goto :goto_12b

    :cond_106
    const/16 v11, 0x7df

    if-lt v6, v11, :cond_10d

    const-string v6, "2015+"

    goto :goto_12b

    :cond_10d
    const/16 v11, 0x7da

    if-lt v6, v11, :cond_114

    const-string v6, "2010+"

    goto :goto_12b

    :cond_114
    const/16 v11, 0x7d0

    if-lt v6, v11, :cond_11b

    const-string v6, "2000+"

    goto :goto_12b

    :cond_11b
    const/16 v11, 0x7c6

    if-lt v6, v11, :cond_122

    const-string v6, "1990+"

    goto :goto_12b

    :cond_122
    const/16 v11, 0x7b2

    if-lt v6, v11, :cond_129

    const-string v6, "1970+"

    goto :goto_12b

    :cond_129
    const-string v6, "1900+"

    :goto_12b
    invoke-virtual {v8, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_139

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_139
    check-cast v11, Ljava/util/ArrayList;

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_13e
    iget v6, v5, Lfg/c;->o:I

    if-ltz v6, :cond_166

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "+"

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_161

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_161
    check-cast v11, Ljava/util/ArrayList;

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_166
    invoke-virtual {v5}, Lfg/c;->h()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_84

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_172
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_84

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v10, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_18c

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10, v6, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18c
    check-cast v11, Ljava/util/ArrayList;

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_172

    :cond_192
    invoke-virtual {v7}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_19a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1aa

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_19a

    :cond_1aa
    new-instance v5, Lah/b;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    invoke-direct/range {v5 .. v10}, Lah/b;-><init>(Ljava/util/List;Ljava/util/AbstractMap;Ljava/util/AbstractMap;Ljava/util/AbstractMap;Ljava/util/AbstractMap;)V

    invoke-static {v5, v0}, Lstudio/scillarium/ottnavigator/a$a;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lag/g0;->c:Lcc/n;
    :try_end_1b8
    .catchall {:try_start_69 .. :try_end_1b8} :catchall_ca

    monitor-exit p0

    return-object v5

    :catchall_1ba
    move-exception v0

    move-object v4, p0

    goto/16 :goto_cb

    :goto_1be
    :try_start_1be
    monitor-exit p0
    :try_end_1bf
    .catchall {:try_start_1be .. :try_end_1bf} :catchall_ca

    throw p1
.end method

###### Class ah.h (ah.h)
.class public final synthetic Lah/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lpc/l;


# direct methods
.method public synthetic constructor <init>(ZLpc/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/h;->a:Z

    iput-object p2, p0, Lah/h;->b:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    check-cast p1, Lng/e;

    iget-boolean v0, p0, Lah/h;->a:Z

    const/4 v1, 0x2

    invoke-static {p1, v0, v1}, Lah/k;->b(Lng/e;ZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/h;

    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v2

    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v4

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    cmp-long v8, v2, v6

    if-gtz v8, :cond_33

    cmp-long v2, v6, v4

    if-gtz v2, :cond_33

    goto :goto_d

    :cond_33
    invoke-virtual {v0}, Lng/h;->A()Lfg/c;

    move-result-object v0

    iget-object v2, p0, Lah/h;->b:Lpc/l;

    invoke-interface {v2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_d

    goto :goto_47

    :cond_46
    const/4 v1, 0x1

    :goto_47
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

###### Class hh.e (hh.e)
.class public final Lhh/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkg/r;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/e;->a:Lpc/a;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 10

    sget-object v0, Lah/e2;->a:Lah/e2;

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v1

    const/16 v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lag/h0;->m(JJ)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-instance v2, Lag/d0;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Lag/d0;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const-string v1, "138"

    invoke-static {v0, v1}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v2

    const-wide/32 v4, 0x36ee80

    long-to-double v4, v4

    const/16 v0, 0x18

    int-to-double v6, v0

    mul-double v4, v4, v6

    double-to-long v4, v4

    add-long/2addr v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v0, v2, v4

    if-gez v0, :cond_4b

    goto :goto_4d

    :cond_4b
    if-eqz p1, :cond_8f

    :goto_4d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lhh/c;

    invoke-direct {v0, p1, p0}, Lhh/c;-><init>(ZLhh/e;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    if-eqz p1, :cond_8f

    sget-object p1, Lcg/l;->e:Lcg/l;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcg/k;->h(Lcg/l;Ljava/lang/String;)V

    sget-object p1, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-static {}, Lsh/p3$a;->a()V

    :try_start_77
    invoke-static {}, Lhh/a;->a()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_8d

    array-length v0, p1

    const/4 v1, 0x0

    :goto_83
    if-ge v1, v0, :cond_8d

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_83

    :cond_8d
    sget-object p1, Lag/g0;->c:Lcc/n;
    :try_end_8f
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_8f} :catch_8f

    :catch_8f
    :cond_8f
    return-void
.end method

###### Class hh.c (hh.c)
.class public final synthetic Lhh/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lhh/e;


# direct methods
.method public synthetic constructor <init>(ZLhh/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lhh/c;->a:Z

    iput-object p2, p0, Lhh/c;->b:Lhh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "epg_cleanup_start"

    invoke-static {v3, v2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lkotlin/jvm/internal/y;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sget-object v3, Lkg/g3;->K0:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v3, v5

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-ne v3, v5, :cond_1d

    move-object v3, v6

    goto :goto_29

    :cond_1d
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    :goto_29
    sget-object v5, Lah/s0;->a:Lfg/b;

    if-eqz v5, :cond_2f

    move-object v12, v5

    goto :goto_30

    :cond_2f
    move-object v12, v6

    :goto_30
    iget-boolean v5, v0, Lhh/c;->a:Z

    if-eqz v5, :cond_37

    sget-object v5, Ldc/u;->a:Ldc/u;

    goto :goto_66

    :cond_37
    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    const/16 v7, 0x33

    invoke-static {v5, v6, v1, v7}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v5}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_53
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_65

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    iget-object v8, v8, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_53

    :cond_65
    move-object v5, v7

    :goto_66
    new-instance v13, Lhh/d;

    invoke-direct {v13, v1, v2, v3}, Lhh/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v10, Lah/q2;

    const/4 v3, 0x5

    invoke-direct {v10, v3}, Lah/q2;-><init>(I)V

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v3

    new-instance v8, Ljava/util/ArrayList;

    const/16 v5, 0x3e8

    invoke-direct {v8, v5}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v9, Lkotlin/jvm/internal/a0;

    invoke-direct {v9}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v11, Lkotlin/jvm/internal/y;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iget-object v14, v12, Lfg/b;->c:Ld7/j;

    new-instance v7, Lfg/a;

    invoke-direct/range {v7 .. v12}, Lfg/a;-><init>(Ljava/util/ArrayList;Lkotlin/jvm/internal/a0;Lah/q2;Lkotlin/jvm/internal/y;Lfg/b;)V

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Ld7/j;->b:Lag/w;

    if-eqz v14, :cond_9a

    move-object v6, v14

    :cond_9a
    new-instance v14, Lah/w2;

    invoke-direct {v14, v4}, Lah/w2;-><init>(I)V

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v6

    if-eqz v6, :cond_15d

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    int-to-long v4, v5

    div-long v4, v15, v4

    long-to-int v5, v4

    iget-object v4, v6, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    new-instance v6, Ldc/r;

    invoke-direct {v6, v4}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v4, Leg/c;

    invoke-direct {v4, v5, v14}, Leg/c;-><init>(ILah/w2;)V

    invoke-static {v6, v4}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v4

    new-instance v5, Lwc/f$a;

    invoke-direct {v5, v4}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_c9
    invoke-virtual {v5}, Lwc/f$a;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15d

    invoke-virtual {v5}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v6, "epgb/"

    invoke-static {v4, v6}, Lxc/n;->R(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x2f

    const/4 v14, 0x6

    invoke-static {v4, v6, v1, v14}, Lxc/n;->L(Ljava/lang/CharSequence;CII)I

    move-result v6

    if-lez v6, :cond_14d

    invoke-virtual {v4, v1, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_100

    move-object/from16 v19, v2

    move-object/from16 v17, v3

    const/4 v1, 0x1

    goto :goto_13a

    :cond_100
    invoke-virtual {v13, v14}, Lhh/d;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    iget-object v6, v12, Lfg/b;->b:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lag/x;

    iget-object v6, v6, Lag/x;->b:Lag/x$a;

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/text/SimpleDateFormat;

    sget-object v18, Lag/g0;->c:Lcc/n;

    move-object/from16 v19, v2

    const-wide/32 v1, 0x5265c00

    long-to-double v1, v1

    move-wide/from16 v20, v1

    move-object/from16 v17, v3

    const/4 v1, 0x1

    int-to-double v2, v1

    mul-double v2, v2, v20

    double-to-long v2, v2

    sub-long/2addr v15, v2

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_13c

    :goto_13a
    const/4 v2, 0x1

    goto :goto_13d

    :cond_13c
    const/4 v2, 0x0

    :goto_13d
    if-eqz v2, :cond_152

    invoke-virtual {v7, v14, v4}, Lfg/a;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_152

    const/4 v2, 0x0

    goto :goto_153

    :cond_14d
    move-object/from16 v19, v2

    move-object/from16 v17, v3

    const/4 v1, 0x1

    :cond_152
    const/4 v2, 0x1

    :goto_153
    if-nez v2, :cond_156

    goto :goto_15f

    :cond_156
    move-object/from16 v3, v17

    move-object/from16 v2, v19

    const/4 v1, 0x0

    goto/16 :goto_c9

    :cond_15d
    move-object/from16 v19, v2

    :goto_15f
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_19d

    iget-object v1, v9, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v1, :cond_16f

    invoke-virtual {v10}, Lah/q2;->invoke()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v9, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_16f
    iget-object v1, v9, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19d

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_17e
    if-ge v2, v1, :cond_194

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcc/j;

    iget-object v4, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-static {v4, v3}, Ld7/j;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_17e

    :cond_194
    iget v1, v11, Lkotlin/jvm/internal/y;->a:I

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v11, Lkotlin/jvm/internal/y;->a:I

    :cond_19d
    iget v1, v11, Lkotlin/jvm/internal/y;->a:I

    if-lez v1, :cond_1a8

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v12, Lfg/b;->a:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->evictAll()V

    :cond_1a8
    move-object/from16 v1, v19

    iget v1, v1, Lkotlin/jvm/internal/y;->a:I

    if-lez v1, :cond_1b0

    sget-object v1, Lag/g0;->c:Lcc/n;

    :cond_1b0
    const-string v1, "epg_cleanup_end"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v1, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-static {}, Lsh/p3$a;->a()V

    iget-object v1, v0, Lhh/c;->b:Lhh/e;

    iget-object v1, v1, Lhh/e;->a:Lpc/a;

    if-eqz v1, :cond_1c6

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1c6
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

###### Class eg.c (eg.c)
.class public final synthetic Leg/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lah/w2;


# direct methods
.method public synthetic constructor <init>(ILah/w2;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Leg/c;->a:I

    iput-object p2, p0, Leg/c;->b:Lah/w2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Leg/d$a;

    iget p1, p1, Leg/d$a;->d:I

    if-eqz p1, :cond_17

    iget v1, p0, Leg/c;->a:I

    if-le v1, p1, :cond_17

    goto :goto_25

    :cond_17
    iget-object p1, p0, Leg/c;->b:Lah/w2;

    invoke-virtual {p1, v0}, Lah/w2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_27

    :goto_25
    const/4 p1, 0x0

    goto :goto_28

    :cond_27
    const/4 p1, 0x1

    :goto_28
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class fg.a (fg.a)
.class public final synthetic Lfg/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:Lkotlin/jvm/internal/a0;

.field public final synthetic c:Lah/q2;

.field public final synthetic d:Lkotlin/jvm/internal/y;

.field public final synthetic e:Lfg/b;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Lkotlin/jvm/internal/a0;Lah/q2;Lkotlin/jvm/internal/y;Lfg/b;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfg/a;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lfg/a;->b:Lkotlin/jvm/internal/a0;

    iput-object p3, p0, Lfg/a;->c:Lah/q2;

    iput-object p4, p0, Lfg/a;->d:Lkotlin/jvm/internal/y;

    iput-object p5, p0, Lfg/a;->e:Lfg/b;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    new-instance v0, Lcc/j;

    invoke-direct {v0, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lfg/a;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/16 v0, 0x3e8

    iget-object v1, p0, Lfg/a;->d:Lkotlin/jvm/internal/y;

    const/4 v2, 0x0

    if-lt p2, v0, :cond_60

    iget-object p2, p0, Lfg/a;->b:Lkotlin/jvm/internal/a0;

    iget-object v0, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v0, :cond_27

    iget-object v0, p0, Lfg/a;->c:Lah/q2;

    invoke-virtual {v0}, Lah/q2;->invoke()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_27
    iget-object p2, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_32

    goto :goto_67

    :cond_32
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    :goto_37
    if-ge v0, p2, :cond_54

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    check-cast v3, Lcc/j;

    iget-object v4, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, p0, Lfg/a;->e:Lfg/b;

    iget-object v5, v5, Lfg/b;->c:Ld7/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v3}, Ld7/j;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_37

    :cond_54
    iget p2, v1, Lkotlin/jvm/internal/y;->a:I

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v0, p2

    iput v0, v1, Lkotlin/jvm/internal/y;->a:I

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    :cond_60
    iget p1, v1, Lkotlin/jvm/internal/y;->a:I

    const/16 p2, 0x2710

    if-ge p1, p2, :cond_67

    const/4 v2, 0x1

    :cond_67
    :goto_67
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

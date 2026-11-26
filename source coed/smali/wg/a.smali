###### Class wg.a (wg.a)
.class public final Lwg/a;
.super Ljava/lang/Object;


# static fields
.field public static final d:Lcc/n;

.field public static final e:Lcc/n;

.field public static final f:Lcc/n;

.field public static final g:Lcc/n;

.field public static final h:Lcc/n;

.field public static final i:Lcc/n;

.field public static final j:Lcc/n;


# instance fields
.field public final a:Log/a0$a;

.field public final b:Lvg/g0;

.field public final c:Lhh/o;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/e;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lah/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lwg/a;->d:Lcc/n;

    new-instance v0, Lcg/y;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lcg/y;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lwg/a;->e:Lcc/n;

    new-instance v0, Lbg/b;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lbg/b;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lwg/a;->f:Lcc/n;

    new-instance v0, Lbg/c;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lbg/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lwg/a;->g:Lcc/n;

    new-instance v0, Ldh/c;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ldh/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lwg/a;->h:Lcc/n;

    new-instance v0, Lgh/j;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lgh/j;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lwg/a;->i:Lcc/n;

    new-instance v0, Lag/d;

    const/16 v1, 0x17

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lwg/a;->j:Lcc/n;

    return-void
.end method

.method public constructor <init>(Log/a0$a;Lvg/g0;Lhh/o;)V
    .registers 7

    const-wide v0, 0x29d100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x29d800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x29dc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwg/a;->a:Log/a0$a;

    iput-object p2, p0, Lwg/a;->b:Lvg/g0;

    iput-object p3, p0, Lwg/a;->c:Lhh/o;

    return-void
.end method

.method public static final a(Lwg/a;Lng/e;Lhh/n;)Z
    .registers 13

    iget-object v0, p0, Lwg/a;->a:Log/a0$a;

    iget-boolean v0, v0, Log/a0$a;->k:Z

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto/16 :goto_84

    :cond_9
    iget-object v2, p0, Lwg/a;->b:Lvg/g0;

    iget-object p0, p1, Lng/e;->b:Ljava/lang/String;

    if-nez p0, :cond_11

    iget-object p0, p1, Lng/e;->a:Ljava/lang/String;

    :cond_11
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x3c0f00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x3c1900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x3c1e00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x3c2200000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x3c2900000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcc/j;

    invoke-direct {v6, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v3, 0x3c4000000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, p0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x3

    new-array p0, p0, [Lcc/j;

    aput-object v5, p0, v1

    const/4 v9, 0x1

    aput-object v6, p0, v9

    const/4 v0, 0x2

    aput-object v3, p0, v0

    invoke-static {p0}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v3

    const/4 v6, 0x0

    const/16 v8, 0x2e

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v8}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x7b

    invoke-static {p0, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_7d

    goto :goto_7e

    :cond_7d
    move-object p0, v2

    :goto_7e
    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_85

    :goto_84
    return v1

    :cond_85
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_8a
    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p0}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object p0
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_90} :catch_9e

    :try_start_90
    new-instance v0, Lvg/c;

    invoke-direct {v0, p0, p1, v1}, Lvg/c;-><init>(Landroid/util/JsonReader;Lng/e;Ljava/util/ArrayList;)V

    invoke-static {p0, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_9a
    .catchall {:try_start_90 .. :try_end_9a} :catchall_a1

    :try_start_9a
    invoke-virtual {p0}, Landroid/util/JsonReader;->close()V
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_9a .. :try_end_9d} :catch_9e

    goto :goto_ac

    :catch_9e
    move-exception v0

    move-object p0, v0

    goto :goto_a9

    :catchall_a1
    move-exception v0

    move-object v3, v0

    :try_start_a3
    throw v3
    :try_end_a4
    .catchall {:try_start_a3 .. :try_end_a4} :catchall_a4

    :catchall_a4
    move-exception v0

    :try_start_a5
    invoke-static {p0, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_a9
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_a9} :catch_9e

    :goto_a9
    invoke-static {p0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_ac
    invoke-virtual {p2, v1, p1}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v9

    return p0
.end method

###### Class wg.a.C0385a (wg.a$a)
.class public final Lwg/a$a;
.super Lwg/a$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lwg/a;


# direct methods
.method public constructor <init>(Lwg/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lwg/a$a;->a:Lwg/a;

    invoke-direct {p0}, Lwg/a$e;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Collection;Lhh/n;)Z
    .registers 8

    const-wide v0, 0x2b0900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x2b1200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lkotlin/jvm/internal/w;

    invoke-direct {v0}, Lkotlin/jvm/internal/w;-><init>()V

    iget-object v1, p0, Lwg/a$a;->a:Lwg/a;

    iget-object v2, v1, Lwg/a;->c:Lhh/o;

    iget-object v2, v2, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v3, v1, Lwg/a;->a:Log/a0$a;

    iget-object v3, v3, Log/a0$a;->d:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": batch not supported, fallback to per-channel (all data)\u2026"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Lah/e2;->a:Lah/e2;

    check-cast p1, Ljava/lang/Iterable;

    new-instance v3, Ldc/r;

    invoke-direct {v3, p1}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance p1, Ljh/f;

    const/4 v4, 0x2

    invoke-direct {p1, v1, p2, v0, v4}, Ljh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object p2, Lkg/g3;->N0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_4f

    const/4 p2, 0x6

    goto :goto_50

    :cond_4f
    const/4 p2, 0x2

    :goto_50
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, p1, p2}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    iget-boolean p1, v0, Lkotlin/jvm/internal/w;->a:Z

    return p1
.end method

###### Class wg.a.b (wg.a$b)
.class public final Lwg/a$b;
.super Lwg/a$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lwg/a;


# direct methods
.method public constructor <init>(Lwg/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lwg/a$b;->a:Lwg/a;

    invoke-direct {p0}, Lwg/a$e;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Collection;Lhh/n;)Z
    .registers 28

    const-wide v0, 0x2a5600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x2a5f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v1, p0

    iget-object v3, v1, Lwg/a$b;->a:Lwg/a;

    iget-object v0, v3, Lwg/a;->c:Lhh/o;

    iget-object v0, v0, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v4, v3, Lwg/a;->a:Log/a0$a;

    iget-object v4, v4, Log/a0$a;->d:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": trying period-based batch\u2026"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-static {v4}, Ldc/a0;->c(I)I

    move-result v4

    const/16 v5, 0x10

    if-ge v4, v5, :cond_44

    const/16 v4, 0x10

    :cond_44
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_64

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lng/e;

    iget-object v8, v7, Lng/e;->b:Ljava/lang/String;

    if-nez v8, :cond_60

    iget-object v8, v7, Lng/e;->a:Ljava/lang/String;

    :cond_60
    invoke-interface {v5, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4d

    :cond_64
    new-instance v4, Lkotlin/jvm/internal/w;

    invoke-direct {v4}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v6, Lah/k3;

    const/4 v7, 0x4

    invoke-direct {v6, v7}, Lah/k3;-><init>(I)V

    invoke-static {v0, v6}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->p0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/16 v6, 0x32

    invoke-static {v0, v6}, Ldc/s;->T(Ljava/lang/Iterable;I)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v0, 0x0

    const/4 v10, 0x0

    :goto_87
    if-ge v10, v8, :cond_256

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v12, v0, 0x1

    if-ltz v0, :cond_251

    check-cast v11, Ljava/util/List;

    check-cast v11, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_a0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_c4

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    const/16 p1, 0x0

    move-object v9, v15

    check-cast v9, Lng/e;

    iget-boolean v13, v9, Lng/e;->k:Z

    move/from16 v16, v8

    if-eqz v13, :cond_c0

    iget-wide v7, v9, Lng/e;->l:J

    const-wide/16 v17, 0x0

    cmp-long v9, v7, v17

    if-lez v9, :cond_c0

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c0
    move/from16 v8, v16

    const/4 v7, 0x4

    goto :goto_a0

    :cond_c4
    move/from16 v16, v8

    const/16 p1, 0x0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_d4

    const/4 v7, 0x0

    goto :goto_fa

    :cond_d4
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    iget-wide v7, v7, Lng/e;->l:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    :cond_e0
    :goto_e0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_fa

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    iget-wide v8, v8, Lng/e;->l:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Long;->compareTo(Ljava/lang/Object;)I

    move-result v9

    if-gez v9, :cond_e0

    move-object v7, v8

    goto :goto_e0

    :cond_fa
    :goto_fa
    const/4 v0, 0x3

    if-eqz v7, :cond_102

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_10a

    :cond_102
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    :goto_10a
    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v17, Lag/g0;->a:J

    add-long v14, v14, v17

    sub-long/2addr v14, v7

    const-wide/16 v7, 0x3e8

    div-long/2addr v14, v7

    long-to-int v9, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v17, Lag/g0;->a:J

    add-long v14, v14, v17

    const/16 v17, 0x1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v18

    add-long v18, v18, v14

    div-long v7, v18, v7

    long-to-int v8, v7

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v11}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v14

    invoke-direct {v7, v14}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_13d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_153

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lng/e;

    iget-object v15, v14, Lng/e;->b:Ljava/lang/String;

    if-nez v15, :cond_14f

    iget-object v15, v14, Lng/e;->a:Ljava/lang/String;

    :cond_14f
    invoke-virtual {v7, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13d

    :cond_153
    sget-object v11, Lag/g0;->c:Lcc/n;

    const-wide v14, 0x2a6800000000L

    invoke-static {v14, v15}, Lxa/k;->a(J)Ljava/lang/String;

    iget-object v11, v3, Lwg/a;->b:Lvg/g0;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v14, 0x3c4600000000L

    invoke-static {v14, v15, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v14, 0x3c5100000000L

    invoke-static {v14, v15, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x3

    const-wide v0, 0x3c5600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, v14, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x3c5a00000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v13, 0x3c6100000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lcc/j;

    invoke-direct {v14, v0, v13}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v13, v1

    const-wide v0, 0x3c8000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v9, Lcc/j;

    invoke-direct {v9, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x3c8500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v8, Lcc/j;

    invoke-direct {v8, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x4

    new-array v0, v1, [Lcc/j;

    aput-object v13, v0, p1

    aput-object v14, v0, v17

    const/4 v13, 0x2

    aput-object v9, v0, v13

    aput-object v8, v0, v15

    invoke-static {v0}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1f7

    const-wide v8, 0x3c8800000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v13, 0x3c9500000000L

    invoke-static {v13, v14, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const/16 v22, 0x0

    const/16 v23, 0x3e

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v18, v7

    invoke-static/range {v18 .. v23}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f7
    const/16 v22, 0x0

    const/16 v24, 0x2e

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    move-object/from16 v19, v0

    move-object/from16 v18, v11

    invoke-static/range {v18 .. v24}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v0

    const/16 v7, 0x7b

    invoke-static {v0, v7}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    if-eqz v7, :cond_212

    goto :goto_213

    :cond_212
    const/4 v0, 0x0

    :goto_213
    if-eqz v0, :cond_250

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_250

    :try_start_21b
    sget-object v7, Lag/k;->a:Lcc/n;

    invoke-static {v0}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object v7
    :try_end_221
    .catch Ljava/lang/Exception; {:try_start_21b .. :try_end_221} :catch_241

    :try_start_221
    new-instance v0, Lwg/b;
    :try_end_223
    .catchall {:try_start_221 .. :try_end_223} :catchall_237

    move-object/from16 v8, p2

    :try_start_225
    invoke-direct {v0, v7, v5, v4, v8}, Lwg/b;-><init>(Landroid/util/JsonReader;Ljava/util/LinkedHashMap;Lkotlin/jvm/internal/w;Lhh/n;)V

    invoke-static {v7, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_22d
    .catchall {:try_start_225 .. :try_end_22d} :catchall_234

    :try_start_22d
    invoke-virtual {v7}, Landroid/util/JsonReader;->close()V
    :try_end_230
    .catch Ljava/lang/Exception; {:try_start_22d .. :try_end_230} :catch_231

    goto :goto_248

    :catch_231
    move-exception v0

    :goto_232
    const/4 v7, 0x0

    goto :goto_245

    :catchall_234
    move-exception v0

    :goto_235
    move-object v9, v0

    goto :goto_23b

    :catchall_237
    move-exception v0

    move-object/from16 v8, p2

    goto :goto_235

    :goto_23b
    :try_start_23b
    throw v9
    :try_end_23c
    .catchall {:try_start_23b .. :try_end_23c} :catchall_23c

    :catchall_23c
    move-exception v0

    :try_start_23d
    invoke-static {v7, v9}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_241
    .catch Ljava/lang/Exception; {:try_start_23d .. :try_end_241} :catch_231

    :catch_241
    move-exception v0

    move-object/from16 v8, p2

    goto :goto_232

    :goto_245
    invoke-static {v0, v7}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_248
    move-object/from16 v1, p0

    move v0, v12

    move/from16 v8, v16

    const/4 v7, 0x4

    goto/16 :goto_87

    :cond_250
    return p1

    :cond_251
    const/4 v7, 0x0

    invoke-static {}, Ldc/l;->N()V

    throw v7

    :cond_256
    iget-boolean v0, v4, Lkotlin/jvm/internal/w;->a:Z

    return v0
.end method

###### Class wg.b (wg.b)
.class public final synthetic Lwg/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Landroid/util/JsonReader;

.field public final synthetic b:Ljava/util/LinkedHashMap;

.field public final synthetic c:Lkotlin/jvm/internal/w;

.field public final synthetic d:Lhh/n;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/util/LinkedHashMap;Lkotlin/jvm/internal/w;Lhh/n;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwg/b;->a:Landroid/util/JsonReader;

    iput-object p2, p0, Lwg/b;->b:Ljava/util/LinkedHashMap;

    iput-object p3, p0, Lwg/b;->c:Lkotlin/jvm/internal/w;

    iput-object p4, p0, Lwg/b;->d:Lhh/n;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x2a9600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x2a9d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v5, p0, Lwg/b;->a:Landroid/util/JsonReader;

    if-eqz v0, :cond_2f

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v3, Loh/p;

    const/4 v8, 0x1

    iget-object v4, p0, Lwg/b;->b:Ljava/util/LinkedHashMap;

    iget-object v6, p0, Lwg/b;->c:Lkotlin/jvm/internal/w;

    iget-object v7, p0, Lwg/b;->d:Lhh/n;

    invoke-direct/range {v3 .. v8}, Loh/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V

    invoke-static {v5, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_4f

    :cond_2f
    const-wide v0, 0x2aa000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    invoke-virtual {v5}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_4f

    :cond_42
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x2aa500000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v5}, Landroid/util/JsonReader;->skipValue()V

    :goto_4f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class wg.a.c (wg.a$c)
.class public final Lwg/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# direct methods
.method public static a(Ljava/util/List;Lng/e;Ljava/util/ArrayList;)V
    .registers 16

    const-wide v0, 0x2aad00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x2ab100000000L    # 2.31912919994595E-310

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x2ab900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1e
    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    sget-object v1, Lwg/a;->d:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v1

    sget-object v3, Lwg/a;->e:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    invoke-static {v2, v3}, Lag/h0;->A(ILjava/lang/String;)I

    move-result v2

    sget-object v3, Lwg/a;->f:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_60

    goto :goto_1e

    :cond_60
    sget-object v4, Lwg/a;->g:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lwg/a;->h:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lwg/a;->i:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lwg/a;->j:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_1e

    if-nez v2, :cond_a6

    goto/16 :goto_1e

    :cond_a6
    new-instance v7, Lfg/c;

    int-to-long v8, v1

    const-wide/16 v10, 0x3e8

    mul-long v8, v8, v10

    int-to-long v1, v2

    mul-long v10, v10, v1

    iget-object v12, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct/range {v7 .. v12}, Lfg/c;-><init>(JJLjava/lang/String;)V

    iput-object v3, v7, Lfg/c;->a:Ljava/lang/String;

    iput-object v4, v7, Lfg/c;->b:Ljava/lang/String;

    if-eqz v5, :cond_c5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v7, Lfg/c;->e:Ljava/util/List;

    :cond_c5
    if-eqz v6, :cond_d1

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v7, Lfg/c;->d:Ljava/util/List;

    :cond_d1
    if-eqz v0, :cond_dd

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v7, Lfg/c;->c:Ljava/util/List;

    :cond_dd
    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1e

    :cond_e2
    return-void
.end method

.method public static b(Lvg/g0;Lng/e;JJ)Ljava/util/ArrayList;
    .registers 26

    move-object/from16 v0, p1

    const-wide v1, 0x2abe00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x2ac200000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v0, Lng/e;->b:Ljava/lang/String;

    if-nez v2, :cond_1f

    iget-object v2, v0, Lng/e;->a:Ljava/lang/String;

    :cond_1f
    new-instance v4, Luc/i;

    move-wide/from16 v5, p2

    move-wide/from16 v7, p4

    invoke-direct {v4, v5, v6, v7, v8}, Luc/i;-><init>(JJ)V

    const-wide/32 v5, 0x2932e00

    invoke-static {v4, v5, v6}, Luc/j;->v(Luc/i;J)Luc/g;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Luc/g;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3c
    move-object v6, v4

    check-cast v6, Luc/h;

    iget-boolean v6, v6, Luc/h;->c:Z

    if-eqz v6, :cond_5b

    move-object v6, v4

    check-cast v6, Luc/h;

    invoke-virtual {v6}, Luc/h;->nextLong()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v6, v7}, Lvh/j1;->b(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcc/j;

    invoke-direct {v7, v8, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3c

    :cond_5b
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    :cond_6b
    :goto_6b
    if-ge v9, v7, :cond_84

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    move-object v11, v10

    check-cast v11, Lcc/j;

    iget-object v11, v11, Lcc/j;->b:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v4, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6b

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6b

    :cond_84
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x0

    :goto_92
    if-ge v7, v5, :cond_a4

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v7, v7, 0x1

    check-cast v9, Lcc/j;

    iget-object v9, v9, Lcc/j;->b:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_92

    :cond_a4
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_a9
    if-ge v6, v5, :cond_124

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ljava/lang/String;

    const-wide v9, 0x2aca00000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x2acf00000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x2ad300000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v12, 0x2ada00000000L

    invoke-static {v12, v13, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Lcc/j;

    invoke-direct {v12, v9, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x2af000000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x2af600000000L

    invoke-static {v13, v14, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v13, Lcc/j;

    invoke-direct {v13, v9, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v7, 0x4

    new-array v7, v7, [Lcc/j;

    aput-object v11, v7, v8

    const/4 v9, 0x1

    aput-object v12, v7, v9

    const/4 v9, 0x2

    aput-object v10, v7, v9

    const/4 v9, 0x3

    aput-object v13, v7, v9

    invoke-static {v7}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v15

    new-instance v7, Lah/m3;

    const/16 v9, 0xc

    invoke-direct {v7, v9, v0, v1}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v18, 0x0

    const/16 v19, 0x1c

    const/16 v17, 0x0

    move-object/from16 v14, p0

    move-object/from16 v16, v7

    invoke-static/range {v14 .. v19}, Lvg/g0;->o(Lvg/g0;Ljava/util/LinkedHashMap;Lpc/l;IZI)V

    goto :goto_a9

    :cond_124
    return-object v1
.end method

###### Class wg.a.d (wg.a$d)
.class public final Lwg/a$d;
.super Lwg/a$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final synthetic a:Lwg/a;


# direct methods
.method public constructor <init>(Lwg/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lwg/a$d;->a:Lwg/a;

    invoke-direct {p0}, Lwg/a$e;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Collection;Lhh/n;)Z
    .registers 14

    const-wide v0, 0x29a000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x29a900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_20

    const/16 v0, 0x10

    :cond_20
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lng/e;

    iget-object v5, v4, Lng/e;->b:Ljava/lang/String;

    if-nez v5, :cond_3c

    iget-object v5, v4, Lng/e;->a:Ljava/lang/String;

    :cond_3c
    invoke-interface {v1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_29

    :cond_40
    new-instance v0, Lkotlin/jvm/internal/w;

    invoke-direct {v0}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, p0, Lwg/a$d;->a:Lwg/a;

    iget-object v5, v4, Lwg/a;->b:Lvg/g0;

    new-instance v6, Lwg/d;

    invoke-direct {v6, v1, v0, v3, p2}, Lwg/d;-><init>(Ljava/util/LinkedHashMap;Lkotlin/jvm/internal/w;Ljava/util/ArrayList;Lhh/n;)V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v7, 0x3a3d00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v7, 0x3a4000000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v7, 0x3a4500000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcc/j;

    invoke-direct {v7, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v8, 0x3a4900000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v8, 0x3a5000000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Lcc/j;

    invoke-direct {v8, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x3a5d00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v9, 0x3a6400000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    new-array v1, v1, [Lcc/j;

    const/4 v2, 0x0

    aput-object v7, v1, v2

    const/4 v2, 0x1

    aput-object v8, v1, v2

    const/4 v2, 0x2

    aput-object v3, v1, v2

    invoke-static {v1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v1

    new-instance v10, Lgh/h;

    const/16 v2, 0xb

    invoke-direct {v10, v6, v2}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v7, 0x1

    move-object v6, v1

    invoke-virtual/range {v5 .. v10}, Lvg/g0;->d(Ljava/util/LinkedHashMap;ZZZLpc/l;)V

    new-instance v1, Lah/u1;

    check-cast p1, Ljava/util/ArrayList;

    const/16 v2, 0xf

    invoke-direct {v1, p1, v2}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    new-instance p1, Lcc/n;

    invoke-direct {p1, v1}, Lcc/n;-><init>(Lpc/a;)V

    iget-boolean v1, v0, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v1, :cond_116

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_116

    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v1, 0x29b200000000L

    invoke-static {v1, v2}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v1, Lwg/a$b;

    invoke-direct {v1, v4}, Lwg/a$b;-><init>(Lwg/a;)V

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1, v2, p2}, Lwg/a$b;->a(Ljava/util/Collection;Lhh/n;)Z

    move-result v1

    if-nez v1, :cond_116

    const-wide v1, 0x29ba00000000L

    invoke-static {v1, v2}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v1, Lwg/a$a;

    invoke-direct {v1, v4}, Lwg/a$a;-><init>(Lwg/a;)V

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v1, p1, p2}, Lwg/a$a;->a(Ljava/util/Collection;Lhh/n;)Z

    :cond_116
    iget-boolean p1, v0, Lkotlin/jvm/internal/w;->a:Z

    return p1
.end method

###### Class wg.a.e (wg.a$e)
.class public abstract Lwg/a$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "e"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/util/Collection;Lhh/n;)Z
.end method

###### Class wg.a.f (wg.a$f)
.class public final synthetic Lwg/a$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "f"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Landroid/util/JsonToken;->values()[Landroid/util/JsonToken;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Landroid/util/JsonToken;->BEGIN_ARRAY:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    sput-object v0, Lwg/a$f;->a:[I

    return-void
.end method

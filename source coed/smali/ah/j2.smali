###### Class ah.j2 (ah.j2)
.class public final Lah/j2;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lag/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/x<",
            "Lfh/j;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:Lag/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/x<",
            "Lhh/y;",
            ">;"
        }
    .end annotation
.end field

.field public static final c:Ljava/lang/Object;

.field public static final d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final e:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lag/x;

    new-instance v1, Lah/m0;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lah/m0;-><init>(I)V

    invoke-direct {v0, v1}, Lag/x;-><init>(Lpc/a;)V

    sput-object v0, Lah/j2;->a:Lag/x;

    new-instance v0, Lag/x;

    new-instance v1, Lah/q0;

    invoke-direct {v1, v2}, Lah/q0;-><init>(I)V

    invoke-direct {v0, v1}, Lag/x;-><init>(Lpc/a;)V

    sput-object v0, Lah/j2;->b:Lag/x;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lah/j2;->c:Ljava/lang/Object;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lah/j2;->d:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lah/j2;->e:Ljava/util/HashSet;

    return-void
.end method

.method public static a()V
    .registers 2

    sget-object v0, Lah/j2;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lah/j2;->d:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_c

    monitor-exit v0

    return-void

    :catchall_c
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static b(Lng/e;JLpc/p;)Z
    .registers 11

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p0, p1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    const-wide/32 v1, 0x12e1fc0

    if-eqz p2, :cond_104

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1b

    goto/16 :goto_104

    :cond_1b
    iget-object p2, p0, Lng/e;->f:Lng/c;

    if-eqz p2, :cond_29

    iget-object p2, p2, Lng/c;->a:Log/i;

    if-eqz p2, :cond_29

    iget p2, p2, Log/i;->a:I

    goto :goto_2a

    :catchall_26
    move-exception p1

    goto/16 :goto_148

    :cond_29
    const/4 p2, 0x0

    :goto_2a
    invoke-virtual {p0}, Lng/e;->p()J

    move-result-wide v3

    invoke-static {p1, p0, v3, v4}, Lhh/f0;->b(Ljava/util/List;Lng/e;J)Lwc/f;

    move-result-object p1

    new-instance v3, Lah/h2;

    invoke-direct {v3, p2, v0}, Lah/h2;-><init>(II)V

    new-instance p2, Ljg/w;

    const/4 v4, 0x6

    invoke-direct {p2, v3, v4}, Ljg/w;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lwc/t;

    invoke-direct {v3, p1, p2}, Lwc/t;-><init>(Lwc/h;Lpc/l;)V

    invoke-static {v3}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_77

    sget-object p1, Lah/j2;->c:Ljava/lang/Object;

    monitor-enter p1
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4f} :catch_12f
    .catchall {:try_start_1 .. :try_end_4f} :catchall_26

    :try_start_4f
    sget-object p2, Lah/j2;->d:Ljava/util/HashMap;

    iget-object p3, p0, Lng/e;->a:Ljava/lang/String;

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    add-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_66
    .catchall {:try_start_4f .. :try_end_66} :catchall_74

    :try_start_66
    monitor-exit p1
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_67} :catch_12f
    .catchall {:try_start_66 .. :try_end_67} :catchall_26

    monitor-enter p1

    :try_start_68
    sget-object p2, Lah/j2;->e:Ljava/util/HashSet;

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_6f
    .catchall {:try_start_68 .. :try_end_6f} :catchall_71

    monitor-exit p1

    return v0

    :catchall_71
    move-exception p0

    monitor-exit p1

    throw p0

    :catchall_74
    move-exception p2

    :try_start_75
    monitor-exit p1

    throw p2

    :cond_77
    sget-object p2, Lah/s0;->a:Lfg/b;

    if-eqz p2, :cond_7c

    goto :goto_7d

    :cond_7c
    const/4 p2, 0x0

    :goto_7d
    iget-object v1, p0, Lng/e;->a:Ljava/lang/String;

    const/16 v2, 0x18

    const/4 v3, 0x1

    invoke-static {p2, v1, p1, v3, v2}, Lfg/b;->d(Lfg/b;Ljava/lang/String;Ljava/util/List;ZI)V

    sget-object p2, Lsh/p3;->v:Landroid/util/LruCache;

    iget-object p2, p0, Lng/e;->a:Ljava/lang/String;

    sget-object v1, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-virtual {v1, p2}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p2, Lag/g0;->c:Lcc/n;

    const-wide v1, 0x161800000000L

    invoke-static {v1, v2}, Lxa/k;->a(J)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_fe

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lfg/c;

    iget-wide v1, p2, Lfg/c;->g:J

    :cond_ac
    :goto_ac
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lfg/c;

    iget-wide v4, p2, Lfg/c;->g:J

    cmp-long p2, v1, v4

    if-lez p2, :cond_ac

    move-wide v1, v4

    goto :goto_ac

    :cond_c0
    iget-boolean p1, p0, Lng/e;->k:Z

    if-eqz p1, :cond_ef

    invoke-virtual {p0}, Lng/e;->p()J

    move-result-wide p1

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v4

    add-long/2addr p1, v4

    cmp-long v4, v1, p1

    if-lez v4, :cond_ef

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double p1, p1, v4

    double-to-long p1, p1

    new-instance v4, Lah/i2;

    invoke-direct {v4, p0, v1, v2, p3}, Lah/i2;-><init>(Lng/e;JLpc/p;)V

    invoke-static {p1, p2, v4}, Lag/g0;->c(JLpc/a;)V
    :try_end_ef
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_ef} :catch_12f
    .catchall {:try_start_75 .. :try_end_ef} :catchall_26

    :cond_ef
    sget-object p1, Lah/j2;->c:Ljava/lang/Object;

    monitor-enter p1

    :try_start_f2
    sget-object p2, Lah/j2;->e:Ljava/util/HashSet;

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_f9
    .catchall {:try_start_f2 .. :try_end_f9} :catchall_fb

    monitor-exit p1

    return v3

    :catchall_fb
    move-exception p0

    monitor-exit p1

    throw p0

    :cond_fe
    :try_start_fe
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1

    :cond_104
    :goto_104
    sget-object p1, Lah/j2;->c:Ljava/lang/Object;

    monitor-enter p1
    :try_end_107
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_107} :catch_12f
    .catchall {:try_start_fe .. :try_end_107} :catchall_26

    :try_start_107
    sget-object p2, Lah/j2;->d:Ljava/util/HashMap;

    iget-object p3, p0, Lng/e;->a:Ljava/lang/String;

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    add-long/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_11e
    .catchall {:try_start_107 .. :try_end_11e} :catchall_12c

    :try_start_11e
    monitor-exit p1
    :try_end_11f
    .catch Ljava/lang/Exception; {:try_start_11e .. :try_end_11f} :catch_12f
    .catchall {:try_start_11e .. :try_end_11f} :catchall_26

    monitor-enter p1

    :try_start_120
    sget-object p2, Lah/j2;->e:Ljava/util/HashSet;

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_127
    .catchall {:try_start_120 .. :try_end_127} :catchall_129

    monitor-exit p1

    return v0

    :catchall_129
    move-exception p0

    monitor-exit p1

    throw p0

    :catchall_12c
    move-exception p2

    :try_start_12d
    monitor-exit p1

    throw p2
    :try_end_12f
    .catch Ljava/lang/Exception; {:try_start_12d .. :try_end_12f} :catch_12f
    .catchall {:try_start_12d .. :try_end_12f} :catchall_26

    :catch_12f
    :try_start_12f
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide p1, 0x161c00000000L

    invoke-static {p1, p2}, Lxa/k;->a(J)Ljava/lang/String;
    :try_end_139
    .catchall {:try_start_12f .. :try_end_139} :catchall_26

    sget-object p1, Lah/j2;->c:Ljava/lang/Object;

    monitor-enter p1

    :try_start_13c
    sget-object p2, Lah/j2;->e:Ljava/util/HashSet;

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_143
    .catchall {:try_start_13c .. :try_end_143} :catchall_145

    monitor-exit p1

    return v0

    :catchall_145
    move-exception p0

    monitor-exit p1

    throw p0

    :goto_148
    sget-object p2, Lah/j2;->c:Ljava/lang/Object;

    monitor-enter p2

    :try_start_14b
    sget-object p3, Lah/j2;->e:Ljava/util/HashSet;

    iget-object p0, p0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p3, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    :try_end_152
    .catchall {:try_start_14b .. :try_end_152} :catchall_154

    monitor-exit p2

    throw p1

    :catchall_154
    move-exception p0

    monitor-exit p2

    throw p0
.end method

.method public static c(JLng/e;)Z
    .registers 14

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x160900000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p2}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_12

    goto :goto_3d

    :cond_12
    iget-object v3, v1, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_17

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    :goto_18
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x161100000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-wide v4, 0x161600000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_3d

    :cond_37
    invoke-virtual {v1}, Log/m;->g()Lpc/p;

    move-result-object v0

    if-nez v0, :cond_3e

    :goto_3d
    return v2

    :cond_3e
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    sget-object v1, Lah/j2;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_4a
    sget-object v5, Lah/j2;->d:Ljava/util/HashMap;

    iget-object v6, p2, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    if-eqz v6, :cond_67

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6
    :try_end_5a
    .catchall {:try_start_4a .. :try_end_5a} :catchall_65

    sub-long v6, v3, v6

    const-wide/32 v8, 0x1b7740

    cmp-long v10, v6, v8

    if-gez v10, :cond_67

    monitor-exit v1

    return v2

    :catchall_65
    move-exception p0

    goto :goto_9b

    :cond_67
    :try_start_67
    sget-object v6, Lah/j2;->e:Ljava/util/HashSet;

    iget-object v7, p2, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6
    :try_end_6f
    .catchall {:try_start_67 .. :try_end_6f} :catchall_65

    if-nez v6, :cond_73

    monitor-exit v1

    return v2

    :cond_73
    :try_start_73
    iget-object v6, p2, Lng/e;->a:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_7e
    .catchall {:try_start_73 .. :try_end_7e} :catchall_65

    monitor-exit v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_92

    invoke-static {p2, p0, p1, v0}, Lah/j2;->b(Lng/e;JLpc/p;)Z

    move-result p0

    return p0

    :cond_92
    new-instance v1, Lah/g2;

    invoke-direct {v1, p2, p0, p1, v0}, Lah/g2;-><init>(Lng/e;JLpc/p;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    return v2

    :goto_9b
    monitor-exit v1

    throw p0
.end method

###### Class ah.g2 (ah.g2)
.class public final synthetic Lah/g2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:J

.field public final synthetic c:Lpc/p;


# direct methods
.method public synthetic constructor <init>(Lng/e;JLpc/p;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/g2;->a:Lng/e;

    iput-wide p2, p0, Lah/g2;->b:J

    iput-object p4, p0, Lah/g2;->c:Lpc/p;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    sget-object v0, Lah/j2;->a:Lag/x;

    iget-object v0, p0, Lah/g2;->a:Lng/e;

    iget-wide v1, p0, Lah/g2;->b:J

    iget-object v3, p0, Lah/g2;->c:Lpc/p;

    invoke-static {v0, v1, v2, v3}, Lah/j2;->b(Lng/e;JLpc/p;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.i2 (ah.i2)
.class public final synthetic Lah/i2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:J

.field public final synthetic c:Lpc/p;


# direct methods
.method public synthetic constructor <init>(Lng/e;JLpc/p;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/i2;->a:Lng/e;

    iput-wide p2, p0, Lah/i2;->b:J

    iput-object p4, p0, Lah/i2;->c:Lpc/p;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    iget-object v0, p0, Lah/i2;->c:Lpc/p;

    iget-wide v1, p0, Lah/i2;->b:J

    :goto_4
    iget-object v3, p0, Lah/i2;->a:Lng/e;

    invoke-virtual {v3}, Lng/e;->p()J

    move-result-wide v4

    const/4 v6, 0x2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v6

    add-long/2addr v6, v4

    cmp-long v4, v1, v6

    if-lez v4, :cond_c9

    :try_start_18
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    if-eqz v5, :cond_c9

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2f

    goto/16 :goto_c9

    :cond_2f
    iget-object v5, v3, Lng/e;->f:Lng/c;

    if-eqz v5, :cond_3a

    iget-object v5, v5, Lng/c;->a:Log/i;

    if-eqz v5, :cond_3a

    iget v5, v5, Log/i;->a:I

    goto :goto_3b

    :cond_3a
    const/4 v5, 0x0

    :goto_3b
    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_42
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_69

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfg/c;

    sget-object v8, Lah/j2;->b:Lag/x;

    iget-object v8, v8, Lag/x;->b:Lag/x$a;

    invoke-virtual {v8}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lhh/y;

    invoke-virtual {v8, v7}, Lhh/y;->b(Lfg/c;)V

    sget-object v8, Lah/j2;->a:Lag/x;

    iget-object v8, v8, Lag/x;->b:Lag/x$a;

    invoke-virtual {v8}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lfh/j;

    invoke-virtual {v8, v7, v5}, Lfh/j;->c(Lfg/c;I)V

    goto :goto_42

    :cond_69
    sget-object v5, Lah/s0;->a:Lfg/b;

    if-eqz v5, :cond_6e

    goto :goto_6f

    :cond_6e
    const/4 v5, 0x0

    :goto_6f
    iget-object v6, v3, Lng/e;->a:Ljava/lang/String;

    const/4 v7, 0x1

    const/16 v8, 0x18

    invoke-static {v5, v6, v4, v7, v8}, Lfg/b;->d(Lfg/b;Ljava/lang/String;Ljava/util/List;ZI)V

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lfg/c;

    iget-wide v5, v5, Lfg/c;->g:J

    :cond_8b
    :goto_8b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lfg/c;

    iget-wide v7, v7, Lfg/c;->g:J

    cmp-long v9, v5, v7

    if-lez v9, :cond_8b

    move-wide v5, v7

    goto :goto_8b

    :cond_9f
    sget-object v4, Lag/g0;->c:Lcc/n;

    const-wide v7, 0x162000000000L

    invoke-static {v7, v8}, Lxa/k;->a(J)Ljava/lang/String;

    cmp-long v4, v5, v1

    if-gez v4, :cond_c9

    sget-object v1, Lsh/p3;->v:Landroid/util/LruCache;

    iget-object v1, v3, Lng/e;->a:Ljava/lang/String;

    sget-object v2, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-virtual {v2, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-wide v1, v5

    goto/16 :goto_4

    :cond_b9
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
    :try_end_bf
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_bf} :catch_bf

    :catch_bf
    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x162400000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    :cond_c9
    :goto_c9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

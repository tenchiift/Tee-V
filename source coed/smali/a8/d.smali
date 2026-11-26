###### Class a8.d (a8.d)
.class public La8/d;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Ljava/lang/ClassLoader;

.field public static volatile b:Ljava/lang/Thread;


# direct methods
.method public static a(III[I[I)V
    .registers 5

    sub-int/2addr p2, p1

    invoke-static {p3, p1, p4, p0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public static b(III[Ljava/lang/Object;[Ljava/lang/Object;)V
    .registers 5

    sub-int/2addr p2, p1

    invoke-static {p3, p1, p4, p0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public static c([BII[BI)V
    .registers 5

    sub-int/2addr p4, p2

    invoke-static {p0, p2, p3, p1, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public static d(III[Ljava/lang/Object;[Ljava/lang/Object;)V
    .registers 7

    and-int/lit8 v0, p2, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 p0, 0x0

    :cond_6
    and-int/lit8 p2, p2, 0x8

    if-eqz p2, :cond_b

    array-length p1, p3

    :cond_b
    sub-int/2addr p1, p0

    invoke-static {p3, p0, p4, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public static e([BI[BI)V
    .registers 5

    const/4 v0, 0x0

    sub-int/2addr p3, p1

    invoke-static {p0, p1, p2, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public static f(I[BI)[B
    .registers 4

    array-length v0, p1

    invoke-static {p2, v0}, La8/d;->h(II)V

    invoke-static {p1, p0, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0
.end method

.method public static g([Ljava/lang/Object;II)[Ljava/lang/Object;
    .registers 4

    array-length v0, p0

    invoke-static {p2, v0}, La8/d;->h(II)V

    invoke-static {p0, p1, p2}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final h(II)V
    .registers 6

    if-gt p0, p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    const-string v1, ") is greater than size ("

    const-string v2, ")."

    const-string v3, "toIndex ("

    invoke-static {v3, p0, v1, p1, v2}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final i(D)I
    .registers 10

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    goto :goto_13

    :cond_8
    int-to-double v2, v1

    int-to-double v4, v1

    const/4 v0, 0x2

    int-to-double v6, v0

    mul-double v4, v4, v6

    add-double/2addr v4, v2

    cmpg-double v0, p0, v4

    if-gtz v0, :cond_14

    :goto_13
    return v1

    :cond_14
    const v0, 0x7fffffff

    int-to-double v1, v0

    const/high16 v3, 0x40000000    # 2.0f

    int-to-double v3, v3

    mul-double v3, v3, v6

    add-double/2addr v3, v1

    cmpl-double v1, p0, v3

    if-ltz v1, :cond_24

    const/4 p0, -0x1

    return p0

    :cond_24
    const-wide v1, 0x41dfffffffc00000L    # 2.147483647E9

    cmpg-double v3, p0, v1

    if-gtz v3, :cond_2f

    double-to-int p0, p0

    return p0

    :cond_2f
    int-to-double v1, v0

    sub-double/2addr p0, v1

    double-to-int p0, p0

    add-int/2addr p0, v0

    return p0
.end method

.method public static j([Ljava/lang/Object;Led/z;)V
    .registers 4

    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    return-void
.end method

.method public static k()Ljava/lang/String;
    .registers 8

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    new-instance v1, Lsc/e;

    shr-int/lit8 v2, v0, 0x1f

    invoke-direct {v1, v0, v2}, Lsc/e;-><init>(II)V

    new-instance v0, Luc/c;

    const/16 v2, 0x30

    const/16 v3, 0x39

    invoke-direct {v0, v2, v3}, Luc/a;-><init>(CC)V

    new-instance v2, Luc/c;

    const/16 v3, 0x41

    const/16 v4, 0x46

    invoke-direct {v2, v3, v4}, Luc/a;-><init>(CC)V

    instance-of v3, v0, Ljava/util/Collection;

    if-eqz v3, :cond_2c

    check-cast v0, Ljava/util/Collection;

    invoke-static {v2, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_38

    :cond_2c
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v3}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    invoke-static {v2, v3}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    move-object v0, v3

    :goto_38
    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x6

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_3f
    if-ge v4, v3, :cond_5e

    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_5e
    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, ":"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static l()Ljava/lang/String;
    .registers 11

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    new-instance v1, Lsc/e;

    shr-int/lit8 v2, v0, 0x1f

    invoke-direct {v1, v0, v2}, Lsc/e;-><init>(II)V

    new-instance v0, Luc/c;

    const/16 v2, 0x30

    const/16 v3, 0x39

    invoke-direct {v0, v2, v3}, Luc/a;-><init>(CC)V

    new-instance v2, Luc/c;

    const/16 v3, 0x61

    const/16 v4, 0x66

    invoke-direct {v2, v3, v4}, Luc/a;-><init>(CC)V

    instance-of v3, v0, Ljava/util/Collection;

    if-eqz v3, :cond_2c

    check-cast v0, Ljava/util/Collection;

    invoke-static {v2, v0}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_38

    :cond_2c
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v3}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    invoke-static {v2, v3}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    move-object v0, v3

    :goto_38
    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v1}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v5, "00"

    const-string v6, "1a"

    const-string v7, "79"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    const/4 v5, 0x0

    const/16 v6, 0x3e

    const-string v2, ":"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static m(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "/index.html"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const/16 v2, 0x2f

    if-eqz v0, :cond_f

    invoke-static {v2, p0, p0}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_f
    invoke-static {p0, v2}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "/"

    invoke-static {p0, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1b
    const-string v0, "/c/"

    invoke-static {p0, v0, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string v0, "c/"

    invoke-static {p0, v0}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_38

    :cond_2a
    const-string v0, "/stalker_portal/"

    invoke-static {p0, v0, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "stalker_portal/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_38
    :goto_38
    const-wide v2, 0xad300000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0xad700000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_52

    goto :goto_58

    :cond_52
    const-string v0, "http://"

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_58
    return-object p0
.end method

.method public static n(J)I
    .registers 6

    const/4 v0, 0x0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x7

    shr-long/2addr p0, v1

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-nez v3, :cond_1

    return v0
.end method

.method public static o(Ly6/f;[Ljava/lang/String;Ljava/util/Map;)Ly6/f;
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p0, :cond_2e

    if-nez p1, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    array-length v2, p1

    if-ne v2, v1, :cond_14

    aget-object p0, p1, v0

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ly6/f;

    return-object p0

    :cond_14
    array-length v2, p1

    if-le v2, v1, :cond_55

    new-instance p0, Ly6/f;

    invoke-direct {p0}, Ly6/f;-><init>()V

    array-length v1, p1

    :goto_1d
    if-ge v0, v1, :cond_2d

    aget-object v2, p1, v0

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly6/f;

    invoke-virtual {p0, v2}, Ly6/f;->a(Ly6/f;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_2d
    return-object p0

    :cond_2e
    if-eqz p1, :cond_3f

    array-length v2, p1

    if-ne v2, v1, :cond_3f

    aget-object p1, p1, v0

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ly6/f;

    invoke-virtual {p0, p1}, Ly6/f;->a(Ly6/f;)V

    return-object p0

    :cond_3f
    if-eqz p1, :cond_55

    array-length v2, p1

    if-le v2, v1, :cond_55

    array-length v1, p1

    :goto_45
    if-ge v0, v1, :cond_55

    aget-object v2, p1, v0

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly6/f;

    invoke-virtual {p0, v2}, Ly6/f;->a(Ly6/f;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    :cond_55
    return-object p0
.end method

.method public static declared-synchronized p()Ljava/lang/ClassLoader;
    .registers 2

    const-class v0, La8/d;

    monitor-enter v0

    :try_start_3
    sget-object v1, La8/d;->a:Ljava/lang/ClassLoader;

    if-nez v1, :cond_10

    invoke-static {}, La8/d;->q()Ljava/lang/ClassLoader;

    move-result-object v1

    sput-object v1, La8/d;->a:Ljava/lang/ClassLoader;

    goto :goto_10

    :catchall_e
    move-exception v1

    goto :goto_14

    :cond_10
    :goto_10
    sget-object v1, La8/d;->a:Ljava/lang/ClassLoader;
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_e

    monitor-exit v0

    return-object v1

    :goto_14
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_e

    throw v1
.end method

.method public static declared-synchronized q()Ljava/lang/ClassLoader;
    .registers 7

    const-class v0, La8/d;

    monitor-enter v0

    :try_start_3
    sget-object v1, La8/d;->b:Ljava/lang/Thread;

    const/4 v2, 0x0

    if-nez v1, :cond_17

    invoke-static {}, La8/d;->r()Ljava/lang/Thread;

    move-result-object v1

    sput-object v1, La8/d;->b:Ljava/lang/Thread;

    sget-object v1, La8/d;->b:Ljava/lang/Thread;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_15

    if-eqz v1, :cond_13

    goto :goto_17

    :cond_13
    monitor-exit v0

    return-object v2

    :catchall_15
    move-exception v1

    goto :goto_48

    :cond_17
    :goto_17
    :try_start_17
    sget-object v1, La8/d;->b:Ljava/lang/Thread;

    monitor-enter v1
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_15

    :try_start_1a
    sget-object v3, La8/d;->b:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2
    :try_end_20
    .catch Ljava/lang/SecurityException; {:try_start_1a .. :try_end_20} :catch_23
    .catchall {:try_start_1a .. :try_end_20} :catchall_21

    goto :goto_43

    :catchall_21
    move-exception v2

    goto :goto_46

    :catch_23
    move-exception v3

    :try_start_24
    const-string v4, "DynamiteLoaderV2CL"

    const-string v5, "Failed to get thread context classloader "

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_3b

    invoke-virtual {v5, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_40

    :cond_3b
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_40
    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_43
    monitor-exit v1
    :try_end_44
    .catchall {:try_start_24 .. :try_end_44} :catchall_21

    monitor-exit v0

    return-object v2

    :goto_46
    :try_start_46
    monitor-exit v1
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_21

    :try_start_47
    throw v2

    :goto_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_47 .. :try_end_49} :catchall_15

    throw v1
.end method

.method public static declared-synchronized r()Ljava/lang/Thread;
    .registers 12

    const-class v0, La8/d;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_a4

    const/4 v2, 0x0

    if-nez v1, :cond_14

    monitor-exit v0

    return-object v2

    :cond_14
    :try_start_14
    const-class v3, Ljava/lang/Void;

    monitor-enter v3
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_a4

    :try_start_17
    invoke-virtual {v1}, Ljava/lang/ThreadGroup;->activeGroupCount()I

    move-result v4

    new-array v5, v4, [Ljava/lang/ThreadGroup;

    invoke-virtual {v1, v5}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/ThreadGroup;)I

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_22
    if-ge v7, v4, :cond_3b

    aget-object v8, v5, v7

    const-string v9, "dynamiteLoader"

    invoke-virtual {v8}, Ljava/lang/ThreadGroup;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_33

    goto :goto_3c

    :cond_33
    add-int/lit8 v7, v7, 0x1

    goto :goto_22

    :catchall_36
    move-exception v1

    goto/16 :goto_a2

    :catch_39
    move-exception v1

    goto :goto_7c

    :cond_3b
    move-object v8, v2

    :goto_3c
    if-nez v8, :cond_45

    new-instance v8, Ljava/lang/ThreadGroup;

    const-string v4, "dynamiteLoader"

    invoke-direct {v8, v1, v4}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    :cond_45
    invoke-virtual {v8}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v1

    new-array v4, v1, [Ljava/lang/Thread;

    invoke-virtual {v8, v4}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;)I

    :goto_4e
    if-ge v6, v1, :cond_62

    aget-object v5, v4, v6

    const-string v7, "GmsDynamite"

    invoke-virtual {v5}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_5c
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_5c} :catch_39
    .catchall {:try_start_17 .. :try_end_5c} :catchall_36

    if-eqz v7, :cond_5f

    goto :goto_63

    :cond_5f
    add-int/lit8 v6, v6, 0x1

    goto :goto_4e

    :cond_62
    move-object v5, v2

    :goto_63
    if-nez v5, :cond_9f

    :try_start_65
    new-instance v1, La8/c;

    const-string v4, "GmsDynamite"

    invoke-direct {v1, v8, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/SecurityException; {:try_start_65 .. :try_end_6c} :catch_78
    .catchall {:try_start_65 .. :try_end_6c} :catchall_36

    :try_start_6c
    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_72
    .catch Ljava/lang/SecurityException; {:try_start_6c .. :try_end_72} :catch_74
    .catchall {:try_start_6c .. :try_end_72} :catchall_36

    :goto_72
    move-object v5, v1

    goto :goto_9f

    :catch_74
    move-exception v2

    goto :goto_7f

    :goto_76
    move-object v2, v1

    goto :goto_7a

    :catch_78
    move-exception v1

    goto :goto_76

    :goto_7a
    move-object v1, v5

    goto :goto_7f

    :goto_7c
    move-object v11, v2

    move-object v2, v1

    move-object v1, v11

    :goto_7f
    :try_start_7f
    const-string v4, "DynamiteLoaderV2CL"

    const-string v5, "Failed to enumerate thread/threadgroup "

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_96

    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_9b

    :cond_96
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_9b
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_72

    :cond_9f
    :goto_9f
    monitor-exit v3
    :try_end_a0
    .catchall {:try_start_7f .. :try_end_a0} :catchall_36

    monitor-exit v0

    return-object v5

    :goto_a2
    :try_start_a2
    monitor-exit v3
    :try_end_a3
    .catchall {:try_start_a2 .. :try_end_a3} :catchall_36

    :try_start_a3
    throw v1

    :catchall_a4
    move-exception v1

    monitor-exit v0
    :try_end_a6
    .catchall {:try_start_a3 .. :try_end_a6} :catchall_a4

    throw v1
.end method

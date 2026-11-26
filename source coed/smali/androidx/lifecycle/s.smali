###### Class androidx.lifecycle.s (androidx.lifecycle.s)
.class public final Landroidx/lifecycle/s;
.super Ljava/lang/Object;

# interfaces
.implements Ljg/n0;
.implements Lm3/n;


# direct methods
.method public static final e(Lzc/y;)Ljava/util/concurrent/Executor;
    .registers 2

    instance-of v0, p0, Lzc/a1;

    if-eqz v0, :cond_8

    move-object v0, p0

    check-cast v0, Lzc/a1;

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lzc/a1;->T()Ljava/util/concurrent/Executor;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_13

    :cond_12
    return-object v0

    :cond_13
    :goto_13
    new-instance v0, Lzc/q0;

    invoke-direct {v0, p0}, Lzc/q0;-><init>(Lzc/y;)V

    return-object v0
.end method

.method public static f(Ljava/lang/String;Ljava/util/List;Z)V
    .registers 3

    if-nez p2, :cond_5

    invoke-static {p0, p1}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    :cond_5
    return-void
.end method

.method public static g(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5

    const/16 v0, 0x2000

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    :goto_8
    if-ltz v1, :cond_13

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    goto :goto_8

    :cond_13
    return-void
.end method

.method public static final h()V
    .registers 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x6

    const-string v2, ""

    invoke-static {v1, v2, v0}, Landroidx/lifecycle/s;->o(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static i(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 3

    invoke-virtual {p0, p1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Bundle must contain "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final j(Landroidx/lifecycle/r;)Landroidx/lifecycle/n;
    .registers 5

    invoke-interface {p0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object p0

    :goto_4
    iget-object v0, p0, Landroidx/lifecycle/k;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/n;

    if-eqz v0, :cond_f

    return-object v0

    :cond_f
    new-instance v0, Landroidx/lifecycle/n;

    new-instance v1, Lzc/a2;

    invoke-direct {v1}, Lzc/m1;-><init>()V

    sget-object v2, Lzc/r0;->a:Lgd/c;

    sget-object v2, Led/r;->a:Lad/g;

    invoke-virtual {v2}, Lad/g;->T()Lad/g;

    move-result-object v2

    invoke-static {v1, v2}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroidx/lifecycle/n;-><init>(Landroidx/lifecycle/k;Lgc/f;)V

    iget-object v1, p0, Landroidx/lifecycle/k;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_27
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    sget-object p0, Lzc/r0;->a:Lgd/c;

    sget-object p0, Led/r;->a:Lad/g;

    invoke-virtual {p0}, Lad/g;->T()Lad/g;

    move-result-object p0

    new-instance v1, Landroidx/lifecycle/m;

    invoke-direct {v1, v0, v2}, Landroidx/lifecycle/m;-><init>(Landroidx/lifecycle/n;Lgc/d;)V

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    return-object v0

    :cond_40
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_27

    goto :goto_4
.end method

.method public static final k(Lgc/f;Ljava/lang/Throwable;)V
    .registers 6

    sget-object v0, Led/f;->a:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lzc/z;

    :try_start_12
    invoke-interface {v1, p0, p1}, Lzc/z;->handleException(Lgc/f;Ljava/lang/Throwable;)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_6

    :catchall_16
    move-exception v1

    if-ne p1, v1, :cond_1b

    move-object v2, p1

    goto :goto_25

    :cond_1b
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Exception while trying to handle coroutine exception"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v2, p1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_25
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v3

    invoke-interface {v3, v1, v2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_6

    :cond_31
    :try_start_31
    new-instance v0, Led/g;

    invoke-direct {v0, p0}, Led/g;-><init>(Lgc/f;)V

    invoke-static {p1, v0}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_39

    :catchall_39
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static l(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_16

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Landroidx/lifecycle/s;->m(C)Z

    move-result v2

    if-nez v2, :cond_13

    return v0

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method public static m(C)Z
    .registers 2

    const/16 v0, 0x30

    if-lt p0, v0, :cond_a

    const/16 v0, 0x39

    if-gt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static final n(Ljava/io/InputStream;)[B
    .registers 4

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x2000

    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-static {p0, v0}, Landroidx/lifecycle/s;->g(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static varargs o(ILjava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    const v0, 0x7fffffff

    if-ge p0, v0, :cond_6

    goto :goto_c

    :cond_6
    if-nez p1, :cond_9

    goto :goto_c

    :cond_9
    array-length p0, p2

    if-nez p0, :cond_d

    :goto_c
    return-void

    :cond_d
    array-length p0, p2

    invoke-static {p2, p0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    array-length p2, p0

    invoke-static {p0, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    return-void
.end method

.method public static p(Ljava/lang/String;CLjava/util/ArrayList;)Ljava/util/List;
    .registers 6

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    :cond_5
    if-eqz p0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_36

    :cond_e
    const/4 v0, 0x0

    :goto_f
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_25

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    if-nez p2, :cond_21

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_21
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2

    :cond_25
    if-nez p2, :cond_2c

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    :cond_2c
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v1, 0x1

    goto :goto_f

    :cond_36
    :goto_36
    if-nez p2, :cond_3b

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_3b
    return-object p2
.end method

.method public static q(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 13

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/16 v2, 0x29

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-eq v1, v5, :cond_18

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-eq v1, v5, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    const/16 v6, 0x5b

    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    const/16 v8, 0x5d

    if-eq v7, v5, :cond_2b

    invoke-virtual {p0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-eq v7, v5, :cond_2b

    const/4 v7, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v7, 0x0

    :goto_2c
    if-nez v1, :cond_38

    if-nez v7, :cond_38

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_38
    const/4 v1, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_3b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v1, v10, :cond_50

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v0, :cond_49

    add-int/lit8 v7, v7, 0x1

    :cond_49
    if-ne v10, v6, :cond_4d

    add-int/lit8 v9, v9, 0x1

    :cond_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    :cond_50
    if-gt v7, v4, :cond_cb

    if-le v9, v4, :cond_56

    goto/16 :goto_cb

    :cond_56
    :goto_56
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ne v1, v5, :cond_62

    move v1, v4

    goto :goto_69

    :cond_62
    if-ne v4, v5, :cond_65

    goto :goto_69

    :cond_65
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_69
    add-int/lit8 v4, v1, 0x1

    move v7, v4

    const/4 v9, 0x0

    :goto_6d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v7, v10, :cond_96

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-eq v10, v0, :cond_91

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v6, :cond_80

    goto :goto_91

    :cond_80
    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-eq v10, v2, :cond_8c

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v8, :cond_93

    :cond_8c
    add-int/lit8 v9, v9, -0x1

    if-gez v9, :cond_93

    goto :goto_97

    :cond_91
    :goto_91
    add-int/lit8 v9, v9, 0x1

    :cond_93
    add-int/lit8 v7, v7, 0x1

    goto :goto_6d

    :cond_96
    const/4 v7, -0x1

    :goto_97
    if-eq v1, v5, :cond_c3

    if-eq v7, v5, :cond_c3

    if-lt v1, v7, :cond_9e

    goto :goto_c3

    :cond_9e
    invoke-virtual {p0, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_56

    :cond_c3
    :goto_c3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v3, p0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void

    :cond_cb
    :goto_cb
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static r(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 10

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ge v1, v5, :cond_61

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0x22

    if-ne v5, v7, :cond_19

    xor-int/lit8 v3, v3, 0x1

    :cond_19
    const/16 v7, 0xab

    if-ne v5, v7, :cond_1e

    const/4 v4, 0x1

    :cond_1e
    const/16 v6, 0xbb

    if-ne v5, v6, :cond_23

    const/4 v4, 0x0

    :cond_23
    if-nez v3, :cond_5e

    if-nez v4, :cond_5e

    const/16 v6, 0x2e

    if-eq v5, v6, :cond_37

    const/16 v6, 0x21

    if-eq v5, v6, :cond_37

    const/16 v6, 0x3f

    if-eq v5, v6, :cond_37

    const/16 v6, 0x2026

    if-ne v5, v6, :cond_5e

    :cond_37
    add-int/lit8 v5, v1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_47

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x3a

    if-eq v6, v7, :cond_5e

    :cond_47
    if-ne v2, v1, :cond_4c

    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    :cond_4c
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5d

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5d
    move v2, v5

    :cond_5e
    :goto_5e
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_61
    if-ge v2, v1, :cond_8a

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v6, :cond_87

    const-string v0, "\u00bf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_87

    invoke-virtual {p0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_87
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8a
    return-void
.end method

.method public static s(Ljava/lang/String;Ljava/util/List;)V
    .registers 7

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, -0x1

    const-string v4, " .,-:!?\""

    if-ge v0, v2, :cond_1d

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-eq v2, v3, :cond_1d

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1d
    :goto_1d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_45

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-eq v2, v3, :cond_42

    if-eq v1, v0, :cond_42

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_40

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_40
    add-int/lit8 v1, v0, 0x1

    :cond_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    :cond_45
    if-ge v1, v0, :cond_58

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_58

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_58
    return-void
.end method

.method public static t(ILjava/lang/String;)I
    .registers 2

    if-nez p1, :cond_3

    return p0

    :cond_3
    :try_start_3
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_7} :catch_7

    :catch_7
    return p0
.end method

.method public static u(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_36

    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2e

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v2, :cond_2e

    invoke-static {v3, v3, p0}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_2e
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_35

    return-object v0

    :cond_35
    return-object p0

    :cond_36
    :goto_36
    return-object v0
.end method

.method public static v(Ljava/util/List;)V
    .registers 6

    invoke-interface {p0}, Ljava/util/List;->size()I

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_8
    if-ge v1, v0, :cond_3e

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmf/c;

    if-nez v1, :cond_1d

    sget-object v3, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->b()Lef/a;

    move-result-object v3

    invoke-virtual {v3}, Lef/a;->d()Ljava/util/Collection;

    move-result-object v3

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    :goto_1e
    :try_start_1e
    invoke-static {v2, v3}, Landroidx/lifecycle/s;->w(Lmf/c;Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/io/File;

    iget-object v2, v2, Lmf/c;->c:Ljava/lang/String;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lnc/d;->w(Ljava/io/File;)Z
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_2f

    goto :goto_3b

    :catchall_2f
    nop

    if-eqz v3, :cond_3b

    sget-object v2, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->b()Lef/a;

    move-result-object v2

    invoke-virtual {v2, v3}, Lef/a;->a(Ljava/util/Collection;)V

    :cond_3b
    :goto_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_3e
    return-void
.end method

.method public static w(Lmf/c;Ljava/util/Collection;)V
    .registers 16

    sget-object v0, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->a()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    sget-object p0, Ltf/c;->a:Ltf/c;

    return-void

    :cond_b
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lmf/c;->d:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1b

    sget-object p0, Ltf/c;->a:Ltf/c;

    return-void

    :cond_1b
    invoke-static {v1}, Lnc/d;->A(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lmf/c;->e:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v2, v4

    :goto_2f
    if-eqz v2, :cond_36

    invoke-static {v2}, Lnc/d;->A(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    goto :goto_37

    :cond_36
    move-object v2, v4

    :goto_37
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    if-eqz v2, :cond_48

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const-string v2, "tags"

    invoke-virtual {v3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_48
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lmf/c;->f:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lgf/b;->a(Ljava/io/File;)[B

    move-result-object v2

    new-instance v3, Ljava/io/File;

    iget-object v5, p0, Lmf/c;->g:Ljava/lang/String;

    invoke-direct {v3, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_69

    invoke-static {v3}, Lgf/b;->a(Ljava/io/File;)[B

    move-result-object v3

    goto :goto_6a

    :cond_69
    move-object v3, v4

    :goto_6a
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lmf/c;->h:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_7c

    invoke-static {v5}, Lgf/b;->a(Ljava/io/File;)[B

    move-result-object v5

    goto :goto_7d

    :cond_7c
    move-object v5, v4

    :goto_7d
    if-eqz p1, :cond_c1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_86

    goto :goto_87

    :cond_86
    move-object p1, v4

    :goto_87
    if-eqz p1, :cond_c1

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_92
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_bc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lef/b;

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "event"

    iget-object v10, v7, Lef/b;->a:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "reason"

    iget-object v10, v7, Lef/b;->b:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v9, "count"

    iget v7, v7, Lef/b;->c:I

    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_92

    :cond_bc
    invoke-virtual {v6}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_c2

    :cond_c1
    move-object p1, v4

    :goto_c2
    iget p0, p0, Lmf/c;->b:I

    invoke-static {p0}, Lt1/d;->a(I)I

    move-result v6

    const/16 v7, 0x9

    const/16 v8, 0x8

    if-eq v6, v8, :cond_d3

    if-eq v6, v7, :cond_d3

    const-string v6, "stackTrace"

    goto :goto_d5

    :cond_d3
    const-string v6, "file"

    :goto_d5
    invoke-static {p0}, Lt1/d;->a(I)I

    move-result v9

    if-eq v9, v8, :cond_e0

    if-eq v9, v7, :cond_e0

    const-string v9, "stack.gzip"

    goto :goto_e2

    :cond_e0
    const-string v9, "file.gzip"

    :goto_e2
    invoke-static {p0}, Lt1/d;->a(I)I

    move-result v10

    if-eq v10, v8, :cond_f0

    if-eq v10, v7, :cond_ed

    const-string v7, "api/crash/upload"

    goto :goto_f2

    :cond_ed
    const-string v7, "api/crash/uploadAnr"

    goto :goto_f2

    :cond_f0
    const-string v7, "api/crash/uploadNative"

    :goto_f2
    sget-object v8, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v8

    sget-object v10, Lze/b;->a:Ljb/a;

    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    instance-of v10, v8, Lze/a;

    if-eqz v10, :cond_105

    check-cast v8, Lze/a;

    goto :goto_106

    :cond_105
    move-object v8, v4

    :goto_106
    if-nez v8, :cond_110

    new-instance v8, Lze/a$a;

    invoke-direct {v8}, Lze/a$a;-><init>()V

    invoke-virtual {v8}, Lze/a$a;->a()Lze/a;

    :cond_110
    const-string v8, "https://sdk-api.apptracer.ru"

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v7

    const-string v8, "crashToken"

    invoke-virtual {v7, v8, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v7, Lff/e;

    invoke-direct {v7}, Lff/e;-><init>()V

    const-string v8, "CRASH"

    const-string v10, "MINIDUMP"

    const-string v11, "NON_FATAL"

    packed-switch p0, :pswitch_data_222

    throw v4

    :pswitch_137
    const-string v12, "ANR"

    goto :goto_13f

    :pswitch_13a
    move-object v12, v10

    goto :goto_13f

    :pswitch_13c
    move-object v12, v11

    goto :goto_13f

    :pswitch_13e
    move-object v12, v8

    :goto_13f
    const-string v13, "type"

    invoke-virtual {v7, v13, v12}, Lff/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v12, "JVM_STACKTRACE"

    packed-switch p0, :pswitch_data_23a

    throw v4

    :pswitch_14a
    const-string v10, "ANDROID_ANR"

    goto :goto_14e

    :pswitch_14d
    move-object v10, v12

    :goto_14e
    :pswitch_14e
    const-string v12, "format"

    invoke-virtual {v7, v12, v10}, Lff/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch p0, :pswitch_data_252

    throw v4

    :pswitch_157
    move-object v8, v4

    goto :goto_16c

    :pswitch_159
    const-string v8, "DEBUG"

    goto :goto_16c

    :pswitch_15c
    const-string v8, "INFO"

    goto :goto_16c

    :pswitch_15f
    const-string v8, "NOTICE"

    goto :goto_16c

    :pswitch_162
    const-string v8, "WARNING"

    goto :goto_16c

    :pswitch_165
    const-string v8, "ERROR"

    goto :goto_16c

    :pswitch_168
    const-string v8, "FATAL"

    goto :goto_16c

    :pswitch_16b
    move-object v8, v11

    :goto_16c
    :pswitch_16c
    if-eqz v8, :cond_173

    const-string p0, "severity"

    invoke-virtual {v7, p0, v8}, Lff/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_173
    new-instance p0, Lff/a;

    const-string v8, "application/octet-stream"

    invoke-direct {p0, v8, v2}, Lff/a;-><init>(Ljava/lang/String;[B)V

    invoke-virtual {v7, v6, v9, p0}, Lff/e;->a(Ljava/lang/String;Ljava/lang/String;Lff/i;)V

    const-string p0, "application/json; charset=utf-8"

    invoke-static {p0, v1}, Lff/i$a;->a(Ljava/lang/String;Ljava/lang/String;)Lff/a;

    move-result-object p0

    const-string v1, "uploadBean"

    invoke-virtual {v7, v1, v4, p0}, Lff/e;->a(Ljava/lang/String;Ljava/lang/String;Lff/i;)V

    if-eqz v3, :cond_196

    new-instance p0, Lff/a;

    invoke-direct {p0, v8, v3}, Lff/a;-><init>(Ljava/lang/String;[B)V

    const-string v1, "threadDump"

    const-string v2, "threads.gzip"

    invoke-virtual {v7, v1, v2, p0}, Lff/e;->a(Ljava/lang/String;Ljava/lang/String;Lff/i;)V

    :cond_196
    if-eqz v5, :cond_1a4

    new-instance p0, Lff/a;

    invoke-direct {p0, v8, v5}, Lff/a;-><init>(Ljava/lang/String;[B)V

    const-string v1, "logs"

    const-string v2, "logs.gzip"

    invoke-virtual {v7, v1, v2, p0}, Lff/e;->a(Ljava/lang/String;Ljava/lang/String;Lff/i;)V

    :cond_1a4
    if-eqz p1, :cond_1b3

    const-string p0, "application/json"

    invoke-static {p0, p1}, Lff/i$a;->a(Ljava/lang/String;Ljava/lang/String;)Lff/a;

    move-result-object p0

    const-string p1, "drops"

    const-string v1, "drops.json"

    invoke-virtual {v7, p1, v1, p0}, Lff/e;->a(Ljava/lang/String;Ljava/lang/String;Lff/i;)V

    :cond_1b3
    invoke-virtual {v7}, Lff/e;->c()Lff/d;

    move-result-object p0

    new-instance p1, Lff/h;

    invoke-direct {p1, v0, p0}, Lff/h;-><init>(Ljava/lang/String;Lff/i;)V

    sget-object p0, Lze/i;->h:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lff/b;

    invoke-interface {p0, p1}, Lff/b;->a(Lff/h;)Lff/j;

    move-result-object p0

    :try_start_1c8
    iget p1, p0, Lff/j;->a:I

    iget-object v0, p0, Lff/j;->c:Lff/a;

    iget-object v1, p0, Lff/j;->b:Ljava/lang/String;

    iget-object v0, v0, Lff/a;->b:[B

    if-eqz v0, :cond_1da

    new-instance v2, Ljava/lang/String;

    sget-object v3, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_1db

    :cond_1da
    move-object v2, v4

    :goto_1db
    const-string v0, "CRASH_REPORT"

    if-nez v2, :cond_1e2

    sget-object v0, Ltf/c;->a:Ltf/c;

    goto :goto_1f8

    :cond_1e2
    const-string v3, "{"

    const/4 v5, 0x0

    invoke-static {v2, v3, v5}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3
    :try_end_1e9
    .catchall {:try_start_1c8 .. :try_end_1e9} :catchall_216

    if-eqz v3, :cond_1f6

    :try_start_1eb
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1f0
    .catch Lorg/json/JSONException; {:try_start_1eb .. :try_end_1f0} :catch_1f4
    .catchall {:try_start_1eb .. :try_end_1f0} :catchall_216

    :try_start_1f0
    invoke-static {v3, v0, v4}, Lsf/a;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1f8

    :catch_1f4
    nop

    goto :goto_1f8

    :cond_1f6
    sget-object v0, Ltf/c;->a:Ltf/c;

    :goto_1f8
    const/16 v0, 0xc8

    if-eq p1, v0, :cond_218

    const-string p1, "Tracer"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " , "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_21a

    :catchall_216
    move-exception p1

    goto :goto_21b

    :cond_218
    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_21a
    .catchall {:try_start_1f0 .. :try_end_21a} :catchall_216

    :goto_21a
    return-void

    :goto_21b
    :try_start_21b
    throw p1
    :try_end_21c
    .catchall {:try_start_21b .. :try_end_21c} :catchall_21c

    :catchall_21c
    move-exception v0

    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    nop

    :pswitch_data_222
    .packed-switch 0x1
        :pswitch_13e
        :pswitch_13c
        :pswitch_13c
        :pswitch_13c
        :pswitch_13c
        :pswitch_13c
        :pswitch_13c
        :pswitch_13c
        :pswitch_13a
        :pswitch_137
    .end packed-switch

    :pswitch_data_23a
    .packed-switch 0x1
        :pswitch_14d
        :pswitch_14d
        :pswitch_14d
        :pswitch_14d
        :pswitch_14d
        :pswitch_14d
        :pswitch_14d
        :pswitch_14d
        :pswitch_14e
        :pswitch_14a
    .end packed-switch

    :pswitch_data_252
    .packed-switch 0x1
        :pswitch_16c
        :pswitch_16b
        :pswitch_168
        :pswitch_165
        :pswitch_162
        :pswitch_15f
        :pswitch_15c
        :pswitch_159
        :pswitch_16c
        :pswitch_157
    .end packed-switch
.end method

.method public static final x()V
    .registers 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x5

    const-string v2, ""

    invoke-static {v1, v2, v0}, Landroidx/lifecycle/s;->o(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 5

    sget v0, Ljg/a;->b:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    if-eqz v0, :cond_18

    sget v0, Ljg/a;->b:I

    and-int/2addr v0, v3

    if-ne v0, v3, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    if-nez v0, :cond_18

    return v3

    :cond_18
    return v2
.end method

.method public b()Ljava/lang/String;
    .registers 3

    sget v0, Ljg/a;->b:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_14

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1303a0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    const/4 v0, 0x0

    return-object v0
.end method

.method public c()Z
    .registers 8

    sget-object v0, Lm3/m;->a:Lm3/m;

    monitor-enter v0

    :try_start_3
    sget v1, Lm3/m;->c:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lm3/m;->c:I

    const/16 v2, 0x1e

    if-ge v1, v2, :cond_1b

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, Lm3/m;->d:J

    const/16 v5, 0x7530

    int-to-long v5, v5

    add-long/2addr v3, v5

    cmp-long v5, v1, v3

    if-lez v5, :cond_39

    :cond_1b
    const/4 v1, 0x0

    sput v1, Lm3/m;->c:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lm3/m;->d:J

    sget-object v2, Lm3/m;->b:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_31

    new-array v2, v1, [Ljava/lang/String;

    goto :goto_31

    :catchall_2f
    move-exception v1

    goto :goto_3d

    :cond_31
    :goto_31
    array-length v2, v2

    const/16 v3, 0x320

    if-ge v2, v3, :cond_37

    const/4 v1, 0x1

    :cond_37
    sput-boolean v1, Lm3/m;->e:Z

    :cond_39
    sget-boolean v1, Lm3/m;->e:Z
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_2f

    monitor-exit v0

    return v1

    :goto_3d
    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_2f

    throw v1
.end method

.method public d(Li3/g;)Z
    .registers 5

    iget-object v0, p1, Li3/g;->a:Li3/a;

    instance-of v1, v0, Li3/a$a;

    const v2, 0x7fffffff

    if-eqz v1, :cond_e

    check-cast v0, Li3/a$a;

    iget v0, v0, Li3/a$a;->a:I

    goto :goto_11

    :cond_e
    const v0, 0x7fffffff

    :goto_11
    const/16 v1, 0x64

    if-le v0, v1, :cond_23

    iget-object p1, p1, Li3/g;->b:Li3/a;

    instance-of v0, p1, Li3/a$a;

    if-eqz v0, :cond_1f

    check-cast p1, Li3/a$a;

    iget v2, p1, Li3/a$a;->a:I

    :cond_1f
    if-le v2, v1, :cond_23

    const/4 p1, 0x1

    return p1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

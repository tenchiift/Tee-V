###### Class ag.w (ag.w)
.class public Lag/w;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/q0;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final d(ILkg/g3;)Lkg/z0;
    .registers 26

    new-instance v0, Lkg/z0;

    new-instance v2, Lah/h2;

    const/4 v1, 0x1

    move/from16 v3, p0

    invoke-direct {v2, v3, v1}, Lah/h2;-><init>(II)V

    new-instance v5, Lkg/m2;

    const/16 v1, 0xf

    invoke-direct {v5, v1}, Lkg/m2;-><init>(I)V

    new-instance v10, Lkg/v1;

    const/16 v1, 0x14

    invoke-direct {v10, v1}, Lkg/v1;-><init>(I)V

    const/16 v22, 0x0

    const v23, 0x7ffd6d

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v8, p1

    invoke-direct/range {v0 .. v23}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    return-object v0
.end method

.method public static final e(Lv/b;Ljava/lang/Object;I)I
    .registers 7

    iget v0, p0, Lv/b;->c:I

    if-nez v0, :cond_6

    const/4 p0, -0x1

    return p0

    :cond_6
    :try_start_6
    iget-object v1, p0, Lv/b;->a:[I

    invoke-static {v1, v0, p2}, Lw/a;->a([III)I

    move-result v1
    :try_end_c
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_6 .. :try_end_c} :catch_4c

    if-gez v1, :cond_f

    goto :goto_19

    :cond_f
    iget-object v2, p0, Lv/b;->b:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    :goto_19
    return v1

    :cond_1a
    add-int/lit8 v2, v1, 0x1

    :goto_1c
    if-ge v2, v0, :cond_32

    iget-object v3, p0, Lv/b;->a:[I

    aget v3, v3, v2

    if-ne v3, p2, :cond_32

    iget-object v3, p0, Lv/b;->b:[Ljava/lang/Object;

    aget-object v3, v3, v2

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    return v2

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_32
    add-int/lit8 v1, v1, -0x1

    :goto_34
    if-ltz v1, :cond_4a

    iget-object v0, p0, Lv/b;->a:[I

    aget v0, v0, v1

    if-ne v0, p2, :cond_4a

    iget-object v0, p0, Lv/b;->b:[Ljava/lang/Object;

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    return v1

    :cond_47
    add-int/lit8 v1, v1, -0x1

    goto :goto_34

    :cond_4a
    not-int p0, v2

    return p0

    :catch_4c
    new-instance p0, Ljava/util/ConcurrentModificationException;

    invoke-direct {p0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p0
.end method

.method public static h(Ljava/lang/String;)Z
    .registers 5

    sget-object v0, Lj2/r;->a:Lj2/a$b;

    sget-object v0, Lj2/a;->c:Ljava/util/HashSet;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lj2/i;

    invoke-interface {v2}, Lj2/i;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_2b
    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4b

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_35
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj2/i;

    invoke-interface {v0}, Lj2/i;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 p0, 0x1

    return p0

    :cond_49
    const/4 p0, 0x0

    return p0

    :cond_4b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unknown feature "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static i(Lpc/p;)Lwc/i;
    .registers 2

    new-instance v0, Lwc/i;

    invoke-direct {v0}, Lwc/j;-><init>()V

    invoke-static {v0, v0, p0}, Landroidx/appcompat/widget/i;->i(Lgc/d;Lgc/d;Lpc/p;)Lgc/d;

    move-result-object p0

    iput-object p0, v0, Lwc/i;->d:Lgc/d;

    return-object v0
.end method

.method public static l(Lk7/c;Ljava/io/FileOutputStream;Lpc/l;)V
    .registers 5

    instance-of v0, p0, Lag/s;

    if-eqz v0, :cond_8

    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_8
    instance-of v0, p0, Lag/q;

    if-eqz v0, :cond_21

    new-instance p0, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {p0, p1}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_11
    invoke-interface {p2, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_1a

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-void

    :catchall_1a
    move-exception p1

    :try_start_1b
    throw p1
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1c

    :catchall_1c
    move-exception p2

    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_21
    instance-of v0, p0, Lag/r;

    if-eqz v0, :cond_37

    new-instance p0, Ljava/io/ByteArrayOutputStream;

    const/16 v0, 0x400

    invoke-direct {p0, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-interface {p2, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    return-void

    :cond_37
    instance-of v0, p0, Lag/t;

    if-nez v0, :cond_5f

    instance-of v1, p0, Lag/u;

    if-eqz v1, :cond_40

    goto :goto_5f

    :cond_40
    instance-of p0, p0, Lag/v;

    if-eqz p0, :cond_59

    new-instance p0, Lcom/github/luben/zstd/ZstdOutputStream;

    invoke-direct {p0, p1}, Lcom/github/luben/zstd/ZstdOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_49
    invoke-interface {p2, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_4e
    .catchall {:try_start_49 .. :try_end_4e} :catchall_52

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    return-void

    :catchall_52
    move-exception p1

    :try_start_53
    throw p1
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_54

    :catchall_54
    move-exception p2

    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_59
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_5f
    :goto_5f
    if-eqz v0, :cond_63

    const/4 p0, 0x2

    goto :goto_64

    :cond_63
    const/4 p0, 0x6

    :goto_64
    new-instance v0, Lqe/d0;

    new-instance v1, Lqe/r;

    invoke-direct {v1, p0}, Lqe/r;-><init>(I)V

    invoke-direct {v0, p1, v1}, Lqe/d0;-><init>(Ljava/io/OutputStream;Lqe/r;)V

    :try_start_6e
    invoke-interface {p2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_73
    .catchall {:try_start_6e .. :try_end_73} :catchall_77

    invoke-virtual {v0}, Lqe/d0;->close()V

    return-void

    :catchall_77
    move-exception p0

    :try_start_78
    throw p0
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_79

    :catchall_79
    move-exception p1

    invoke-static {v0, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static m(Lk7/c;[B)[B
    .registers 5

    instance-of v0, p0, Lag/s;

    if-eqz v0, :cond_a

    array-length p0, p1

    invoke-static {p1, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0

    :cond_a
    instance-of v0, p0, Lag/q;

    if-eqz v0, :cond_2d

    new-instance p0, Ljava/io/ByteArrayOutputStream;

    array-length v0, p1

    invoke-direct {p0, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v0, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v0, p0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_19
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_26

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_26
    move-exception p0

    :try_start_27
    throw p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_28

    :catchall_28
    move-exception p1

    invoke-static {v0, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    :cond_2d
    instance-of v0, p0, Lag/r;

    if-eqz v0, :cond_36

    invoke-static {p1}, Lorg/iq80/snappy/Snappy;->compress([B)[B

    move-result-object p0

    return-object p0

    :cond_36
    instance-of v0, p0, Lag/t;

    if-nez v0, :cond_4e

    instance-of v1, p0, Lag/u;

    if-eqz v1, :cond_3f

    goto :goto_4e

    :cond_3f
    instance-of p0, p0, Lag/v;

    if-eqz p0, :cond_48

    invoke-static {p1}, Lcom/github/luben/zstd/Zstd;->compress([B)[B

    move-result-object p0

    return-object p0

    :cond_48
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_4e
    :goto_4e
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p1

    div-int/lit8 v1, v1, 0xa

    invoke-direct {p0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    if-eqz v0, :cond_5a

    const/4 v0, 0x2

    goto :goto_5b

    :cond_5a
    const/4 v0, 0x6

    :goto_5b
    new-instance v1, Lqe/d0;

    new-instance v2, Lqe/r;

    invoke-direct {v2, v0}, Lqe/r;-><init>(I)V

    invoke-direct {v1, p0, v2}, Lqe/d0;-><init>(Ljava/io/OutputStream;Lqe/r;)V

    :try_start_65
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_6a
    .catchall {:try_start_65 .. :try_end_6a} :catchall_72

    invoke-virtual {v1}, Lqe/d0;->close()V

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_72
    move-exception p0

    :try_start_73
    throw p0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_74

    :catchall_74
    move-exception p1

    invoke-static {v1, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static final n(Lkd/j;)Lcc/j;
    .registers 5

    const-string v0, "USN"

    invoke-interface {p0, v0}, Lkd/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    goto :goto_3a

    :cond_11
    const-string v1, "uuid"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_3a

    :cond_1b
    const-string v1, "::"

    const/4 v3, 0x6

    invoke-static {p0, v1, v2, v2, v3}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v1

    if-gez v1, :cond_2a

    new-instance v1, Lcc/j;

    invoke-direct {v1, p0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_2a
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lcc/j;

    invoke-direct {v1, v0, p0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_3a
    :goto_3a
    new-instance p0, Lcc/j;

    invoke-direct {p0, v0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public static q(Lpc/p;Lzc/a;Lzc/a;)V
    .registers 3

    :try_start_0
    invoke-static {p1, p2, p0}, Landroidx/appcompat/widget/i;->i(Lgc/d;Lgc/d;Lpc/p;)Lgc/d;

    move-result-object p0

    invoke-static {p0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p0

    sget-object p1, Lcc/r;->a:Lcc/r;

    invoke-static {p0, p1}, Led/i;->a(Lgc/d;Ljava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    move-exception p0

    new-instance p1, Lcc/k$a;

    invoke-direct {p1, p0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p2, p1}, Lzc/a;->resumeWith(Ljava/lang/Object;)V

    throw p0
.end method

.method public static u(Lk7/c;Ljava/io/BufferedInputStream;)Ljava/io/InputStream;
    .registers 3

    sget-object v0, Lag/s;->a:Lag/s;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-object p1

    :cond_9
    sget-object v0, Lag/q;->a:Lag/q;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, p1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    return-object p0

    :cond_17
    sget-object v0, Lag/r;->a:Lag/r;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-static {p1}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p0

    const/4 p1, 0x0

    array-length v0, p0

    invoke-static {p0, p1, v0}, Lorg/iq80/snappy/Snappy;->uncompress([BII)[B

    move-result-object p0

    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-direct {p1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object p1

    :cond_2f
    sget-object v0, Lag/t;->a:Lag/t;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    sget-object v0, Lag/u;->a:Lag/u;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    goto :goto_54

    :cond_40
    sget-object v0, Lag/v;->a:Lag/v;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4e

    new-instance p0, Lcom/github/luben/zstd/ZstdInputStream;

    invoke-direct {p0, p1}, Lcom/github/luben/zstd/ZstdInputStream;-><init>(Ljava/io/InputStream;)V

    return-object p0

    :cond_4e
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_54
    :goto_54
    new-instance p0, Lqe/c0;

    invoke-direct {p0, p1}, Lqe/c0;-><init>(Ljava/io/InputStream;)V

    return-object p0
.end method

.method public static v(Lk7/c;[B)[B
    .registers 11

    instance-of v0, p0, Lag/s;

    if-eqz v0, :cond_a

    array-length p0, p1

    invoke-static {p1, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0

    :cond_a
    instance-of v0, p0, Lag/q;

    if-eqz v0, :cond_1d

    new-instance p0, Ljava/util/zip/GZIPInputStream;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {p0}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p0

    return-object p0

    :cond_1d
    instance-of v0, p0, Lag/r;

    if-eqz v0, :cond_64

    array-length p0, p1

    if-nez p0, :cond_25

    return-object p1

    :cond_25
    const/4 p0, 0x0

    invoke-static {p1, p0}, Lorg/iq80/snappy/Snappy;->getUncompressedLength([BI)I

    move-result v0

    const v1, 0xf4240

    const/4 v2, 0x0

    if-le v0, v1, :cond_52

    const v1, 0x989680

    if-le v0, v1, :cond_4c

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v5

    int-to-long v7, v0

    add-long/2addr v5, v7

    cmp-long v1, v3, v5

    if-gez v1, :cond_4c

    goto :goto_63

    :cond_4c
    array-length v1, p1

    mul-int/lit8 v1, v1, 0x64

    if-le v0, v1, :cond_52

    goto :goto_63

    :cond_52
    :try_start_52
    array-length v0, p1

    invoke-static {p1, p0, v0}, Lorg/iq80/snappy/Snappy;->uncompress([BII)[B

    move-result-object p0
    :try_end_57
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_52 .. :try_end_57} :catch_5a
    .catch Lorg/iq80/snappy/CorruptionException; {:try_start_52 .. :try_end_57} :catch_58

    return-object p0

    :catch_58
    move-exception p0

    goto :goto_5c

    :catch_5a
    move-exception p0

    goto :goto_60

    :goto_5c
    invoke-static {p0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_63

    :goto_60
    invoke-static {p0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_63
    return-object v2

    :cond_64
    instance-of v0, p0, Lag/t;

    if-nez v0, :cond_8a

    sget-object v0, Lag/u;->a:Lag/u;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    goto :goto_8a

    :cond_71
    instance-of p0, p0, Lag/v;

    if-eqz p0, :cond_84

    new-instance p0, Lcom/github/luben/zstd/ZstdInputStream;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, v0}, Lcom/github/luben/zstd/ZstdInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {p0}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p0

    return-object p0

    :cond_84
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_8a
    :goto_8a
    new-instance p0, Lqe/c0;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p0, v0}, Lqe/c0;-><init>(Ljava/io/InputStream;)V

    invoke-static {p0}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p0

    return-object p0
.end method

.method public static w(Ljava/io/BufferedInputStream;)Ljava/io/InputStream;
    .registers 9

    const/4 v0, 0x6

    :try_start_1
    invoke-virtual {p0, v0}, Ljava/io/BufferedInputStream;->mark(I)V

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->read()I

    move-result v0

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->read()I

    move-result v1

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->read()I

    move-result v2

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->read()I

    move-result v3

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->read()I

    move-result v4

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->read()I

    move-result v5

    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->reset()V

    const/16 v6, 0x28

    const/16 v7, 0xfd

    if-ne v0, v6, :cond_36

    const/16 v6, 0xb5

    if-ne v1, v6, :cond_36

    const/16 v6, 0x2f

    if-ne v2, v6, :cond_36

    if-ne v3, v7, :cond_36

    sget-object v0, Lag/v;->a:Lag/v;

    invoke-static {v0, p0}, Lag/w;->u(Lk7/c;Ljava/io/BufferedInputStream;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0

    :cond_36
    if-ne v0, v7, :cond_50

    const/16 v0, 0x37

    if-ne v1, v0, :cond_50

    const/16 v0, 0x7a

    if-ne v2, v0, :cond_50

    const/16 v0, 0x58

    if-ne v3, v0, :cond_50

    const/16 v0, 0x5a

    if-ne v4, v0, :cond_50

    if-nez v5, :cond_50

    sget-object v0, Lag/u;->a:Lag/u;

    invoke-static {v0, p0}, Lag/w;->u(Lk7/c;Ljava/io/BufferedInputStream;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_50} :catch_51

    :cond_50
    return-object p0

    :catch_51
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 1

    return-void
.end method

.method public c()V
    .registers 1

    return-void
.end method

.method public f(Landroid/content/Context;)V
    .registers 2

    return-void
.end method

.method public g()V
    .registers 1

    return-void
.end method

.method public j()V
    .registers 1

    return-void
.end method

.method public k(Landroid/view/View;Landroidx/fragment/app/FragmentActivity;Z)V
    .registers 4

    return-void
.end method

.method public o(Landroid/view/ViewGroup;Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public p()V
    .registers 1

    return-void
.end method

.method public r(Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 2

    return-void
.end method

.method public s()V
    .registers 1

    return-void
.end method

.method public t()V
    .registers 1

    return-void
.end method

.method public x(Lkd/p;)V
    .registers 2

    return-void
.end method

###### Class k7.c (k7.c)
.class public abstract Lk7/c;
.super Ljava/lang/Object;

# interfaces
.implements Lqe/k;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static g(Ljava/io/Closeable;)V
    .registers 2

    if-eqz p0, :cond_d

    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_6

    return-void

    :catch_6
    const-string p0, "IOUtil"

    const-string v0, "closeSecure IOException"

    invoke-static {p0, v0}, Lcc/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public static final m([S)V
    .registers 2

    const/16 v0, 0x400

    invoke-static {p0, v0}, Ljava/util/Arrays;->fill([SS)V

    return-void
.end method


# virtual methods
.method public c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public e()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public f()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public h(Ly5/b;)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 4

    iget-object v0, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v1

    if-nez v1, :cond_19

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    if-nez v1, :cond_19

    const/4 v1, 0x1

    goto :goto_1a

    :cond_19
    const/4 v1, 0x0

    :goto_1a
    invoke-static {v1}, Ld7/a;->b(Z)V

    const/high16 v1, -0x80000000

    invoke-virtual {p1, v1}, Lf5/a;->g(I)Z

    move-result v1

    if-eqz v1, :cond_27

    const/4 p1, 0x0

    return-object p1

    :cond_27
    invoke-virtual {p0, p1, v0}, Lk7/c;->i(Ly5/b;Ljava/nio/ByteBuffer;)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object p1

    return-object p1
.end method

.method public abstract i(Ly5/b;Ljava/nio/ByteBuffer;)Lcom/google/android/exoplayer2/metadata/Metadata;
.end method

.method public j(Lce/a;)Lee/a;
    .registers 16

    iget-object v0, p1, Lce/a;->u:Lce/a;

    if-nez v0, :cond_b

    new-instance v0, Lce/a;

    invoke-direct {v0, p1}, Lce/a;-><init>(Lce/a;)V

    iput-object v0, p1, Lce/a;->u:Lce/a;

    :cond_b
    iget-object p1, p1, Lce/a;->u:Lce/a;

    move-object v0, p0

    check-cast v0, Lzd/b;

    monitor-enter v0

    :try_start_11
    iget-object v1, v0, Lzd/b;->d:Lzd/a;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lee/a;

    const/4 v2, 0x0

    const-wide/16 v3, 0x1

    if-nez v1, :cond_27

    iget-wide v5, v0, Lzd/b;->a:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Lzd/b;->a:J
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_25

    monitor-exit v0

    return-object v2

    :catchall_25
    move-exception p1

    goto :goto_83

    :cond_27
    :try_start_27
    iget-object v5, v1, Lee/c;->a:Lce/a;

    iget-wide v6, v5, Lce/a;->t:J

    const-wide/16 v8, 0x0

    const-wide v10, 0x7fffffffffffffffL

    cmp-long v12, v6, v8

    if-ltz v12, :cond_37

    goto :goto_58

    :cond_37
    iput-wide v10, v5, Lce/a;->t:J

    iget-object v6, v5, Lce/a;->l:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_56

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lle/u;

    iget-wide v8, v5, Lce/a;->t:J

    iget-wide v12, v7, Lle/u;->e:J

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    iput-wide v7, v5, Lce/a;->t:J

    goto :goto_3f

    :cond_56
    iget-wide v6, v5, Lce/a;->t:J

    :goto_58
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    iget-wide v8, v5, Lce/a;->q:J

    const-wide/16 v10, 0x3e8

    mul-long v6, v6, v10

    add-long/2addr v6, v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    cmp-long v5, v6, v8

    if-gez v5, :cond_7c

    iget-wide v5, v0, Lzd/b;->a:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Lzd/b;->a:J

    iget-wide v5, v0, Lzd/b;->b:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Lzd/b;->b:J

    iget-object v1, v0, Lzd/b;->d:Lzd/a;

    invoke-virtual {v1, p1}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7a
    .catchall {:try_start_27 .. :try_end_7a} :catchall_25

    monitor-exit v0

    return-object v2

    :cond_7c
    :try_start_7c
    iget-wide v5, v0, Lzd/b;->c:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Lzd/b;->c:J
    :try_end_81
    .catchall {:try_start_7c .. :try_end_81} :catchall_25

    monitor-exit v0

    return-object v1

    :goto_83
    :try_start_83
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_25

    throw p1
.end method

.method public abstract k(FFFF)Landroid/graphics/Path;
.end method

.method public abstract l(Ll9/o;)F
.end method

.method public abstract n(I)Landroid/view/View;
.end method

.method public abstract o(I)V
.end method

.method public abstract p(Landroid/graphics/Typeface;Z)V
.end method

.method public abstract q()Z
.end method

.method public abstract r(Ll9/o;F)V
.end method

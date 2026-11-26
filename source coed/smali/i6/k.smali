###### Class i6.k (i6.k)
.class public abstract Li6/k;
.super Li6/e;


# instance fields
.field public j:[B

.field public volatile k:Z


# virtual methods
.method public final a()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Li6/e;->i:Lc7/b0;

    iget-object v1, p0, Li6/e;->b:Lc7/l;

    invoke-virtual {v0, v1}, Lc7/b0;->m(Lc7/l;)J

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_9
    :goto_9
    const/4 v2, -0x1

    if-eq v0, v2, :cond_2f

    iget-boolean v0, p0, Li6/k;->k:Z

    if-nez v0, :cond_2f

    iget-object v0, p0, Li6/k;->j:[B

    array-length v3, v0

    add-int/lit16 v4, v1, 0x4000

    const/16 v5, 0x4000

    if-ge v3, v4, :cond_21

    array-length v3, v0

    add-int/2addr v3, v5

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Li6/k;->j:[B

    :cond_21
    iget-object v0, p0, Li6/e;->i:Lc7/b0;

    iget-object v3, p0, Li6/k;->j:[B

    invoke-virtual {v0, v3, v1, v5}, Lc7/b0;->read([BII)I

    move-result v0

    if-eq v0, v2, :cond_9

    add-int/2addr v1, v0

    goto :goto_9

    :catchall_2d
    move-exception v0

    goto :goto_44

    :cond_2f
    iget-boolean v0, p0, Li6/k;->k:Z

    if-nez v0, :cond_3e

    iget-object v0, p0, Li6/k;->j:[B

    move-object v2, p0

    check-cast v2, Ll6/f$a;

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, v2, Ll6/f$a;->l:[B
    :try_end_3e
    .catchall {:try_start_0 .. :try_end_3e} :catchall_2d

    :cond_3e
    iget-object v0, p0, Li6/e;->i:Lc7/b0;

    invoke-static {v0}, Ld7/j0;->h(Lc7/i;)V

    return-void

    :goto_44
    iget-object v1, p0, Li6/e;->i:Lc7/b0;

    invoke-static {v1}, Ld7/j0;->h(Lc7/i;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Li6/k;->k:Z

    return-void
.end method

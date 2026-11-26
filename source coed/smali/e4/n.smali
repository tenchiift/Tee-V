###### Class e4.n (e4.n)
.class public abstract Le4/n;
.super Le4/c;


# instance fields
.field public g:[B

.field public h:I

.field public volatile i:Z


# direct methods
.method public constructor <init>(La5/l;La5/g;I[B)V
    .registers 12

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v6}, Le4/c;-><init>(La5/e;La5/g;IILe4/o;I)V

    iput-object p4, v0, Le4/n;->g:[B

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Le4/c;->f:La5/e;

    iget-object v1, p0, Le4/c;->d:La5/g;

    invoke-interface {v0, v1}, La5/e;->a(La5/g;)J

    const/4 v0, 0x0

    iput v0, p0, Le4/n;->h:I

    :cond_a
    :goto_a
    const/4 v1, -0x1

    if-eq v0, v1, :cond_3e

    iget-boolean v0, p0, Le4/n;->i:Z

    if-nez v0, :cond_3e

    iget-object v0, p0, Le4/n;->g:[B

    const/16 v2, 0x4000

    if-nez v0, :cond_1c

    new-array v0, v2, [B

    iput-object v0, p0, Le4/n;->g:[B

    goto :goto_2a

    :cond_1c
    array-length v3, v0

    iget v4, p0, Le4/n;->h:I

    add-int/2addr v4, v2

    if-ge v3, v4, :cond_2a

    array-length v3, v0

    add-int/2addr v3, v2

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Le4/n;->g:[B

    :cond_2a
    :goto_2a
    iget-object v0, p0, Le4/c;->f:La5/e;

    iget-object v3, p0, Le4/n;->g:[B

    iget v4, p0, Le4/n;->h:I

    invoke-interface {v0, v3, v4, v2}, La5/e;->read([BII)I

    move-result v0

    if-eq v0, v1, :cond_a

    iget v1, p0, Le4/n;->h:I

    add-int/2addr v1, v0

    iput v1, p0, Le4/n;->h:I

    goto :goto_a

    :catchall_3c
    move-exception v0

    goto :goto_4f

    :cond_3e
    iget-boolean v0, p0, Le4/n;->i:Z

    if-nez v0, :cond_49

    iget-object v0, p0, Le4/n;->g:[B

    iget v1, p0, Le4/n;->h:I

    invoke-virtual {p0, v1, v0}, Le4/n;->k(I[B)V
    :try_end_49
    .catchall {:try_start_0 .. :try_end_49} :catchall_3c

    :cond_49
    iget-object v0, p0, Le4/c;->f:La5/e;

    invoke-static {v0}, Lb5/r;->d(La5/e;)V

    return-void

    :goto_4f
    iget-object v1, p0, Le4/c;->f:La5/e;

    invoke-static {v1}, Lb5/r;->d(La5/e;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le4/n;->i:Z

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Le4/n;->i:Z

    return v0
.end method

.method public final e()J
    .registers 3

    iget v0, p0, Le4/n;->h:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public abstract k(I[B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

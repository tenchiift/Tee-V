###### Class c7.k (c7.k)
.class public final Lc7/k;
.super Ljava/io/InputStream;


# instance fields
.field public final a:Lc7/i;

.field public final b:Lc7/l;

.field public final c:[B

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>(Lc7/i;Lc7/l;)V
    .registers 4

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc7/k;->d:Z

    iput-boolean v0, p0, Lc7/k;->e:Z

    iput-object p1, p0, Lc7/k;->a:Lc7/i;

    iput-object p2, p0, Lc7/k;->b:Lc7/l;

    const/4 p1, 0x1

    new-array p1, p1, [B

    iput-object p1, p0, Lc7/k;->c:[B

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lc7/k;->d:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lc7/k;->a:Lc7/i;

    iget-object v1, p0, Lc7/k;->b:Lc7/l;

    invoke-interface {v0, v1}, Lc7/i;->m(Lc7/l;)J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc7/k;->d:Z

    :cond_e
    return-void
.end method

.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lc7/k;->e:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Lc7/k;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->close()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc7/k;->e:Z

    :cond_c
    return-void
.end method

.method public final read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/k;->c:[B

    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lc7/k;->read([BII)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_c

    return v3

    :cond_c
    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public final read([B)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lc7/k;->read([BII)I

    move-result p1

    return p1
.end method

.method public final read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lc7/k;->e:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ld7/a;->d(Z)V

    invoke-virtual {p0}, Lc7/k;->a()V

    iget-object v0, p0, Lc7/k;->a:Lc7/i;

    invoke-interface {v0, p1, p2, p3}, Lc7/g;->read([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_14

    return p2

    :cond_14
    return p1
.end method

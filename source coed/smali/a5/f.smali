###### Class a5.f (a5.f)
.class public final La5/f;
.super Ljava/io/InputStream;


# instance fields
.field public final a:La5/e;

.field public final b:La5/g;

.field public final c:[B

.field public d:Z

.field public e:Z


# direct methods
.method public constructor <init>(La5/e;La5/g;)V
    .registers 4

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, La5/f;->d:Z

    iput-boolean v0, p0, La5/f;->e:Z

    iput-object p1, p0, La5/f;->a:La5/e;

    iput-object p2, p0, La5/f;->b:La5/g;

    const/4 p1, 0x1

    new-array p1, p1, [B

    iput-object p1, p0, La5/f;->c:[B

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, La5/f;->e:Z

    if-nez v0, :cond_c

    iget-object v0, p0, La5/f;->a:La5/e;

    invoke-interface {v0}, La5/e;->close()V

    const/4 v0, 0x1

    iput-boolean v0, p0, La5/f;->e:Z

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

    iget-object v0, p0, La5/f;->c:[B

    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, La5/f;->read([BII)I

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

    invoke-virtual {p0, p1, v0, v1}, La5/f;->read([BII)I

    move-result p1

    return p1
.end method

.method public final read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, La5/f;->e:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, La1/h;->f(Z)V

    iget-boolean v0, p0, La5/f;->d:Z

    iget-object v2, p0, La5/f;->a:La5/e;

    if-nez v0, :cond_14

    iget-object v0, p0, La5/f;->b:La5/g;

    invoke-interface {v2, v0}, La5/e;->a(La5/g;)J

    iput-boolean v1, p0, La5/f;->d:Z

    :cond_14
    invoke-interface {v2, p1, p2, p3}, La5/e;->read([BII)I

    move-result p1

    return p1
.end method

.method public final skip(J)J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, La5/f;->e:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, La1/h;->f(Z)V

    iget-boolean v0, p0, La5/f;->d:Z

    if-nez v0, :cond_14

    iget-object v0, p0, La5/f;->a:La5/e;

    iget-object v2, p0, La5/f;->b:La5/g;

    invoke-interface {v0, v2}, La5/e;->a(La5/g;)J

    iput-boolean v1, p0, La5/f;->d:Z

    :cond_14
    invoke-super {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method

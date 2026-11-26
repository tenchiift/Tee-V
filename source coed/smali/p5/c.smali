###### Class p5.c (p5.c)
.class public final Lp5/c;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/i;


# instance fields
.field public final a:Ll5/i;

.field public final b:J


# direct methods
.method public constructor <init>(Ll5/i;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v0

    cmp-long p1, v0, p2

    if-ltz p1, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    invoke-static {p1}, Ld7/a;->b(Z)V

    iput-wide p2, p0, Lp5/c;->b:J

    return-void
.end method


# virtual methods
.method public final b([BIIZ)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1, p2, p3, p4}, Ll5/i;->b([BIIZ)Z

    move-result p1

    return p1
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0}, Ll5/i;->d()V

    return-void
.end method

.method public final e([BIIZ)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p2, 0x0

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1, p2, p3, p4}, Ll5/i;->e([BIIZ)Z

    move-result p1

    return p1
.end method

.method public final f(I[BI)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1, p2, p3}, Ll5/i;->f(I[BI)V

    return-void
.end method

.method public final getLength()J
    .registers 5

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0}, Ll5/i;->getLength()J

    move-result-wide v0

    iget-wide v2, p0, Lp5/c;->b:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final getPosition()J
    .registers 5

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0}, Ll5/i;->getPosition()J

    move-result-wide v0

    iget-wide v2, p0, Lp5/c;->b:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final i()J
    .registers 5

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0}, Ll5/i;->i()J

    move-result-wide v0

    iget-wide v2, p0, Lp5/c;->b:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final k(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1}, Ll5/i;->k(I)V

    return-void
.end method

.method public final l(I[BI)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1, p2, p3}, Ll5/i;->l(I[BI)I

    move-result p1

    return p1
.end method

.method public final n(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1}, Ll5/i;->n(I)V

    return-void
.end method

.method public final o(IZ)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p2, 0x1

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1, p2}, Ll5/i;->o(IZ)Z

    move-result p1

    return p1
.end method

.method public final p()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0}, Ll5/i;->p()I

    move-result v0

    return v0
.end method

.method public final read([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1, p2, p3}, Lc7/g;->read([BII)I

    move-result p1

    return p1
.end method

.method public final readFully([BII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lp5/c;->a:Ll5/i;

    invoke-interface {v0, p1, p2, p3}, Ll5/i;->readFully([BII)V

    return-void
.end method

###### Class qe.e (qe.e)
.class public final Lqe/e;
.super Lqe/m;


# instance fields
.field public final a:Ljava/io/OutputStream;

.field public final b:Lqe/h;

.field public final c:Lqe/m;

.field public final d:Lre/c;

.field public final e:I

.field public final f:J

.field public g:J

.field public final h:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;[Lqe/p;Lre/c;Lqe/a;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lqe/e;->g:J

    const/4 v0, 0x1

    new-array v1, v0, [B

    iput-object v1, p0, Lqe/e;->h:[B

    iput-object p1, p0, Lqe/e;->a:Ljava/io/OutputStream;

    iput-object p3, p0, Lqe/e;->d:Lre/c;

    new-instance v1, Lqe/h;

    invoke-direct {v1, p1}, Lqe/h;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Lqe/e;->b:Lqe/h;

    iput-object v1, p0, Lqe/e;->c:Lqe/m;

    array-length v1, p2

    sub-int/2addr v1, v0

    :goto_1b
    if-ltz v1, :cond_38

    aget-object v2, p2, v1

    iget-object v3, p0, Lqe/e;->c:Lqe/m;

    iget-object v2, v2, Lqe/p;->a:Lqe/r;

    iget v4, v2, Lqe/r;->d:I

    if-nez v4, :cond_2d

    new-instance v2, Lqe/x;

    invoke-direct {v2, v3, p4}, Lqe/x;-><init>(Lqe/m;Lqe/a;)V

    goto :goto_33

    :cond_2d
    new-instance v4, Lqe/s;

    invoke-direct {v4, v3, v2, p4}, Lqe/s;-><init>(Lqe/m;Lqe/r;Lqe/a;)V

    move-object v2, v4

    :goto_33
    iput-object v2, p0, Lqe/e;->c:Lqe/m;

    add-int/lit8 v1, v1, -0x1

    goto :goto_1b

    :cond_38
    new-instance p4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p4, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    array-length v2, p2

    sub-int/2addr v2, v0

    invoke-virtual {p4, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v0, 0x0

    :goto_47
    array-length v2, p2

    if-ge v0, v2, :cond_63

    aget-object v2, p2, v0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v2, 0x21

    invoke-static {p4, v2, v3}, Lse/b;->s(Ljava/io/OutputStream;J)V

    aget-object v2, p2, v0

    iget-object v2, v2, Lqe/p;->b:[B

    array-length v3, v2

    int-to-long v3, v3

    invoke-static {p4, v3, v4}, Lse/b;->s(Ljava/io/OutputStream;J)V

    invoke-virtual {p4, v2}, Ljava/io/OutputStream;->write([B)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_47

    :cond_63
    :goto_63
    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p2

    and-int/lit8 p2, p2, 0x3

    if-eqz p2, :cond_6f

    invoke-virtual {p4, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_63

    :cond_6f
    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    array-length p4, p2

    add-int/lit8 p4, p4, 0x4

    iput p4, p0, Lqe/e;->e:I

    const/16 v0, 0x400

    if-gt p4, v0, :cond_96

    array-length v0, p2

    div-int/lit8 v0, v0, 0x4

    int-to-byte v0, v0

    aput-byte v0, p2, v1

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    invoke-static {p1, p2}, Lse/b;->t(Ljava/io/OutputStream;[B)V

    const-wide p1, 0x7ffffffffffffffcL

    int-to-long v0, p4

    sub-long/2addr p1, v0

    iget p3, p3, Lre/c;->a:I

    int-to-long p3, p3

    sub-long/2addr p1, p3

    iput-wide p1, p0, Lqe/e;->f:J

    return-void

    :cond_96
    new-instance p1, Lqe/y;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
.end method


# virtual methods
.method public final a()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/e;->c:Lqe/m;

    invoke-virtual {v0}, Lqe/m;->a()V

    invoke-virtual {p0}, Lqe/e;->b()V

    iget-object v0, p0, Lqe/e;->b:Lqe/h;

    iget-wide v0, v0, Lqe/h;->b:J

    :goto_c
    const-wide/16 v2, 0x3

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    iget-object v6, p0, Lqe/e;->a:Ljava/io/OutputStream;

    cmp-long v7, v2, v4

    if-eqz v7, :cond_1f

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Ljava/io/OutputStream;->write(I)V

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_c

    :cond_1f
    iget-object v0, p0, Lqe/e;->d:Lre/c;

    invoke-virtual {v0}, Lre/c;->a()[B

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public final b()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/e;->b:Lqe/h;

    iget-wide v0, v0, Lqe/h;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_17

    iget-wide v4, p0, Lqe/e;->f:J

    cmp-long v6, v0, v4

    if-gtz v6, :cond_17

    iget-wide v0, p0, Lqe/e;->g:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_17

    return-void

    :cond_17
    new-instance v0, Lqe/b0;

    const-string v1, "XZ Stream has grown too big"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/e;->c:Lqe/m;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    invoke-virtual {p0}, Lqe/e;->b()V

    return-void
.end method

.method public final write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-byte p1, p1

    iget-object v0, p0, Lqe/e;->h:[B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lqe/e;->write([BII)V

    return-void
.end method

.method public final write([BII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/e;->c:Lqe/m;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    iget-object v0, p0, Lqe/e;->d:Lre/c;

    invoke-virtual {v0, p1, p2, p3}, Lre/c;->c([BII)V

    iget-wide p1, p0, Lqe/e;->g:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lqe/e;->g:J

    invoke-virtual {p0}, Lqe/e;->b()V

    return-void
.end method

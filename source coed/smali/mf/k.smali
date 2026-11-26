###### Class mf.k (mf.k)
.class public final Lmf/k;
.super Ljava/lang/Object;


# instance fields
.field public final a:J

.field public final b:[B

.field public final c:I


# direct methods
.method public constructor <init>(J[B)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lmf/k;->a:J

    iput-object p3, p0, Lmf/k;->b:[B

    array-length p1, p3

    add-int/lit8 p1, p1, 0x1e

    iput p1, p0, Lmf/k;->c:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/OutputStream;I)V
    .registers 5

    const/16 v0, 0x23

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Led/j;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/16 p2, 0x20

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    iget-wide v0, p0, Lmf/k;->a:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Led/j;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    const-string p2, " | "

    invoke-static {p1, p2}, Led/j;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    iget-object p2, p0, Lmf/k;->b:[B

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    instance-of v0, p1, Lmf/k;

    if-eqz v0, :cond_1a

    check-cast p1, Lmf/k;

    iget-wide v0, p1, Lmf/k;->a:J

    iget-wide v2, p0, Lmf/k;->a:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_1a

    iget-object v0, p0, Lmf/k;->b:[B

    iget-object p1, p1, Lmf/k;->b:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Lmf/k;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    iget-object v1, p0, Lmf/k;->b:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lmf/k;->a(Ljava/io/OutputStream;I)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

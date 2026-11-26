###### Class le.f (le.f)
.class public final Lle/f;
.super Lle/h;


# instance fields
.field public final c:S

.field public final d:B

.field public final e:Lae/b$b;

.field public final f:B

.field public final g:[B

.field public transient h:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(SBB[B)V
    .registers 6

    invoke-static {p3}, Lae/b$b;->a(B)Lae/b$b;

    move-result-object v0

    invoke-direct {p0}, Lle/h;-><init>()V

    iput-short p1, p0, Lle/f;->c:S

    iput-byte p2, p0, Lle/f;->d:B

    iput-byte p3, p0, Lle/f;->f:B

    if-eqz v0, :cond_10

    goto :goto_14

    :cond_10
    invoke-static {p3}, Lae/b$b;->a(B)Lae/b$b;

    move-result-object v0

    :goto_14
    iput-object v0, p0, Lle/f;->e:Lae/b$b;

    iput-object p4, p0, Lle/f;->g:[B

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/DataOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-short v0, p0, Lle/f;->c:S

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget-byte v0, p0, Lle/f;->d:B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget-byte v0, p0, Lle/f;->f:B

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget-object v0, p0, Lle/f;->g:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method

.method public final c()Ljava/io/DataInputStream;
    .registers 4

    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    iget-object v2, p0, Lle/f;->g:[B

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public final d()I
    .registers 10

    iget-object v0, p0, Lle/f;->h:Ljava/lang/Integer;

    if-nez v0, :cond_3c

    invoke-virtual {p0}, Lle/h;->b()V

    iget-object v0, p0, Lle/h;->a:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_12
    array-length v4, v0

    if-ge v3, v4, :cond_2b

    and-int/lit8 v4, v3, 0x1

    const-wide/16 v5, 0xff

    if-lez v4, :cond_20

    aget-byte v4, v0, v3

    int-to-long v7, v4

    and-long/2addr v5, v7

    goto :goto_27

    :cond_20
    aget-byte v4, v0, v3

    int-to-long v7, v4

    and-long/2addr v5, v7

    const/16 v4, 0x8

    shl-long/2addr v5, v4

    :goto_27
    add-long/2addr v1, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_2b
    const/16 v0, 0x10

    shr-long v3, v1, v0

    const-wide/32 v5, 0xffff

    and-long/2addr v3, v5

    add-long/2addr v1, v3

    and-long/2addr v1, v5

    long-to-int v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lle/f;->h:Ljava/lang/Integer;

    :cond_3c
    iget-object v0, p0, Lle/f;->h:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-short v1, p0, Lle/f;->c:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-byte v2, p0, Lle/f;->d:B

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lle/f;->e:Lae/b$b;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lle/f;->g:[B

    invoke-static {v1}, Lne/b;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

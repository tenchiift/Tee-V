###### Class y3.a (y3.a)
.class public final Ly3/a;
.super Ljava/lang/Object;


# static fields
.field public static final f:Ly3/a;


# instance fields
.field public final a:J

.field public final b:I

.field public final c:I

.field public final d:J

.field public final e:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ly3/a;

    const-wide/32 v5, 0x240c8400

    const v7, 0x14000

    const-wide/32 v1, 0xa00000

    const/16 v3, 0xc8

    const/16 v4, 0x2710

    invoke-direct/range {v0 .. v7}, Ly3/a;-><init>(JIIJI)V

    sput-object v0, Ly3/a;->f:Ly3/a;

    return-void
.end method

.method public constructor <init>(JIIJI)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ly3/a;->a:J

    iput p3, p0, Ly3/a;->b:I

    iput p4, p0, Ly3/a;->c:I

    iput-wide p5, p0, Ly3/a;->d:J

    iput p7, p0, Ly3/a;->e:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ly3/a;->c:I

    return v0
.end method

.method public final b()J
    .registers 3

    iget-wide v0, p0, Ly3/a;->d:J

    return-wide v0
.end method

.method public final c()I
    .registers 2

    iget v0, p0, Ly3/a;->b:I

    return v0
.end method

.method public final d()I
    .registers 2

    iget v0, p0, Ly3/a;->e:I

    return v0
.end method

.method public final e()J
    .registers 3

    iget-wide v0, p0, Ly3/a;->a:J

    return-wide v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p1, p0, :cond_3

    goto :goto_35

    :cond_3
    instance-of v0, p1, Ly3/a;

    if-eqz v0, :cond_37

    check-cast p1, Ly3/a;

    iget-wide v0, p0, Ly3/a;->a:J

    invoke-virtual {p1}, Ly3/a;->e()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_37

    iget v0, p0, Ly3/a;->b:I

    invoke-virtual {p1}, Ly3/a;->c()I

    move-result v1

    if-ne v0, v1, :cond_37

    iget v0, p0, Ly3/a;->c:I

    invoke-virtual {p1}, Ly3/a;->a()I

    move-result v1

    if-ne v0, v1, :cond_37

    iget-wide v0, p0, Ly3/a;->d:J

    invoke-virtual {p1}, Ly3/a;->b()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_37

    iget v0, p0, Ly3/a;->e:I

    invoke-virtual {p1}, Ly3/a;->d()I

    move-result p1

    if-ne v0, p1, :cond_37

    :goto_35
    const/4 p1, 0x1

    return p1

    :cond_37
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 8

    iget-wide v0, p0, Ly3/a;->a:J

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v1, v0

    const v0, 0xf4243

    xor-int/2addr v1, v0

    mul-int v1, v1, v0

    iget v3, p0, Ly3/a;->b:I

    xor-int/2addr v1, v3

    mul-int v1, v1, v0

    iget v3, p0, Ly3/a;->c:I

    xor-int/2addr v1, v3

    mul-int v1, v1, v0

    iget-wide v3, p0, Ly3/a;->d:J

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v2, v3

    xor-int/2addr v1, v2

    mul-int v1, v1, v0

    iget v0, p0, Ly3/a;->e:I

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EventStoreConfig{maxStorageSizeInBytes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Ly3/a;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", loadBatchSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ly3/a;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", criticalSectionEnterTimeoutMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ly3/a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", eventCleanUpAge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ly3/a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", maxBlobByteSizePerRow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ly3/a;->e:I

    const-string v2, "}"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class t3.b (t3.b)
.class public final Lt3/b;
.super Lt3/f;


# instance fields
.field public final a:Lt3/f$a;

.field public final b:J


# direct methods
.method public constructor <init>(Lt3/f$a;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt3/b;->a:Lt3/f$a;

    iput-wide p2, p0, Lt3/b;->b:J

    return-void
.end method


# virtual methods
.method public final a()J
    .registers 3

    iget-wide v0, p0, Lt3/b;->b:J

    return-wide v0
.end method

.method public final b()Lt3/f$a;
    .registers 2

    iget-object v0, p0, Lt3/b;->a:Lt3/f$a;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    if-ne p1, p0, :cond_3

    goto :goto_1f

    :cond_3
    instance-of v0, p1, Lt3/f;

    if-eqz v0, :cond_21

    check-cast p1, Lt3/f;

    iget-object v0, p0, Lt3/b;->a:Lt3/f$a;

    invoke-virtual {p1}, Lt3/f;->b()Lt3/f$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-wide v0, p0, Lt3/b;->b:J

    invoke-virtual {p1}, Lt3/f;->a()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-nez p1, :cond_21

    :goto_1f
    const/4 p1, 0x1

    return p1

    :cond_21
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 7

    iget-object v0, p0, Lt3/b;->a:Lt3/f$a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int v0, v0, v1

    const/16 v1, 0x20

    iget-wide v2, p0, Lt3/b;->b:J

    ushr-long v4, v2, v1

    xor-long/2addr v2, v4

    long-to-int v1, v2

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BackendResponse{status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lt3/b;->a:Lt3/f$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", nextRequestWaitMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lt3/b;->b:J

    const-string v3, "}"

    invoke-static {v0, v1, v2, v3}, La0/g;->d(Ljava/lang/StringBuilder;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

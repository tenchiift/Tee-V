###### Class r3.k (r3.k)
.class public final Lr3/k;
.super Lr3/q;


# instance fields
.field public final a:J

.field public final b:Ljava/lang/Integer;

.field public final c:J

.field public final d:[B

.field public final e:Ljava/lang/String;

.field public final f:J

.field public final g:Lr3/s;


# direct methods
.method public constructor <init>(JLjava/lang/Integer;J[BLjava/lang/String;JLr3/s;)V
    .registers 11

    invoke-direct {p0}, Lr3/q;-><init>()V

    iput-wide p1, p0, Lr3/k;->a:J

    iput-object p3, p0, Lr3/k;->b:Ljava/lang/Integer;

    iput-wide p4, p0, Lr3/k;->c:J

    iput-object p6, p0, Lr3/k;->d:[B

    iput-object p7, p0, Lr3/k;->e:Ljava/lang/String;

    iput-wide p8, p0, Lr3/k;->f:J

    iput-object p10, p0, Lr3/k;->g:Lr3/s;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lr3/k;->b:Ljava/lang/Integer;

    return-object v0
.end method

.method public final b()J
    .registers 3

    iget-wide v0, p0, Lr3/k;->a:J

    return-wide v0
.end method

.method public final c()J
    .registers 3

    iget-wide v0, p0, Lr3/k;->c:J

    return-wide v0
.end method

.method public final d()Lr3/s;
    .registers 2

    iget-object v0, p0, Lr3/k;->g:Lr3/s;

    return-object v0
.end method

.method public final e()[B
    .registers 2

    iget-object v0, p0, Lr3/k;->d:[B

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p1, p0, :cond_4

    goto/16 :goto_7d

    :cond_4
    instance-of v0, p1, Lr3/q;

    if-eqz v0, :cond_7f

    check-cast p1, Lr3/q;

    iget-wide v0, p0, Lr3/k;->a:J

    invoke-virtual {p1}, Lr3/q;->b()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_7f

    iget-object v0, p0, Lr3/k;->b:Ljava/lang/Integer;

    if-nez v0, :cond_1f

    invoke-virtual {p1}, Lr3/q;->a()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_7f

    goto :goto_29

    :cond_1f
    invoke-virtual {p1}, Lr3/q;->a()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    :goto_29
    iget-wide v0, p0, Lr3/k;->c:J

    invoke-virtual {p1}, Lr3/q;->c()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_7f

    instance-of v0, p1, Lr3/k;

    if-eqz v0, :cond_3d

    move-object v0, p1

    check-cast v0, Lr3/k;

    iget-object v0, v0, Lr3/k;->d:[B

    goto :goto_41

    :cond_3d
    invoke-virtual {p1}, Lr3/q;->e()[B

    move-result-object v0

    :goto_41
    iget-object v1, p0, Lr3/k;->d:[B

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_7f

    iget-object v0, p0, Lr3/k;->e:Ljava/lang/String;

    if-nez v0, :cond_54

    invoke-virtual {p1}, Lr3/q;->f()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7f

    goto :goto_5e

    :cond_54
    invoke-virtual {p1}, Lr3/q;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    :goto_5e
    iget-wide v0, p0, Lr3/k;->f:J

    invoke-virtual {p1}, Lr3/q;->g()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_7f

    iget-object v0, p0, Lr3/k;->g:Lr3/s;

    if-nez v0, :cond_73

    invoke-virtual {p1}, Lr3/q;->d()Lr3/s;

    move-result-object p1

    if-nez p1, :cond_7f

    goto :goto_7d

    :cond_73
    invoke-virtual {p1}, Lr3/q;->d()Lr3/s;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7f

    :goto_7d
    const/4 p1, 0x1

    return p1

    :cond_7f
    const/4 p1, 0x0

    return p1
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/k;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final g()J
    .registers 3

    iget-wide v0, p0, Lr3/k;->f:J

    return-wide v0
.end method

.method public final hashCode()I
    .registers 9

    iget-wide v0, p0, Lr3/k;->a:J

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v1, v0

    const v0, 0xf4243

    xor-int/2addr v1, v0

    mul-int v1, v1, v0

    const/4 v3, 0x0

    iget-object v4, p0, Lr3/k;->b:Ljava/lang/Integer;

    if-nez v4, :cond_15

    const/4 v4, 0x0

    goto :goto_19

    :cond_15
    invoke-virtual {v4}, Ljava/lang/Integer;->hashCode()I

    move-result v4

    :goto_19
    xor-int/2addr v1, v4

    mul-int v1, v1, v0

    iget-wide v4, p0, Lr3/k;->c:J

    ushr-long v6, v4, v2

    xor-long/2addr v4, v6

    long-to-int v5, v4

    xor-int/2addr v1, v5

    mul-int v1, v1, v0

    iget-object v4, p0, Lr3/k;->d:[B

    invoke-static {v4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    xor-int/2addr v1, v4

    mul-int v1, v1, v0

    iget-object v4, p0, Lr3/k;->e:Ljava/lang/String;

    if-nez v4, :cond_34

    const/4 v4, 0x0

    goto :goto_38

    :cond_34
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    :goto_38
    xor-int/2addr v1, v4

    mul-int v1, v1, v0

    iget-wide v4, p0, Lr3/k;->f:J

    ushr-long v6, v4, v2

    xor-long/2addr v4, v6

    long-to-int v2, v4

    xor-int/2addr v1, v2

    mul-int v1, v1, v0

    iget-object v0, p0, Lr3/k;->g:Lr3/s;

    if-nez v0, :cond_49

    goto :goto_4d

    :cond_49
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_4d
    xor-int v0, v1, v3

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LogEvent{eventTimeMs="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lr3/k;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", eventCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/k;->b:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", eventUptimeMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lr3/k;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", sourceExtension="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/k;->d:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", sourceExtensionJsonProto3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/k;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", timezoneOffsetSeconds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lr3/k;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", networkConnectionInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/k;->g:Lr3/s;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class r3.k.a (r3.k$a)
.class public final Lr3/k$a;
.super Lr3/q$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/Long;

.field public b:Ljava/lang/Integer;

.field public c:Ljava/lang/Long;

.field public d:[B

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/Long;

.field public g:Lr3/n;

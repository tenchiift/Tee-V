###### Class s3.b (s3.b)
.class public final Ls3/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ls3/c;

.field public final b:Ljava/lang/String;

.field public final c:Lp3/a;

.field public final d:Lj7/k;

.field public final e:Lp3/b;


# direct methods
.method public constructor <init>(Ls3/c;Lp3/a;Lp3/b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls3/b;->a:Ls3/c;

    const-string p1, "CAST_SENDER_SDK"

    iput-object p1, p0, Ls3/b;->b:Ljava/lang/String;

    iput-object p2, p0, Ls3/b;->c:Lp3/a;

    sget-object p1, Lj7/k;->a:Lj7/k;

    iput-object p1, p0, Ls3/b;->d:Lj7/k;

    iput-object p3, p0, Ls3/b;->e:Lp3/b;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p1, p0, :cond_3

    goto :goto_3b

    :cond_3
    instance-of v0, p1, Ls3/b;

    if-eqz v0, :cond_3d

    check-cast p1, Ls3/b;

    iget-object v0, p0, Ls3/b;->a:Ls3/c;

    iget-object v1, p1, Ls3/b;->a:Ls3/c;

    invoke-virtual {v0, v1}, Ls3/c;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Ls3/b;->b:Ljava/lang/String;

    iget-object v1, p1, Ls3/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Ls3/b;->c:Lp3/a;

    iget-object v1, p1, Ls3/b;->c:Lp3/a;

    invoke-virtual {v0, v1}, Lp3/a;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Ls3/b;->d:Lj7/k;

    iget-object v1, p1, Ls3/b;->d:Lj7/k;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Ls3/b;->e:Lp3/b;

    iget-object p1, p1, Ls3/b;->e:Lp3/b;

    invoke-virtual {v0, p1}, Lp3/b;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    :goto_3b
    const/4 p1, 0x1

    return p1

    :cond_3d
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Ls3/b;->a:Ls3/c;

    invoke-virtual {v0}, Ls3/c;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int v0, v0, v1

    iget-object v2, p0, Ls3/b;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-object v2, p0, Ls3/b;->c:Lp3/a;

    invoke-virtual {v2}, Lp3/a;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-object v2, p0, Ls3/b;->d:Lj7/k;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-object v1, p0, Ls3/b;->e:Lp3/b;

    invoke-virtual {v1}, Lp3/b;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SendRequest{transportContext="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ls3/b;->a:Ls3/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", transportName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ls3/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ls3/b;->c:Lp3/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", transformer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ls3/b;->d:Lj7/k;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", encoding="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ls3/b;->e:Lp3/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class r3.l (r3.l)
.class public final Lr3/l;
.super Lr3/r;


# instance fields
.field public final a:J

.field public final b:J

.field public final c:Lr3/j;

.field public final d:Ljava/lang/Integer;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/util/ArrayList;

.field public final g:Lr3/t;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(JJLr3/j;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 10

    sget-object v0, Lr3/t;->a:Lr3/t;

    invoke-direct {p0}, Lr3/r;-><init>()V

    iput-wide p1, p0, Lr3/l;->a:J

    iput-wide p3, p0, Lr3/l;->b:J

    iput-object p5, p0, Lr3/l;->c:Lr3/j;

    iput-object p6, p0, Lr3/l;->d:Ljava/lang/Integer;

    iput-object p7, p0, Lr3/l;->e:Ljava/lang/String;

    iput-object p8, p0, Lr3/l;->f:Ljava/util/ArrayList;

    iput-object v0, p0, Lr3/l;->g:Lr3/t;

    return-void
.end method


# virtual methods
.method public final a()Lr3/p;
    .registers 2

    iget-object v0, p0, Lr3/l;->c:Lr3/j;

    return-object v0
.end method

.method public final b()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lr3/q;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lr3/l;->f:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lr3/l;->d:Ljava/lang/Integer;

    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/l;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Lr3/t;
    .registers 2

    iget-object v0, p0, Lr3/l;->g:Lr3/t;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p1, p0, :cond_4

    goto/16 :goto_87

    :cond_4
    instance-of v0, p1, Lr3/r;

    if-eqz v0, :cond_89

    check-cast p1, Lr3/r;

    iget-wide v0, p0, Lr3/l;->a:J

    invoke-virtual {p1}, Lr3/r;->f()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_89

    iget-wide v0, p0, Lr3/l;->b:J

    invoke-virtual {p1}, Lr3/r;->g()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_89

    iget-object v0, p0, Lr3/l;->c:Lr3/j;

    if-nez v0, :cond_29

    invoke-virtual {p1}, Lr3/r;->a()Lr3/p;

    move-result-object v0

    if-nez v0, :cond_89

    goto :goto_33

    :cond_29
    invoke-virtual {p1}, Lr3/r;->a()Lr3/p;

    move-result-object v1

    invoke-virtual {v0, v1}, Lr3/j;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    :goto_33
    iget-object v0, p0, Lr3/l;->d:Ljava/lang/Integer;

    if-nez v0, :cond_3e

    invoke-virtual {p1}, Lr3/r;->c()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_89

    goto :goto_48

    :cond_3e
    invoke-virtual {p1}, Lr3/r;->c()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    :goto_48
    iget-object v0, p0, Lr3/l;->e:Ljava/lang/String;

    if-nez v0, :cond_53

    invoke-virtual {p1}, Lr3/r;->d()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_89

    goto :goto_5d

    :cond_53
    invoke-virtual {p1}, Lr3/r;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    :goto_5d
    iget-object v0, p0, Lr3/l;->f:Ljava/util/ArrayList;

    if-nez v0, :cond_68

    invoke-virtual {p1}, Lr3/r;->b()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_89

    goto :goto_72

    :cond_68
    invoke-virtual {p1}, Lr3/r;->b()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    :goto_72
    iget-object v0, p0, Lr3/l;->g:Lr3/t;

    if-nez v0, :cond_7d

    invoke-virtual {p1}, Lr3/r;->e()Lr3/t;

    move-result-object p1

    if-nez p1, :cond_89

    goto :goto_87

    :cond_7d
    invoke-virtual {p1}, Lr3/r;->e()Lr3/t;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_89

    :goto_87
    const/4 p1, 0x1

    return p1

    :cond_89
    const/4 p1, 0x0

    return p1
.end method

.method public final f()J
    .registers 3

    iget-wide v0, p0, Lr3/l;->a:J

    return-wide v0
.end method

.method public final g()J
    .registers 3

    iget-wide v0, p0, Lr3/l;->b:J

    return-wide v0
.end method

.method public final hashCode()I
    .registers 8

    iget-wide v0, p0, Lr3/l;->a:J

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v1, v0

    const v0, 0xf4243

    xor-int/2addr v1, v0

    mul-int v1, v1, v0

    iget-wide v3, p0, Lr3/l;->b:J

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v2, v3

    xor-int/2addr v1, v2

    mul-int v1, v1, v0

    const/4 v2, 0x0

    iget-object v3, p0, Lr3/l;->c:Lr3/j;

    if-nez v3, :cond_1e

    const/4 v3, 0x0

    goto :goto_22

    :cond_1e
    invoke-virtual {v3}, Lr3/j;->hashCode()I

    move-result v3

    :goto_22
    xor-int/2addr v1, v3

    mul-int v1, v1, v0

    iget-object v3, p0, Lr3/l;->d:Ljava/lang/Integer;

    if-nez v3, :cond_2b

    const/4 v3, 0x0

    goto :goto_2f

    :cond_2b
    invoke-virtual {v3}, Ljava/lang/Integer;->hashCode()I

    move-result v3

    :goto_2f
    xor-int/2addr v1, v3

    mul-int v1, v1, v0

    iget-object v3, p0, Lr3/l;->e:Ljava/lang/String;

    if-nez v3, :cond_38

    const/4 v3, 0x0

    goto :goto_3c

    :cond_38
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_3c
    xor-int/2addr v1, v3

    mul-int v1, v1, v0

    iget-object v3, p0, Lr3/l;->f:Ljava/util/ArrayList;

    if-nez v3, :cond_45

    const/4 v3, 0x0

    goto :goto_49

    :cond_45
    invoke-virtual {v3}, Ljava/util/ArrayList;->hashCode()I

    move-result v3

    :goto_49
    xor-int/2addr v1, v3

    mul-int v1, v1, v0

    iget-object v0, p0, Lr3/l;->g:Lr3/t;

    if-nez v0, :cond_51

    goto :goto_55

    :cond_51
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_55
    xor-int v0, v1, v2

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LogRequest{requestTimeMs="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lr3/l;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", requestUptimeMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lr3/l;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", clientInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/l;->c:Lr3/j;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", logSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/l;->d:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", logSourceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/l;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", logEvents="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/l;->f:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", qosTier="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/l;->g:Lr3/t;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

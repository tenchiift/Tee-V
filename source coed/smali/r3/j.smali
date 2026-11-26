###### Class r3.j (r3.j)
.class public final Lr3/j;
.super Lr3/p;


# instance fields
.field public final a:Lr3/p$a;

.field public final b:Lr3/h;


# direct methods
.method public constructor <init>(Lr3/h;)V
    .registers 3

    invoke-direct {p0}, Lr3/p;-><init>()V

    sget-object v0, Lr3/p$a;->a:Lr3/p$a;

    iput-object v0, p0, Lr3/j;->a:Lr3/p$a;

    iput-object p1, p0, Lr3/j;->b:Lr3/h;

    return-void
.end method


# virtual methods
.method public final a()Lr3/a;
    .registers 2

    iget-object v0, p0, Lr3/j;->b:Lr3/h;

    return-object v0
.end method

.method public final b()Lr3/p$a;
    .registers 2

    iget-object v0, p0, Lr3/j;->a:Lr3/p$a;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p1, p0, :cond_3

    goto :goto_33

    :cond_3
    instance-of v0, p1, Lr3/p;

    if-eqz v0, :cond_35

    check-cast p1, Lr3/p;

    iget-object v0, p0, Lr3/j;->a:Lr3/p$a;

    if-nez v0, :cond_14

    invoke-virtual {p1}, Lr3/p;->b()Lr3/p$a;

    move-result-object v0

    if-nez v0, :cond_35

    goto :goto_1e

    :cond_14
    invoke-virtual {p1}, Lr3/p;->b()Lr3/p$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    :goto_1e
    iget-object v0, p0, Lr3/j;->b:Lr3/h;

    if-nez v0, :cond_29

    invoke-virtual {p1}, Lr3/p;->a()Lr3/a;

    move-result-object p1

    if-nez p1, :cond_35

    goto :goto_33

    :cond_29
    invoke-virtual {p1}, Lr3/p;->a()Lr3/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lr3/h;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    :goto_33
    const/4 p1, 0x1

    return p1

    :cond_35
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    const/4 v0, 0x0

    iget-object v1, p0, Lr3/j;->a:Lr3/p$a;

    if-nez v1, :cond_7

    const/4 v1, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_b
    const v2, 0xf4243

    xor-int/2addr v1, v2

    mul-int v1, v1, v2

    iget-object v2, p0, Lr3/j;->b:Lr3/h;

    if-nez v2, :cond_16

    goto :goto_1a

    :cond_16
    invoke-virtual {v2}, Lr3/h;->hashCode()I

    move-result v0

    :goto_1a
    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClientInfo{clientType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lr3/j;->a:Lr3/p$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", androidClientInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/j;->b:Lr3/h;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

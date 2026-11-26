###### Class p3.a (p3.a)
.class public final Lp3/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/Integer;

.field public final b:Lcom/google/android/gms/internal/cast/x2;

.field public final c:Lp3/c;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Lcom/google/android/gms/internal/cast/x2;Lp3/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp3/a;->a:Ljava/lang/Integer;

    iput-object p2, p0, Lp3/a;->b:Lcom/google/android/gms/internal/cast/x2;

    iput-object p3, p0, Lp3/a;->c:Lp3/c;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lp3/a;->a:Ljava/lang/Integer;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p1, p0, :cond_3

    goto :goto_32

    :cond_3
    instance-of v0, p1, Lp3/a;

    if-eqz v0, :cond_34

    check-cast p1, Lp3/a;

    iget-object v0, p0, Lp3/a;->a:Ljava/lang/Integer;

    if-nez v0, :cond_14

    invoke-virtual {p1}, Lp3/a;->a()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_34

    goto :goto_1e

    :cond_14
    invoke-virtual {p1}, Lp3/a;->a()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    :goto_1e
    iget-object v0, p0, Lp3/a;->b:Lcom/google/android/gms/internal/cast/x2;

    iget-object v1, p1, Lp3/a;->b:Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/i6;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lp3/a;->c:Lp3/c;

    iget-object p1, p1, Lp3/a;->c:Lp3/c;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    :goto_32
    const/4 p1, 0x1

    return p1

    :cond_34
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lp3/a;->a:Ljava/lang/Integer;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Integer;->hashCode()I

    move-result v0

    :goto_a
    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int v0, v0, v1

    iget-object v2, p0, Lp3/a;->b:Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/cast/i6;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int v0, v0, v1

    iget-object v1, p0, Lp3/a;->c:Lp3/c;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Event{code="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lp3/a;->a:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", payload="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lp3/a;->b:Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", priority="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lp3/a;->c:Lp3/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

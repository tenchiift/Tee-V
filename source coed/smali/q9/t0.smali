###### Class q9.t0 (q9.t0)
.class public final Lq9/t0;
.super Lq9/v;


# instance fields
.field public final transient d:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field public transient e:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    invoke-direct {p0}, Lq9/v;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lq9/t0;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;I)V"
        }
    .end annotation

    invoke-direct {p0}, Lq9/v;-><init>()V

    iput-object p1, p0, Lq9/t0;->d:Ljava/lang/Object;

    iput p2, p0, Lq9/t0;->e:I

    return-void
.end method


# virtual methods
.method public final E()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final F()Lq9/v0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/v0<",
            "TE;>;"
        }
    .end annotation

    new-instance v0, Lq9/x;

    iget-object v1, p0, Lq9/t0;->d:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lq9/x;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final K()Lq9/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/t0;->d:Ljava/lang/Object;

    invoke-static {v0}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    return-object v0
.end method

.method public final O()Z
    .registers 2

    iget v0, p0, Lq9/t0;->e:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lq9/t0;->d:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lq9/t0;->e:I

    if-nez v0, :cond_c

    iget-object v0, p0, Lq9/t0;->d:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iput v0, p0, Lq9/t0;->e:I

    :cond_c
    return v0
.end method

.method public final size()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lq9/t0;->d:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v(I[Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lq9/t0;->d:Ljava/lang/Object;

    aput-object v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

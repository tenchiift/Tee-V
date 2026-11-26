###### Class androidx.mediarouter.media.o (androidx.mediarouter.media.o)
.class public final Landroidx/mediarouter/media/o;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/os/Bundle;

.field public b:Landroidx/mediarouter/media/v;


# direct methods
.method public constructor <init>(Landroid/os/Bundle;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/o;->a:Landroid/os/Bundle;

    return-void
.end method

.method public constructor <init>(Landroidx/mediarouter/media/v;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1b

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/o;->a:Landroid/os/Bundle;

    iput-object p1, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    const-string v1, "selector"

    iget-object p1, p1, Landroidx/mediarouter/media/v;->a:Landroid/os/Bundle;

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string p1, "activeScan"

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_1b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "selector must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    if-nez v0, :cond_18

    iget-object v0, p0, Landroidx/mediarouter/media/o;->a:Landroid/os/Bundle;

    const-string v1, "selector"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v0}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    if-nez v0, :cond_18

    sget-object v0, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    iput-object v0, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    :cond_18
    return-void
.end method

.method public final b()Z
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/o;->a:Landroid/os/Bundle;

    const-string v1, "activeScan"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    instance-of v0, p1, Landroidx/mediarouter/media/o;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    check-cast p1, Landroidx/mediarouter/media/o;

    invoke-virtual {p0}, Landroidx/mediarouter/media/o;->a()V

    iget-object v0, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {p1}, Landroidx/mediarouter/media/o;->a()V

    iget-object v2, p1, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, v2}, Landroidx/mediarouter/media/v;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Landroidx/mediarouter/media/o;->b()Z

    move-result v0

    invoke-virtual {p1}, Landroidx/mediarouter/media/o;->b()Z

    move-result p1

    if-ne v0, p1, :cond_23

    const/4 p1, 0x1

    return p1

    :cond_23
    return v1
.end method

.method public final hashCode()I
    .registers 3

    invoke-virtual {p0}, Landroidx/mediarouter/media/o;->a()V

    iget-object v0, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v0}, Landroidx/mediarouter/media/v;->hashCode()I

    move-result v0

    invoke-virtual {p0}, Landroidx/mediarouter/media/o;->b()Z

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DiscoveryRequest{ selector="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/mediarouter/media/o;->a()V

    iget-object v1, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", activeScan="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/mediarouter/media/o;->b()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isValid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/mediarouter/media/o;->a()V

    iget-object v1, p0, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v1}, Landroidx/mediarouter/media/v;->a()V

    iget-object v1, v1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

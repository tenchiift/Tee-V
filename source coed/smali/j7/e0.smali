###### Class j7.e0 (j7.e0)
.class public final Lj7/e0;
.super Li7/a$c;


# instance fields
.field public final synthetic a:Lj7/c;


# direct methods
.method public synthetic constructor <init>(Lj7/c;)V
    .registers 2

    iput-object p1, p0, Lj7/e0;->a:Lj7/c;

    invoke-direct {p0}, Li7/a$c;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 4

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lj7/e0;->a:Lj7/c;

    iget-object v1, v1, Lj7/c;->d:Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/a$c;

    invoke-virtual {v1, p1}, Li7/a$c;->a(I)V

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public final b(I)V
    .registers 8

    iget-object v0, p0, Lj7/e0;->a:Lj7/c;

    invoke-static {v0, p1}, Lj7/c;->k(Lj7/c;I)V

    iget-object v1, v0, Lj7/f;->a:Lj7/s;

    if-eqz v1, :cond_25

    :try_start_9
    invoke-interface {v1, p1}, Lj7/s;->J0(I)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_d

    goto :goto_25

    :catch_d
    sget-object v1, Lj7/f;->b:Lo7/b;

    const-class v2, Lj7/s;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "notifySessionEnded"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    aput-object v2, v3, v4

    const-string v2, "Unable to call %s on %s."

    invoke-virtual {v1, v2, v3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    :goto_25
    new-instance v1, Ljava/util/HashSet;

    iget-object v0, v0, Lj7/c;->d:Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/a$c;

    invoke-virtual {v1, p1}, Li7/a$c;->b(I)V

    goto :goto_30

    :cond_40
    return-void
.end method

.method public final c(Lcom/google/android/gms/cast/ApplicationMetadata;)V
    .registers 4

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lj7/e0;->a:Lj7/c;

    iget-object v1, v1, Lj7/c;->d:Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/a$c;

    invoke-virtual {v1, p1}, Li7/a$c;->c(Lcom/google/android/gms/cast/ApplicationMetadata;)V

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public final d()V
    .registers 3

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lj7/e0;->a:Lj7/c;

    iget-object v1, v1, Lj7/c;->d:Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/a$c;

    invoke-virtual {v1}, Li7/a$c;->d()V

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public final e(I)V
    .registers 4

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lj7/e0;->a:Lj7/c;

    iget-object v1, v1, Lj7/c;->d:Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/a$c;

    invoke-virtual {v1, p1}, Li7/a$c;->e(I)V

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public final f()V
    .registers 3

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lj7/e0;->a:Lj7/c;

    iget-object v1, v1, Lj7/c;->d:Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/a$c;

    invoke-virtual {v1}, Li7/a$c;->f()V

    goto :goto_d

    :cond_1d
    return-void
.end method

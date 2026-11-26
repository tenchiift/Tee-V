###### Class j7.f0 (j7.f0)
.class public final Lj7/f0;
.super Li7/w0;


# instance fields
.field public final synthetic a:Lj7/c;


# direct methods
.method public synthetic constructor <init>(Lj7/c;)V
    .registers 2

    iput-object p1, p0, Lj7/f0;->a:Lj7/c;

    invoke-direct {p0}, Li7/w0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Lj7/f0;->a:Lj7/c;

    iget-object v1, v0, Lj7/c;->e:Lj7/o0;

    if-nez v1, :cond_7

    return-void

    :cond_7
    :try_start_7
    iget-object v0, v0, Lj7/c;->i:Lk7/d;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lk7/d;->v()V

    :cond_e
    invoke-interface {v1}, Lj7/o0;->l1()V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    return-void

    :catch_12
    sget-object v0, Lj7/c;->m:Lo7/b;

    const-class v1, Lj7/o0;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "onConnected"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "Unable to call %s on %s."

    invoke-virtual {v0, v1, v2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final b(I)V
    .registers 6

    iget-object v0, p0, Lj7/f0;->a:Lj7/c;

    iget-object v0, v0, Lj7/c;->e:Lj7/o0;

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v1, p1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-interface {v0, v1}, Lj7/o0;->Q0(Lcom/google/android/gms/common/ConnectionResult;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_f} :catch_10

    return-void

    :catch_10
    sget-object p1, Lj7/c;->m:Lo7/b;

    const-class v0, Lj7/o0;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onConnectionFailed"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Unable to call %s on %s."

    invoke-virtual {p1, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final c(I)V
    .registers 6

    iget-object v0, p0, Lj7/f0;->a:Lj7/c;

    iget-object v0, v0, Lj7/c;->e:Lj7/o0;

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    invoke-interface {v0, p1}, Lj7/o0;->l(I)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_a} :catch_b

    return-void

    :catch_b
    sget-object p1, Lj7/c;->m:Lo7/b;

    const-class v0, Lj7/o0;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onConnectionSuspended"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Unable to call %s on %s."

    invoke-virtual {p1, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final d(I)V
    .registers 6

    iget-object v0, p0, Lj7/f0;->a:Lj7/c;

    iget-object v0, v0, Lj7/c;->e:Lj7/o0;

    if-nez v0, :cond_7

    return-void

    :cond_7
    :try_start_7
    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v1, p1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-interface {v0, v1}, Lj7/o0;->Q0(Lcom/google/android/gms/common/ConnectionResult;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_f} :catch_10

    return-void

    :catch_10
    sget-object p1, Lj7/c;->m:Lo7/b;

    const-class v0, Lj7/o0;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onDisconnected"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Unable to call %s on %s."

    invoke-virtual {p1, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

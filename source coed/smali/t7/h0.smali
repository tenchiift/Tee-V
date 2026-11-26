###### Class t7.h0 (t7.h0)
.class public final Lt7/h0;
.super Lt7/y;


# instance fields
.field public final g:Landroid/os/IBinder;

.field public final synthetic h:Lt7/a;


# direct methods
.method public constructor <init>(Lt7/a;ILandroid/os/IBinder;Landroid/os/Bundle;)V
    .registers 5

    iput-object p1, p0, Lt7/h0;->h:Lt7/a;

    invoke-direct {p0, p1, p2, p4}, Lt7/y;-><init>(Lt7/a;ILandroid/os/Bundle;)V

    iput-object p3, p0, Lt7/h0;->g:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final d(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 4

    iget-object v0, p0, Lt7/h0;->h:Lt7/a;

    iget-object v1, v0, Lt7/a;->p:Lt7/a$b;

    if-eqz v1, :cond_d

    check-cast v1, Lt7/q;

    iget-object v1, v1, Lt7/q;->a:Lcom/google/android/gms/common/api/internal/i;

    invoke-interface {v1, p1}, Lcom/google/android/gms/common/api/internal/i;->e1(Lcom/google/android/gms/common/ConnectionResult;)V

    :cond_d
    invoke-virtual {v0, p1}, Lt7/a;->z(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void
.end method

.method public final e()Z
    .registers 8

    const-string v0, "GmsClient"

    iget-object v1, p0, Lt7/h0;->g:Landroid/os/IBinder;

    const/4 v2, 0x0

    :try_start_5
    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-interface {v1}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v3
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_c} :catch_65

    iget-object v4, p0, Lt7/h0;->h:Lt7/a;

    invoke-virtual {v4}, Lt7/a;->w()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3c

    invoke-virtual {v4}, Lt7/a;->w()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x22

    add-int/2addr v4, v5

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v4, "service descriptor mismatch: "

    const-string v5, " vs. "

    invoke-static {v6, v4, v1, v5, v3}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_3c
    invoke-virtual {v4, v1}, Lt7/a;->q(Landroid/os/IBinder;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_64

    const/4 v1, 0x2

    const/4 v3, 0x4

    invoke-static {v4, v1, v3, v0}, Lt7/a;->D(Lt7/a;IILandroid/os/IInterface;)Z

    move-result v1

    if-nez v1, :cond_51

    const/4 v1, 0x3

    invoke-static {v4, v1, v3, v0}, Lt7/a;->D(Lt7/a;IILandroid/os/IInterface;)Z

    move-result v0

    if-eqz v0, :cond_64

    :cond_51
    const/4 v0, 0x0

    iput-object v0, v4, Lt7/a;->t:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v4}, Lt7/a;->t()Landroid/os/Bundle;

    iget-object v0, v4, Lt7/a;->o:Lt7/a$a;

    if-eqz v0, :cond_62

    check-cast v0, Lt7/p;

    iget-object v0, v0, Lt7/p;->a:Lcom/google/android/gms/common/api/internal/d;

    invoke-interface {v0}, Lcom/google/android/gms/common/api/internal/d;->onConnected()V

    :cond_62
    const/4 v0, 0x1

    return v0

    :cond_64
    return v2

    :catch_65
    const-string v1, "service probably died"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

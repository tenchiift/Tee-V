###### Class com.google.android.gms.internal.cast.f0 (com.google.android.gms.internal.cast.f0)
.class public final Lcom/google/android/gms/internal/cast/f0;
.super Lt7/c;

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final A:Lo7/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "CastRemoteDisplayClientImpl"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/f0;->A:Lo7/b;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 1

    return-void
.end method

.method public final l()V
    .registers 4

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sget-object v1, Lcom/google/android/gms/internal/cast/f0;->A:Lo7/b;

    const-string v2, "disconnect"

    invoke-virtual {v1, v2, v0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_a
    invoke-virtual {p0}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/g0;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_18} :catch_21
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_18} :catch_21
    .catchall {:try_start_a .. :try_end_18} :catchall_1c

    invoke-super {p0}, Lt7/a;->l()V

    return-void

    :catchall_1c
    move-exception v0

    invoke-super {p0}, Lt7/a;->l()V

    throw v0

    :catch_21
    invoke-super {p0}, Lt7/a;->l()V

    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0xbdfcb8

    return v0
.end method

.method public final synthetic q(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "com.google.android.gms.cast.remote_display.ICastRemoteDisplayService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    instance-of v1, v0, Lcom/google/android/gms/internal/cast/g0;

    if-eqz v1, :cond_11

    check-cast v0, Lcom/google/android/gms/internal/cast/g0;

    return-object v0

    :cond_11
    new-instance v0, Lcom/google/android/gms/internal/cast/g0;

    invoke-direct {v0, p1}, Lcom/google/android/gms/internal/cast/g0;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public final w()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.cast.remote_display.ICastRemoteDisplayService"

    return-object v0
.end method

.method public final x()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.cast.remote_display.service.START"

    return-object v0
.end method

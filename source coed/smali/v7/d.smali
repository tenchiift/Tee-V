###### Class v7.d (v7.d)
.class public final Lv7/d;
.super Lt7/c;


# instance fields
.field public final A:Lt7/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Lt7/i;Lcom/google/android/gms/common/api/internal/a0;Lcom/google/android/gms/common/api/internal/a0;)V
    .registers 14

    const/16 v3, 0x10e

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lt7/c;-><init>(Landroid/content/Context;Landroid/os/Looper;ILt7/b;Lcom/google/android/gms/common/api/internal/d;Lcom/google/android/gms/common/api/internal/i;)V

    iput-object p4, v0, Lv7/d;->A:Lt7/i;

    return-void
.end method


# virtual methods
.method public final n()I
    .registers 2

    const v0, 0xc1fa340

    return v0
.end method

.method public final q(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "com.google.android.gms.common.internal.service.IClientTelemetryService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lv7/a;

    if-eqz v2, :cond_11

    check-cast v1, Lv7/a;

    return-object v1

    :cond_11
    new-instance v1, Lv7/a;

    invoke-direct {v1, p1, v0}, Lf8/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-object v1
.end method

.method public final s()[Lcom/google/android/gms/common/Feature;
    .registers 2

    sget-object v0, Lf8/d;->b:[Lcom/google/android/gms/common/Feature;

    return-object v0
.end method

.method public final u()Landroid/os/Bundle;
    .registers 2

    iget-object v0, p0, Lv7/d;->A:Lt7/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    return-object v0
.end method

.method public final w()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.common.internal.service.IClientTelemetryService"

    return-object v0
.end method

.method public final x()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.common.telemetry.service.START"

    return-object v0
.end method

.method public final y()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

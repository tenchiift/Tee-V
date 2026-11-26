###### Class t7.y (t7.y)
.class public abstract Lt7/y;
.super Lt7/e0;


# instance fields
.field public final d:I

.field public final e:Landroid/os/Bundle;

.field public final synthetic f:Lt7/a;


# direct methods
.method public constructor <init>(Lt7/a;ILandroid/os/Bundle;)V
    .registers 4

    iput-object p1, p0, Lt7/y;->f:Lt7/a;

    invoke-direct {p0, p1}, Lt7/e0;-><init>(Lt7/a;)V

    iput p2, p0, Lt7/y;->d:I

    iput-object p3, p0, Lt7/y;->e:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final bridge synthetic a()V
    .registers 5

    const/4 v0, 0x1

    iget-object v1, p0, Lt7/y;->f:Lt7/a;

    const/4 v2, 0x0

    iget v3, p0, Lt7/y;->d:I

    if-nez v3, :cond_1c

    invoke-virtual {p0}, Lt7/y;->e()Z

    move-result v3

    if-nez v3, :cond_1b

    invoke-virtual {v1, v0, v2}, Lt7/a;->E(ILandroid/os/IInterface;)V

    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    const/16 v1, 0x8

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {p0, v0}, Lt7/y;->d(Lcom/google/android/gms/common/ConnectionResult;)V

    :cond_1b
    return-void

    :cond_1c
    invoke-virtual {v1, v0, v2}, Lt7/a;->E(ILandroid/os/IInterface;)V

    iget-object v0, p0, Lt7/y;->e:Landroid/os/Bundle;

    if-eqz v0, :cond_2c

    const-string v1, "pendingIntent"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/app/PendingIntent;

    :cond_2c
    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v0, v3, v2}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {p0, v0}, Lt7/y;->d(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void
.end method

.method public abstract d(Lcom/google/android/gms/common/ConnectionResult;)V
.end method

.method public abstract e()Z
.end method

###### Class j7.g0 (j7.g0)
.class public final Lj7/g0;
.super Lcom/google/android/gms/internal/cast/o;


# instance fields
.field public final a:Lc5/o;


# direct methods
.method public constructor <init>(Lc5/o;)V
    .registers 3

    const-string v0, "com.google.android.gms.cast.framework.ICastStateListener"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cast/o;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lj7/g0;->a:Lc5/o;

    return-void
.end method


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lj7/g0;->a:Lc5/o;

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2e

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq p1, v2, :cond_17

    const/4 p2, 0x3

    if-eq p1, p2, :cond_d

    return v3

    :cond_d
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const p1, 0xbdfcb8

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v1

    :cond_17
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iget-object p2, v0, Lc5/o;->a:Ljava/lang/Object;

    check-cast p2, Lstudio/scillarium/ottnavigator/ui/CastProxy;

    if-ne p1, v1, :cond_27

    const/16 p1, 0x8

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2a

    :cond_27
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_2a
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :cond_2e
    new-instance p1, Lz7/b;

    invoke-direct {p1, v0}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p1}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    return v1
.end method

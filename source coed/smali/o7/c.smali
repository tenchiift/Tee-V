###### Class o7.c (o7.c)
.class public abstract Lo7/c;
.super Lcom/google/android/gms/internal/cast/o;

# interfaces
.implements Lo7/d;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "com.google.android.gms.cast.internal.IBundleCallback"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cast/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 p3, 0x1

    if-ne p1, p3, :cond_f

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    invoke-interface {p0, p1}, Lo7/d;->W0(Landroid/os/Bundle;)V

    return p3

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

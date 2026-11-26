###### Class j7.a0 (j7.a0)
.class public final Lj7/a0;
.super Lcom/google/android/gms/internal/cast/o;


# instance fields
.field public final synthetic a:Lj7/i;


# direct methods
.method public constructor <init>(Lj7/i;)V
    .registers 2

    iput-object p1, p0, Lj7/a0;->a:Lj7/i;

    const-string p1, "com.google.android.gms.cast.framework.ISessionProvider"

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/cast/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    iget-object v2, p0, Lj7/a0;->a:Lj7/i;

    const/4 v3, 0x1

    if-eq p1, v3, :cond_30

    if-eq p1, v1, :cond_23

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1a

    const/4 p2, 0x4

    if-eq p1, p2, :cond_10

    return v0

    :cond_10
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const p1, 0xbdfcb8

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v3

    :cond_1a
    iget-object p1, v2, Lj7/i;->b:Ljava/lang/String;

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v3

    :cond_23
    invoke-virtual {v2}, Lj7/i;->b()Z

    move-result p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    sget p2, Lcom/google/android/gms/internal/cast/c0;->a:I

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v3

    :cond_30
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lj7/i;->a(Ljava/lang/String;)Lj7/c;

    move-result-object p1

    iget-object p1, p1, Lj7/f;->a:Lj7/s;

    const/4 p2, 0x0

    if-eqz p1, :cond_57

    :try_start_3d
    invoke-interface {p1}, Lj7/s;->g()Lz7/a;

    move-result-object p2
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_41} :catch_42

    goto :goto_57

    :catch_42
    sget-object p1, Lj7/f;->b:Lo7/b;

    const-class v2, Lj7/s;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v4, "getWrappedObject"

    aput-object v4, v1, v0

    aput-object v2, v1, v3

    const-string v0, "Unable to call %s on %s."

    invoke-virtual {p1, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_57
    :goto_57
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p2}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    return v3
.end method

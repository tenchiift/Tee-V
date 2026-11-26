###### Class l7.c (l7.c)
.class public final Ll7/c;
.super Lcom/google/android/gms/internal/cast/o;


# instance fields
.field public final synthetic a:Ll7/d;


# direct methods
.method public constructor <init>(Ll7/d;)V
    .registers 2

    iput-object p1, p0, Ll7/c;->a:Ll7/d;

    const-string p1, "com.google.android.gms.cast.framework.media.internal.IFetchBitmapTaskProgressPublisher"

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

    const/4 v2, 0x1

    if-eq p1, v2, :cond_12

    if-eq p1, v1, :cond_8

    return v0

    :cond_8
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const p1, 0xbdfcb8

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_12
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Long;

    aput-object v3, p2, v0

    aput-object p1, p2, v2

    iget-object p1, p0, Ll7/c;->a:Ll7/d;

    invoke-static {p1, p2}, Ll7/d;->a(Ll7/d;[Ljava/lang/Object;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v2
.end method

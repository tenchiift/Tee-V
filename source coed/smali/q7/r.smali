###### Class q7.r (q7.r)
.class public abstract Lq7/r;
.super Lg8/b;

# interfaces
.implements Lt7/t0;


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>([B)V
    .registers 4

    const-string v0, "com.google.android.gms.common.internal.ICertData"

    invoke-direct {p0, v0}, Lg8/b;-><init>(Ljava/lang/String;)V

    array-length v0, p1

    const/16 v1, 0x19

    if-ne v0, v1, :cond_11

    invoke-static {p1}, Ljava/util/Arrays;->hashCode([B)I

    move-result p1

    iput p1, p0, Lq7/r;->a:I

    return-void

    :cond_11
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static e1(Ljava/lang/String;)[B
    .registers 2

    :try_start_0
    const-string v0, "ISO-8859-1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_6
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 p2, 0x1

    if-eq p1, p2, :cond_11

    const/4 v0, 0x2

    if-eq p1, v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    iget p1, p0, Lq7/r;->a:I

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return p2

    :cond_11
    invoke-virtual {p0}, Lq7/r;->p()Lz7/b;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p1}, Lg8/c;->b(Landroid/os/Parcel;Landroid/os/IInterface;)V

    return p2
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_2e

    instance-of v1, p1, Lt7/t0;

    if-nez v1, :cond_8

    goto :goto_2e

    :cond_8
    :try_start_8
    check-cast p1, Lt7/t0;

    invoke-interface {p1}, Lt7/t0;->zzc()I

    move-result v1

    iget v2, p0, Lq7/r;->a:I

    if-eq v1, v2, :cond_13

    goto :goto_2e

    :cond_13
    invoke-interface {p1}, Lt7/t0;->p()Lz7/b;

    move-result-object p1

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-virtual {p0}, Lq7/r;->t1()[B

    move-result-object v1

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_25} :catch_26

    return p1

    :catch_26
    move-exception p1

    const-string v1, "GoogleCertificates"

    const-string v2, "Failed to get Google certificates from remote"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2e
    :goto_2e
    return v0
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lq7/r;->a:I

    return v0
.end method

.method public final p()Lz7/b;
    .registers 3

    invoke-virtual {p0}, Lq7/r;->t1()[B

    move-result-object v0

    new-instance v1, Lz7/b;

    invoke-direct {v1, v0}, Lz7/b;-><init>(Ljava/lang/Object;)V

    return-object v1
.end method

.method public abstract t1()[B
.end method

.method public final zzc()I
    .registers 2

    iget v0, p0, Lq7/r;->a:I

    return v0
.end method

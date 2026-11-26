###### Class com.google.android.gms.cast.CastDevice (com.google.android.gms.cast.CastDevice)
.class public Lcom/google/android/gms/cast/CastDevice;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;

# interfaces
.implements Lcom/google/android/gms/common/internal/ReflectedParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/CastDevice;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/net/InetAddress;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:I

.field public final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/common/images/WebImage;",
            ">;"
        }
    .end annotation
.end field

.field public final i:I

.field public final j:I

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;

.field public final m:I

.field public final n:Ljava/lang/String;

.field public final o:[B

.field public final p:Ljava/lang/String;

.field public final q:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Li7/y0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/CastDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/util/ArrayList;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;[BLjava/lang/String;Z)V
    .registers 22

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    const-string v1, ""

    if-nez p1, :cond_8

    move-object p1, v1

    :cond_8
    iput-object p1, p0, Lcom/google/android/gms/cast/CastDevice;->a:Ljava/lang/String;

    if-nez p2, :cond_d

    move-object p2, v1

    :cond_d
    iput-object p2, p0, Lcom/google/android/gms/cast/CastDevice;->b:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_49

    :try_start_15
    invoke-static {p2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/cast/CastDevice;->c:Ljava/net/InetAddress;
    :try_end_1b
    .catch Ljava/net/UnknownHostException; {:try_start_15 .. :try_end_1b} :catch_1c

    goto :goto_49

    :catch_1c
    move-exception v0

    move-object p1, v0

    iget-object p2, p0, Lcom/google/android/gms/cast/CastDevice;->b:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x30

    add-int/2addr v0, v2

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "CastDevice"

    const-string v2, "Unable to convert host address ("

    const-string v4, ") to ipaddress: "

    invoke-static {v3, v2, p2, v4, p1}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_49
    :goto_49
    if-nez p3, :cond_4c

    move-object p3, v1

    :cond_4c
    iput-object p3, p0, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    if-nez p4, :cond_51

    move-object p4, v1

    :cond_51
    iput-object p4, p0, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    if-nez p5, :cond_56

    move-object p5, v1

    :cond_56
    iput-object p5, p0, Lcom/google/android/gms/cast/CastDevice;->f:Ljava/lang/String;

    iput p6, p0, Lcom/google/android/gms/cast/CastDevice;->g:I

    if-eqz p7, :cond_5d

    goto :goto_62

    :cond_5d
    new-instance p7, Ljava/util/ArrayList;

    invoke-direct {p7}, Ljava/util/ArrayList;-><init>()V

    :goto_62
    iput-object p7, p0, Lcom/google/android/gms/cast/CastDevice;->h:Ljava/util/List;

    iput p8, p0, Lcom/google/android/gms/cast/CastDevice;->i:I

    iput p9, p0, Lcom/google/android/gms/cast/CastDevice;->j:I

    if-nez p10, :cond_6b

    goto :goto_6c

    :cond_6b
    move-object v1, p10

    :goto_6c
    iput-object v1, p0, Lcom/google/android/gms/cast/CastDevice;->k:Ljava/lang/String;

    move-object/from16 p1, p11

    iput-object p1, p0, Lcom/google/android/gms/cast/CastDevice;->l:Ljava/lang/String;

    move/from16 p1, p12

    iput p1, p0, Lcom/google/android/gms/cast/CastDevice;->m:I

    move-object/from16 p1, p13

    iput-object p1, p0, Lcom/google/android/gms/cast/CastDevice;->n:Ljava/lang/String;

    move-object/from16 p1, p14

    iput-object p1, p0, Lcom/google/android/gms/cast/CastDevice;->o:[B

    move-object/from16 p1, p15

    iput-object p1, p0, Lcom/google/android/gms/cast/CastDevice;->p:Ljava/lang/String;

    move/from16 p1, p16

    iput-boolean p1, p0, Lcom/google/android/gms/cast/CastDevice;->q:Z

    return-void
.end method

.method public static f(Landroid/os/Bundle;)Lcom/google/android/gms/cast/CastDevice;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const-class v1, Lcom/google/android/gms/cast/CastDevice;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    if-nez v1, :cond_d

    return-object v0

    :cond_d
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v0, "com.google.android.gms.cast.EXTRA_CAST_DEVICE"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/cast/CastDevice;

    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 11

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/google/android/gms/cast/CastDevice;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/google/android/gms/cast/CastDevice;

    iget-object v1, p1, Lcom/google/android/gms/cast/CastDevice;->o:[B

    iget v3, p1, Lcom/google/android/gms/cast/CastDevice;->g:I

    iget-object v4, p1, Lcom/google/android/gms/cast/CastDevice;->f:Ljava/lang/String;

    iget-object v5, p1, Lcom/google/android/gms/cast/CastDevice;->a:Ljava/lang/String;

    iget-object v6, p0, Lcom/google/android/gms/cast/CastDevice;->a:Ljava/lang/String;

    if-nez v6, :cond_1c

    if-nez v5, :cond_1b

    return v0

    :cond_1b
    return v2

    :cond_1c
    invoke-static {v6, v5}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b7

    iget-object v5, p0, Lcom/google/android/gms/cast/CastDevice;->c:Ljava/net/InetAddress;

    iget-object v6, p1, Lcom/google/android/gms/cast/CastDevice;->c:Ljava/net/InetAddress;

    invoke-static {v5, v6}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b7

    iget-object v5, p0, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    iget-object v6, p1, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    invoke-static {v5, v6}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b7

    iget-object v5, p0, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    iget-object v6, p1, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    invoke-static {v5, v6}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b7

    iget-object v5, p0, Lcom/google/android/gms/cast/CastDevice;->f:Ljava/lang/String;

    invoke-static {v5, v4}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b7

    iget v6, p0, Lcom/google/android/gms/cast/CastDevice;->g:I

    if-ne v6, v3, :cond_b7

    iget-object v7, p0, Lcom/google/android/gms/cast/CastDevice;->h:Ljava/util/List;

    iget-object v8, p1, Lcom/google/android/gms/cast/CastDevice;->h:Ljava/util/List;

    invoke-static {v7, v8}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b7

    iget v7, p0, Lcom/google/android/gms/cast/CastDevice;->i:I

    iget v8, p1, Lcom/google/android/gms/cast/CastDevice;->i:I

    if-ne v7, v8, :cond_b7

    iget v7, p0, Lcom/google/android/gms/cast/CastDevice;->j:I

    iget v8, p1, Lcom/google/android/gms/cast/CastDevice;->j:I

    if-ne v7, v8, :cond_b7

    iget-object v7, p0, Lcom/google/android/gms/cast/CastDevice;->k:Ljava/lang/String;

    iget-object v8, p1, Lcom/google/android/gms/cast/CastDevice;->k:Ljava/lang/String;

    invoke-static {v7, v8}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b7

    iget v7, p0, Lcom/google/android/gms/cast/CastDevice;->m:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, p1, Lcom/google/android/gms/cast/CastDevice;->m:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b7

    iget-object v7, p0, Lcom/google/android/gms/cast/CastDevice;->n:Ljava/lang/String;

    iget-object v8, p1, Lcom/google/android/gms/cast/CastDevice;->n:Ljava/lang/String;

    invoke-static {v7, v8}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b7

    iget-object v7, p0, Lcom/google/android/gms/cast/CastDevice;->l:Ljava/lang/String;

    iget-object v8, p1, Lcom/google/android/gms/cast/CastDevice;->l:Ljava/lang/String;

    invoke-static {v7, v8}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b7

    invoke-static {v5, v4}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b7

    if-ne v6, v3, :cond_b7

    iget-object v3, p0, Lcom/google/android/gms/cast/CastDevice;->o:[B

    if-nez v3, :cond_a0

    if-eqz v1, :cond_a6

    :cond_a0
    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_b7

    :cond_a6
    iget-object v1, p0, Lcom/google/android/gms/cast/CastDevice;->p:Ljava/lang/String;

    iget-object v3, p1, Lcom/google/android/gms/cast/CastDevice;->p:Ljava/lang/String;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b7

    iget-boolean v1, p0, Lcom/google/android/gms/cast/CastDevice;->q:Z

    iget-boolean p1, p1, Lcom/google/android/gms/cast/CastDevice;->q:Z

    if-ne v1, p1, :cond_b7

    return v0

    :cond_b7
    return v2
.end method

.method public final g(I)Z
    .registers 3

    iget v0, p0, Lcom/google/android/gms/cast/CastDevice;->i:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/cast/CastDevice;->a:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    const-string v0, "\" ("

    const-string v1, ")"

    const-string v2, "\""

    iget-object v3, p0, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    iget-object v4, p0, Lcom/google/android/gms/cast/CastDevice;->a:Ljava/lang/String;

    invoke-static {v2, v3, v0, v4, v1}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1    # Landroid/os/Parcel;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/google/android/gms/cast/CastDevice;->a:Ljava/lang/String;

    invoke-static {p1, v0, v1}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/google/android/gms/cast/CastDevice;->b:Ljava/lang/String;

    invoke-static {p1, v0, v1}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-static {p1, v1, v0}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v0, 0x5

    iget-object v2, p0, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    invoke-static {p1, v0, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v0, 0x6

    iget-object v2, p0, Lcom/google/android/gms/cast/CastDevice;->f:Ljava/lang/String;

    invoke-static {p1, v0, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v0, 0x7

    invoke-static {p1, v0, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v0, p0, Lcom/google/android/gms/cast/CastDevice;->g:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lcom/google/android/gms/cast/CastDevice;->h:Ljava/util/List;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    const/16 v2, 0x8

    invoke-static {p1, v2, v0}, La1/h;->z(Landroid/os/Parcel;ILjava/util/List;)V

    const/16 v0, 0x9

    invoke-static {p1, v0, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v0, p0, Lcom/google/android/gms/cast/CastDevice;->i:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0xa

    invoke-static {p1, v0, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v0, p0, Lcom/google/android/gms/cast/CastDevice;->j:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0xb

    iget-object v2, p0, Lcom/google/android/gms/cast/CastDevice;->k:Ljava/lang/String;

    invoke-static {p1, v0, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/16 v0, 0xc

    iget-object v2, p0, Lcom/google/android/gms/cast/CastDevice;->l:Ljava/lang/String;

    invoke-static {p1, v0, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/16 v0, 0xd

    invoke-static {p1, v0, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v0, p0, Lcom/google/android/gms/cast/CastDevice;->m:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0xe

    iget-object v2, p0, Lcom/google/android/gms/cast/CastDevice;->n:Ljava/lang/String;

    invoke-static {p1, v0, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/CastDevice;->o:[B

    if-nez v0, :cond_70

    goto :goto_7c

    :cond_70
    const/16 v2, 0xf

    invoke-static {p1, v2}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result v2

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    invoke-static {p1, v2}, La1/h;->B(Landroid/os/Parcel;I)V

    :goto_7c
    const/16 v0, 0x10

    iget-object v2, p0, Lcom/google/android/gms/cast/CastDevice;->p:Ljava/lang/String;

    invoke-static {p1, v0, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/16 v0, 0x11

    invoke-static {p1, v0, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean v0, p0, Lcom/google/android/gms/cast/CastDevice;->q:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, p2}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method

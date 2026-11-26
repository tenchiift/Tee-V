###### Class com.huawei.hms.ads.uiengine.a (com.huawei.hms.ads.uiengine.a)
.class public interface abstract Lcom/huawei/hms/ads/uiengine/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract Code()J
.end method

.method public abstract Code(Landroid/os/Bundle;)V
.end method

.method public abstract Code(Ljava/lang/String;)V
.end method

.method public abstract I(Landroid/os/Bundle;)V
.end method

.method public abstract I(Ljava/lang/String;)V
.end method

.method public abstract V()V
.end method

.method public abstract V(Landroid/os/Bundle;)V
.end method

.method public abstract V(Ljava/lang/String;)V
.end method

.method public abstract Z(Landroid/os/Bundle;)V
.end method

###### Class com.huawei.hms.ads.uiengine.a.C0133a (com.huawei.hms.ads.uiengine.a$a)
.class public Lcom/huawei/hms/ads/uiengine/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public Code(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public I(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public V()V
    .registers 1

    return-void
.end method

.method public V(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public Z(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

###### Class com.huawei.hms.ads.uiengine.a.b (com.huawei.hms.ads.uiengine.a$b)
.class public abstract Lcom/huawei/hms/ads/uiengine/a$b;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/uiengine/a$b$a;
    }
.end annotation


# static fields
.field static final B:I = 0x5

.field static final C:I = 0x6

.field static final Code:I = 0x1

.field static final D:I = 0x9

.field static final F:I = 0x8

.field static final I:I = 0x3

.field private static final L:Ljava/lang/String; = "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

.field static final S:I = 0x7

.field static final V:I = 0x2

.field static final Z:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/a;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/huawei/hms/ads/uiengine/a;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/hms/ads/uiengine/a;

    return-object v0

    :cond_13
    new-instance v0, Lcom/huawei/hms/ads/uiengine/a$b$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/uiengine/a$b$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static Code(Lcom/huawei/hms/ads/uiengine/a;)Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/uiengine/a$b$a;->Code:Lcom/huawei/hms/ads/uiengine/a;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->Code:Lcom/huawei/hms/ads/uiengine/a;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "setDefaultImpl() called twice"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static I()Lcom/huawei/hms/ads/uiengine/a;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/uiengine/a$b$a;->Code:Lcom/huawei/hms/ads/uiengine/a;

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    if-eq p1, v0, :cond_b7

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_bc

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/a;->I(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_1f
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/a;->V(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_2d
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/a;->V()V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_37
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/a;->Code(Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_45
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_57

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/os/Bundle;

    :cond_57
    invoke-interface {p0, v0}, Lcom/huawei/hms/ads/uiengine/a;->Z(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_5e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_70

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/os/Bundle;

    :cond_70
    invoke-interface {p0, v0}, Lcom/huawei/hms/ads/uiengine/a;->I(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_77
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_89

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/os/Bundle;

    :cond_89
    invoke-interface {p0, v0}, Lcom/huawei/hms/ads/uiengine/a;->V(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_90
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_a2

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/os/Bundle;

    :cond_a2
    invoke-interface {p0, v0}, Lcom/huawei/hms/ads/uiengine/a;->Code(Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_a9
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/a;->Code()J

    move-result-wide p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1, p2}, Landroid/os/Parcel;->writeLong(J)V

    return v1

    :cond_b7
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_bc
    .packed-switch 0x1
        :pswitch_a9
        :pswitch_90
        :pswitch_77
        :pswitch_5e
        :pswitch_45
        :pswitch_37
        :pswitch_2d
        :pswitch_1f
        :pswitch_11
    .end packed-switch
.end method

###### Class com.huawei.hms.ads.uiengine.a.b.C0134a (com.huawei.hms.ads.uiengine.a$b$a)
.class Lcom/huawei/hms/ads/uiengine/a$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static Code:Lcom/huawei/hms/ads/uiengine/a;


# instance fields
.field private V:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()J
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/a;->Code()J

    move-result-wide v2
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_2c

    :goto_25
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-wide v2

    :catchall_2c
    move-exception v2

    goto :goto_36

    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_2c

    goto :goto_25

    :goto_36
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public Code(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1a

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :catchall_18
    move-exception p1

    goto :goto_3e

    :cond_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x2

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/a;->Code(Landroid/os/Bundle;)V
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_18

    :goto_33
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3a
    :try_start_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_18

    goto :goto_33

    :goto_3e
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public Code(Ljava/lang/String;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_30

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_30

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/a;->Code(Ljava/lang/String;)V
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_2e

    :goto_27
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2e
    move-exception p1

    goto :goto_34

    :cond_30
    :try_start_30
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_2e

    goto :goto_27

    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public I()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    return-object v0
.end method

.method public I(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1a

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :catchall_18
    move-exception p1

    goto :goto_3e

    :cond_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x4

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/a;->I(Landroid/os/Bundle;)V
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_18

    :goto_33
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3a
    :try_start_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_18

    goto :goto_33

    :goto_3e
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public I(Ljava/lang/String;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/a;->I(Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_2f

    :goto_28
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2f
    move-exception p1

    goto :goto_35

    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_2f

    goto :goto_28

    :goto_35
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public V()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/a;->V()V
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_2b

    :goto_24
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2b
    move-exception v2

    goto :goto_31

    :cond_2d
    :try_start_2d
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_2b

    goto :goto_24

    :goto_31
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public V(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1a

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :catchall_18
    move-exception p1

    goto :goto_3e

    :cond_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x3

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/a;->V(Landroid/os/Bundle;)V
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_18

    :goto_33
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3a
    :try_start_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_18

    goto :goto_33

    :goto_3e
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public V(Ljava/lang/String;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/a;->V(Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_2f

    :goto_28
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2f
    move-exception p1

    goto :goto_35

    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_2f

    goto :goto_28

    :goto_35
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public Z(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMediaplayerAgent"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1a

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :catchall_18
    move-exception p1

    goto :goto_3e

    :cond_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x5

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/a$b;->I()Lcom/huawei/hms/ads/uiengine/a;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/a;->Z(Landroid/os/Bundle;)V
    :try_end_33
    .catchall {:try_start_8 .. :try_end_33} :catchall_18

    :goto_33
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3a
    :try_start_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_18

    goto :goto_33

    :goto_3e
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/uiengine/a$b$a;->V:Landroid/os/IBinder;

    return-object v0
.end method

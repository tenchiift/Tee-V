###### Class com.huawei.hms.ads.uiengine.b (com.huawei.hms.ads.uiengine.b)
.class public interface abstract Lcom/huawei/hms/ads/uiengine/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract Code(Lcom/huawei/hms/ads/uiengine/a;)V
.end method

.method public abstract Code(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
.end method

.method public abstract I(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
.end method

.method public abstract V(Lcom/huawei/hms/ads/uiengine/a;)V
.end method

.method public abstract V(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
.end method

.method public abstract Z(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
.end method

###### Class com.huawei.hms.ads.uiengine.b.a (com.huawei.hms.ads.uiengine.b$a)
.class public Lcom/huawei/hms/ads/uiengine/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/b;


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
.method public Code(Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 2

    return-void
.end method

.method public Code(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 3

    return-void
.end method

.method public I(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 3

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 2

    return-void
.end method

.method public V(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 3

    return-void
.end method

.method public Z(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 3

    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

###### Class com.huawei.hms.ads.uiengine.b.AbstractBinderC0135b (com.huawei.hms.ads.uiengine.b$b)
.class public abstract Lcom/huawei/hms/ads/uiengine/b$b;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/uiengine/b$b$a;
    }
.end annotation


# static fields
.field static final B:I = 0x5

.field static final C:I = 0x6

.field static final Code:I = 0x1

.field static final I:I = 0x3

.field private static final S:Ljava/lang/String; = "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

.field static final V:I = 0x2

.field static final Z:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/uiengine/b;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/uiengine/b$b$a;->Code:Lcom/huawei/hms/ads/uiengine/b;

    return-object v0
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/b;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/huawei/hms/ads/uiengine/b;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/hms/ads/uiengine/b;

    return-object v0

    :cond_13
    new-instance v0, Lcom/huawei/hms/ads/uiengine/b$b$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/uiengine/b$b$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static Code(Lcom/huawei/hms/ads/uiengine/b;)Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/uiengine/b$b$a;->Code:Lcom/huawei/hms/ads/uiengine/b;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->Code:Lcom/huawei/hms/ads/uiengine/b;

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


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    const v0, 0x5f4e5446

    const/4 v1, 0x1

    const-string v2, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    if-eq p1, v0, :cond_7d

    packed-switch p1, :pswitch_data_82

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/uiengine/a$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/a;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/b;->V(Lcom/huawei/hms/ads/uiengine/a;)V

    :goto_1e
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_22
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/uiengine/a$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/a;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/b;->Code(Lcom/huawei/hms/ads/uiengine/a;)V

    goto :goto_1e

    :pswitch_31
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/uiengine/a$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/a;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->Z(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V

    goto :goto_1e

    :pswitch_44
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/uiengine/a$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/a;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->I(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V

    goto :goto_1e

    :pswitch_57
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/uiengine/a$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/a;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->V(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V

    goto :goto_1e

    :pswitch_6a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/uiengine/a$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/a;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->Code(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V

    goto :goto_1e

    :cond_7d
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    nop

    :pswitch_data_82
    .packed-switch 0x1
        :pswitch_6a
        :pswitch_57
        :pswitch_44
        :pswitch_31
        :pswitch_22
        :pswitch_10
    .end packed-switch
.end method

###### Class com.huawei.hms.ads.uiengine.b.AbstractBinderC0135b.a (com.huawei.hms.ads.uiengine.b$b$a)
.class Lcom/huawei/hms/ads/uiengine/b$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static Code:Lcom/huawei/hms/ads/uiengine/b;


# instance fields
.field private V:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    return-object v0
.end method

.method public Code(Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_16

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_17

    :catchall_14
    move-exception p1

    goto :goto_3c

    :cond_16
    const/4 v2, 0x0

    :goto_17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/b;->Code(Lcom/huawei/hms/ads/uiengine/a;)V
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_14

    :goto_31
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_38
    :try_start_38
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_14

    goto :goto_31

    :goto_3c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public Code(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p2, :cond_19

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_1a

    :catchall_17
    move-exception p1

    goto :goto_3f

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->Code(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_17

    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_17

    goto :goto_34

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public I(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p2, :cond_19

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_1a

    :catchall_17
    move-exception p1

    goto :goto_3f

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->I(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_17

    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_17

    goto :goto_34

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public V(Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_16

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_17

    :catchall_14
    move-exception p1

    goto :goto_3c

    :cond_16
    const/4 v2, 0x0

    :goto_17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/b;->V(Lcom/huawei/hms/ads/uiengine/a;)V
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_14

    :goto_31
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_38
    :try_start_38
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_14

    goto :goto_31

    :goto_3c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public V(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p2, :cond_19

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_1a

    :catchall_17
    move-exception p1

    goto :goto_3f

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->V(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_17

    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_17

    goto :goto_34

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public Z(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IMultiMPlayingManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p2, :cond_19

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_1a

    :catchall_17
    move-exception p1

    goto :goto_3f

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/b$b;->Code()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/b;->Z(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/a;)V
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_17

    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_17

    goto :goto_34

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/uiengine/b$b$a;->V:Landroid/os/IBinder;

    return-object v0
.end method

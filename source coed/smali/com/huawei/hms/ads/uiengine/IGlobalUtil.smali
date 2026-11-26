###### Class com.huawei.hms.ads.uiengine.IGlobalUtil (com.huawei.hms.ads.uiengine.IGlobalUtil)
.class public interface abstract Lcom/huawei/hms/ads/uiengine/IGlobalUtil;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract getFilePath(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
.end method

.method public abstract getFilePathDirect(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getFilePathDirectByCacheType(Ljava/lang/String;I)Ljava/lang/String;
.end method

.method public abstract getMultiMediaPlayingManager()Lcom/huawei/hms/ads/uiengine/b;
.end method

.method public abstract registerActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
.end method

.method public abstract unregisterActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
.end method

###### Class com.huawei.hms.ads.uiengine.IGlobalUtil.a (com.huawei.hms.ads.uiengine.IGlobalUtil$a)
.class public Lcom/huawei/hms/ads/uiengine/IGlobalUtil$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IGlobalUtil;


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
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getFilePath(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 3

    return-void
.end method

.method public getFilePathDirect(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getFilePathDirectByCacheType(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public getMultiMediaPlayingManager()Lcom/huawei/hms/ads/uiengine/b;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public registerActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 2

    return-void
.end method

.method public unregisterActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.hms.ads.uiengine.IGlobalUtil.b (com.huawei.hms.ads.uiengine.IGlobalUtil$b)
.class public abstract Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IGlobalUtil;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;
    }
.end annotation


# static fields
.field static final B:I = 0x5

.field static final C:I = 0x6

.field static final Code:I = 0x1

.field static final I:I = 0x3

.field private static final S:Ljava/lang/String; = "com.huawei.hms.ads.uiengine.IGlobalUtil"

.field static final V:I = 0x2

.field static final Z:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.hms.ads.uiengine.IGlobalUtil"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    return-object v0
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IGlobalUtil;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.huawei.hms.ads.uiengine.IGlobalUtil"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    return-object v0

    :cond_13
    new-instance v0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static Code(Lcom/huawei/hms/ads/uiengine/IGlobalUtil;)Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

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

    const-string v2, "com.huawei.hms.ads.uiengine.IGlobalUtil"

    if-eq p1, v0, :cond_88

    packed-switch p1, :pswitch_data_8c

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :pswitch_10
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getMultiMediaPlayingManager()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_21

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    goto :goto_22

    :cond_21
    const/4 p1, 0x0

    :goto_22
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :pswitch_26
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getFilePathDirectByCacheType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_3c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getFilePathDirect(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_4e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->unregisterActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_60
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->registerActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_72
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getFilePath(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :cond_88
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_8c
    .packed-switch 0x1
        :pswitch_72
        :pswitch_60
        :pswitch_4e
        :pswitch_3c
        :pswitch_26
        :pswitch_10
    .end packed-switch
.end method

###### Class com.huawei.hms.ads.uiengine.IGlobalUtil.b.a (com.huawei.hms.ads.uiengine.IGlobalUtil$b$a)
.class Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IGlobalUtil;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static Code:Lcom/huawei/hms/ads/uiengine/IGlobalUtil;


# instance fields
.field private V:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hms.ads.uiengine.IGlobalUtil"

    return-object v0
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    return-object v0
.end method

.method public getFilePath(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IGlobalUtil"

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

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getFilePath(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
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

.method public getFilePathDirect(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IGlobalUtil"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    if-eqz v2, :cond_31

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getFilePathDirect(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_2f

    :goto_28
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_2f
    move-exception p1

    goto :goto_39

    :cond_31
    :try_start_31
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_2f

    goto :goto_28

    :goto_39
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public getFilePathDirectByCacheType(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IGlobalUtil"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_34

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    if-eqz v2, :cond_34

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getFilePathDirectByCacheType(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1
    :try_end_2b
    .catchall {:try_start_8 .. :try_end_2b} :catchall_32

    :goto_2b
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_32
    move-exception p1

    goto :goto_3c

    :cond_34
    :try_start_34
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1
    :try_end_3b
    .catchall {:try_start_34 .. :try_end_3b} :catchall_32

    goto :goto_2b

    :goto_3c
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public getMultiMediaPlayingManager()Lcom/huawei/hms/ads/uiengine/b;
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IGlobalUtil"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->getMultiMediaPlayingManager()Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_2c

    :goto_25
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v2

    :catchall_2c
    move-exception v2

    goto :goto_3a

    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/uiengine/b$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/b;

    move-result-object v2
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_2c

    goto :goto_25

    :goto_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public registerActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IGlobalUtil"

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

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->registerActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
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

.method public unregisterActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IGlobalUtil"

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

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code()Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil;->unregisterActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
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

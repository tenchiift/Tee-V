###### Class com.huawei.hms.ads.uiengine.IRemoteViewDelegate (com.huawei.hms.ads.uiengine.IRemoteViewDelegate)
.class public interface abstract Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract getView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
.end method

.method public abstract onCreate(Landroid/os/Bundle;)V
.end method

.method public abstract onDestroy()V
.end method

.method public abstract onPause()V
.end method

.method public abstract onRestart()V
.end method

.method public abstract onResume()V
.end method

.method public abstract onStart()V
.end method

.method public abstract onStop()V
.end method

.method public abstract sendCommand(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
.end method

.method public abstract setCallback(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
.end method

###### Class com.huawei.hms.ads.uiengine.IRemoteViewDelegate.a (com.huawei.hms.ads.uiengine.IRemoteViewDelegate$a)
.class public Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;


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

.method public getView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public onDestroy()V
    .registers 1

    return-void
.end method

.method public onPause()V
    .registers 1

    return-void
.end method

.method public onRestart()V
    .registers 1

    return-void
.end method

.method public onResume()V
    .registers 1

    return-void
.end method

.method public onStart()V
    .registers 1

    return-void
.end method

.method public onStop()V
    .registers 1

    return-void
.end method

.method public sendCommand(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public setCallback(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.hms.ads.uiengine.IRemoteViewDelegate.b (com.huawei.hms.ads.uiengine.IRemoteViewDelegate$b)
.class public abstract Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;
    }
.end annotation


# static fields
.field static final B:I = 0x5

.field static final C:I = 0x6

.field static final Code:I = 0x1

.field static final D:I = 0x9

.field static final F:I = 0x8

.field static final I:I = 0x3

.field static final L:I = 0xa

.field static final S:I = 0x7

.field static final V:I = 0x2

.field static final Z:I = 0x4

.field private static final a:Ljava/lang/String; = "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    return-object v0
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    return-object v0

    :cond_13
    new-instance v0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static Code(Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;)Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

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

    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    if-eq p1, v0, :cond_a2

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_a6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_27

    sget-object p4, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Landroid/os/Bundle;

    :cond_27
    invoke-interface {p0, p1, v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->sendCommand(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_37

    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, p3, v1}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_3b

    :cond_37
    const/4 p1, 0x0

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    :goto_3b
    return v1

    :pswitch_3c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->setCallback(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V

    :goto_4a
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_4e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onRestart()V

    goto :goto_4a

    :pswitch_55
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onStop()V

    goto :goto_4a

    :pswitch_5c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onStart()V

    goto :goto_4a

    :pswitch_63
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onResume()V

    goto :goto_4a

    :pswitch_6a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onPause()V

    goto :goto_4a

    :pswitch_71
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onDestroy()V

    goto :goto_4a

    :pswitch_78
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_8a

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/os/Bundle;

    :cond_8a
    invoke-interface {p0, v0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onCreate(Landroid/os/Bundle;)V

    goto :goto_4a

    :pswitch_8e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->getView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_9e

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_9e
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :cond_a2
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_a6
    .packed-switch 0x1
        :pswitch_8e
        :pswitch_78
        :pswitch_71
        :pswitch_6a
        :pswitch_63
        :pswitch_5c
        :pswitch_55
        :pswitch_4e
        :pswitch_3c
        :pswitch_11
    .end packed-switch
.end method

###### Class com.huawei.hms.ads.uiengine.IRemoteViewDelegate.b.a (com.huawei.hms.ads.uiengine.IRemoteViewDelegate$b$a)
.class Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static Code:Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;


# instance fields
.field private V:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    return-object v0
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    return-object v0
.end method

.method public getView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->getView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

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

    invoke-static {v2}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v2
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_2c

    goto :goto_25

    :goto_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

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
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x2

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onCreate(Landroid/os/Bundle;)V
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

.method public onDestroy()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onDestroy()V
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

.method public onPause()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onPause()V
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

.method public onRestart()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onRestart()V
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_2c

    :goto_25
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_2c
    move-exception v2

    goto :goto_32

    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_2c

    goto :goto_25

    :goto_32
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public onResume()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onResume()V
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

.method public onStart()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onStart()V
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

.method public onStop()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->onStop()V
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

.method public sendCommand(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p2, :cond_1d

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p2, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_20

    :catchall_1b
    move-exception p1

    goto :goto_53

    :cond_1d
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_20
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/16 v4, 0xa

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3f

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_3f

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->sendCommand(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1
    :try_end_38
    .catchall {:try_start_8 .. :try_end_38} :catchall_1b

    :goto_38
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :cond_3f
    :try_start_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_51

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;
    :try_end_50
    .catchall {:try_start_3f .. :try_end_50} :catchall_1b

    goto :goto_38

    :cond_51
    const/4 p1, 0x0

    goto :goto_38

    :goto_53
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public setCallback(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteViewDelegate"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_16

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_17

    :catchall_14
    move-exception p1

    goto :goto_3d

    :cond_16
    const/4 v2, 0x0

    :goto_17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b$a;->V:Landroid/os/IBinder;

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_39

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    if-eqz v2, :cond_39

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;->setCallback(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_14

    :goto_32
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_39
    :try_start_39
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_14

    goto :goto_32

    :goto_3d
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

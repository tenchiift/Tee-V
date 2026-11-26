###### Class com.huawei.hms.ads.uiengine.IRemoteCreator (com.huawei.hms.ads.uiengine.IRemoteCreator)
.class public interface abstract Lcom/huawei/hms/ads/uiengine/IRemoteCreator;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract bindData(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V
.end method

.method public abstract destroyView(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)V
.end method

.method public abstract getUiEngineUtil()Lcom/huawei/hms/ads/uiengine/d;
.end method

.method public abstract getVersion()Ljava/lang/String;
.end method

.method public abstract newBannerTemplateView(Landroid/os/Bundle;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
.end method

.method public abstract newNativeTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/c;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
.end method

.method public abstract newRemoteViewDelegate(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;Landroid/os/Bundle;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;
.end method

.method public abstract newRewardTemplateView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
.end method

.method public abstract newSplashTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/ISplashApi;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
.end method

.method public abstract setGlobalUtil(Lcom/huawei/hms/ads/uiengine/IGlobalUtil;)V
.end method

.method public abstract setSdkInfo(IILandroid/os/Bundle;)V
.end method

###### Class com.huawei.hms.ads.uiengine.IRemoteCreator.a (com.huawei.hms.ads.uiengine.IRemoteCreator$a)
.class public Lcom/huawei/hms/ads/uiengine/IRemoteCreator$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IRemoteCreator;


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

.method public bindData(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public destroyView(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)V
    .registers 2

    return-void
.end method

.method public getUiEngineUtil()Lcom/huawei/hms/ads/uiengine/d;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public newBannerTemplateView(Landroid/os/Bundle;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public newNativeTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/c;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public newRemoteViewDelegate(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;Landroid/os/Bundle;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;
    .registers 4

    const/4 p1, 0x0

    return-object p1
.end method

.method public newRewardTemplateView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public newSplashTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/ISplashApi;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public setGlobalUtil(Lcom/huawei/hms/ads/uiengine/IGlobalUtil;)V
    .registers 2

    return-void
.end method

.method public setSdkInfo(IILandroid/os/Bundle;)V
    .registers 4

    return-void
.end method

###### Class com.huawei.hms.ads.uiengine.IRemoteCreator.b (com.huawei.hms.ads.uiengine.IRemoteCreator$b)
.class public abstract Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IRemoteCreator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;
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

.field static final a:I = 0xb

.field private static final b:Ljava/lang/String; = "com.huawei.hms.ads.uiengine.IRemoteCreator"


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    return-object v0
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IRemoteCreator;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    return-object v0

    :cond_13
    new-instance v0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static Code(Lcom/huawei/hms/ads/uiengine/IRemoteCreator;)Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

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

    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    if-eq p1, v0, :cond_14e

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_152

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :pswitch_11
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_2b

    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Landroid/os/Bundle;

    :cond_2b
    invoke-interface {p0, p1, p4, v0}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->setSdkInfo(IILandroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_32
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newRewardTemplateView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_42

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_42
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :pswitch_46
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->getUiEngineUtil()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_56

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_56
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :pswitch_5a
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->destroyView(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_6c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_8a

    sget-object v2, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Bundle;

    goto :goto_8b

    :cond_8a
    move-object p2, v0

    :goto_8b
    invoke-interface {p0, p1, p4, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newRemoteViewDelegate(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;Landroid/os/Bundle;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_98

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_98
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :pswitch_9c
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->bindData(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_b2
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_c4

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    goto :goto_c5

    :cond_c4
    move-object p1, v0

    :goto_c5
    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newBannerTemplateView(Landroid/os/Bundle;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_d2

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_d2
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :pswitch_d6
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_e8

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    goto :goto_e9

    :cond_e8
    move-object p1, v0

    :goto_e9
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/uiengine/c$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/c;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newNativeTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/c;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_fe

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_fe
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :pswitch_102
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_114

    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    goto :goto_115

    :cond_114
    move-object p1, v0

    :goto_115
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/uiengine/ISplashApi$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/ISplashApi;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newSplashTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/ISplashApi;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    if-eqz p1, :cond_12a

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :cond_12a
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    return v1

    :pswitch_12e
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IGlobalUtil;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->setGlobalUtil(Lcom/huawei/hms/ads/uiengine/IGlobalUtil;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :pswitch_140
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_14e
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :pswitch_data_152
    .packed-switch 0x1
        :pswitch_140
        :pswitch_12e
        :pswitch_102
        :pswitch_d6
        :pswitch_b2
        :pswitch_9c
        :pswitch_6c
        :pswitch_5a
        :pswitch_46
        :pswitch_32
        :pswitch_11
    .end packed-switch
.end method

###### Class com.huawei.hms.ads.uiengine.IRemoteCreator.b.a (com.huawei.hms.ads.uiengine.IRemoteCreator$b$a)
.class Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IRemoteCreator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static Code:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;


# instance fields
.field private V:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    return-object v0
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    return-object v0
.end method

.method public bindData(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_16

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_17

    :catchall_14
    move-exception p1

    goto :goto_3f

    :cond_16
    const/4 v2, 0x0

    :goto_17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->bindData(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_14

    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_14

    goto :goto_34

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public destroyView(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_16

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_17

    :catchall_14
    move-exception p1

    goto :goto_3d

    :cond_16
    const/4 v2, 0x0

    :goto_17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_39

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_39

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->destroyView(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)V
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

.method public getUiEngineUtil()Lcom/huawei/hms/ads/uiengine/d;
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/16 v3, 0x9

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_2f

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->getUiEngineUtil()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v2
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_2d

    :goto_26
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v2

    :catchall_2d
    move-exception v2

    goto :goto_3b

    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/uiengine/d$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v2
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_2d

    goto :goto_26

    :goto_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public getVersion()Ljava/lang/String;
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->getVersion()Ljava/lang/String;

    move-result-object v2
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_2c

    :goto_25
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v2

    :catchall_2c
    move-exception v2

    goto :goto_36

    :cond_2e
    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_2c

    goto :goto_25

    :goto_36
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public newBannerTemplateView(Landroid/os/Bundle;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1a

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :catchall_18
    move-exception p1

    goto :goto_47

    :cond_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x5

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_3b

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newBannerTemplateView(Landroid/os/Bundle;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_18

    :goto_34
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :cond_3b
    :try_start_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1
    :try_end_46
    .catchall {:try_start_3b .. :try_end_46} :catchall_18

    goto :goto_34

    :goto_47
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public newNativeTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/c;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1a

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :catchall_18
    move-exception p1

    goto :goto_52

    :cond_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    if-eqz p2, :cond_24

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    goto :goto_25

    :cond_24
    const/4 v3, 0x0

    :goto_25
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x4

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_46

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_46

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newNativeTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/c;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1
    :try_end_3f
    .catchall {:try_start_8 .. :try_end_3f} :catchall_18

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :cond_46
    :try_start_46
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1
    :try_end_51
    .catchall {:try_start_46 .. :try_end_51} :catchall_18

    goto :goto_3f

    :goto_52
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public newRemoteViewDelegate(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;Landroid/os/Bundle;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;
    .registers 9

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz p1, :cond_16

    invoke-interface {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_17

    :catchall_14
    move-exception p1

    goto :goto_55

    :cond_16
    const/4 v2, 0x0

    :goto_17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p3, :cond_28

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p3, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2b

    :cond_28
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_2b
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x7

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_49

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_49

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newRemoteViewDelegate(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;Landroid/os/Bundle;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object p1
    :try_end_42
    .catchall {:try_start_8 .. :try_end_42} :catchall_14

    :goto_42
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :cond_49
    :try_start_49
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IRemoteViewDelegate;

    move-result-object p1
    :try_end_54
    .catchall {:try_start_49 .. :try_end_54} :catchall_14

    goto :goto_42

    :goto_55
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public newRewardTemplateView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/16 v3, 0xa

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_2f

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newRewardTemplateView()Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v2
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_2d

    :goto_26
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object v2

    :catchall_2d
    move-exception v2

    goto :goto_3b

    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v2
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_2d

    goto :goto_26

    :goto_3b
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw v2
.end method

.method public newSplashTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/ISplashApi;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p1, :cond_1a

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1d

    :catchall_18
    move-exception p1

    goto :goto_52

    :cond_1a
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_1d
    if-eqz p2, :cond_24

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    goto :goto_25

    :cond_24
    const/4 v3, 0x0

    :goto_25
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/4 v4, 0x3

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_46

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_46

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newSplashTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/ISplashApi;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1
    :try_end_3f
    .catchall {:try_start_8 .. :try_end_3f} :catchall_18

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :cond_46
    :try_start_46
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/IObjectWrapper$Stub;->asInterface(Landroid/os/IBinder;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1
    :try_end_51
    .catchall {:try_start_46 .. :try_end_51} :catchall_18

    goto :goto_3f

    :goto_52
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public setGlobalUtil(Lcom/huawei/hms/ads/uiengine/IGlobalUtil;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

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

    iget-object v2, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->setGlobalUtil(Lcom/huawei/hms/ads/uiengine/IGlobalUtil;)V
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

.method public setSdkInfo(IILandroid/os/Bundle;)V
    .registers 9

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IRemoteCreator"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x0

    if-eqz p3, :cond_20

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p3, v0, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_23

    :catchall_1e
    move-exception p1

    goto :goto_45

    :cond_20
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    :goto_23
    iget-object v3, p0, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b$a;->V:Landroid/os/IBinder;

    const/16 v4, 0xb

    invoke-interface {v3, v4, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_41

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    if-eqz v2, :cond_41

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code()Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->setSdkInfo(IILandroid/os/Bundle;)V
    :try_end_3a
    .catchall {:try_start_8 .. :try_end_3a} :catchall_1e

    :goto_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_41
    :try_start_41
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_1e

    goto :goto_3a

    :goto_45
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

###### Class com.huawei.hms.ads.uiengine.IPPSUiEngineCallback (com.huawei.hms.ads.uiengine.IPPSUiEngineCallback)
.class public interface abstract Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
.end method

###### Class com.huawei.hms.ads.uiengine.IPPSUiEngineCallback.a (com.huawei.hms.ads.uiengine.IPPSUiEngineCallback$a)
.class public Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;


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

.method public onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

###### Class com.huawei.hms.ads.uiengine.IPPSUiEngineCallback.b (com.huawei.hms.ads.uiengine.IPPSUiEngineCallback$b)
.class public abstract Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;
    }
.end annotation


# static fields
.field static final Code:I = 0x1

.field private static final V:Ljava/lang/String; = "com.huawei.hms.ads.uiengine.IPPSUiEngineCallback"


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.hms.ads.uiengine.IPPSUiEngineCallback"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    return-object v0
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.huawei.hms.ads.uiengine.IPPSUiEngineCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    return-object v0

    :cond_13
    new-instance v0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method

.method public static Code(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;->Code:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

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

    const-string v0, "com.huawei.hms.ads.uiengine.IPPSUiEngineCallback"

    const/4 v1, 0x1

    if-eq p1, v1, :cond_13

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_f

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :cond_f
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_13
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    if-eqz p4, :cond_29

    sget-object p4, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {p4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Bundle;

    goto :goto_2a

    :cond_29
    const/4 p2, 0x0

    :goto_2a
    invoke-interface {p0, p1, p2}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;->onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1
.end method

###### Class com.huawei.hms.ads.uiengine.IPPSUiEngineCallback.b.a (com.huawei.hms.ads.uiengine.IPPSUiEngineCallback$b$a)
.class Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static Code:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;


# instance fields
.field private V:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;->V:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hms.ads.uiengine.IPPSUiEngineCallback"

    return-object v0
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;->V:Landroid/os/IBinder;

    return-object v0
.end method

.method public onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 8

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.hms.ads.uiengine.IPPSUiEngineCallback"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p2, :cond_1d

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {p2, v0, v3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_20

    :catchall_1b
    move-exception p1

    goto :goto_40

    :cond_1d
    invoke-virtual {v0, v3}, Landroid/os/Parcel;->writeInt(I)V

    :goto_20
    iget-object v4, p0, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b$a;->V:Landroid/os/IBinder;

    invoke-interface {v4, v2, v0, v1, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3c

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;->Code()Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    move-result-object v2

    if-eqz v2, :cond_3c

    invoke-static {}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback$b;->Code()Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;->onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_35
    .catchall {:try_start_8 .. :try_end_35} :catchall_1b

    :goto_35
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3c
    :try_start_3c
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_1b

    goto :goto_35

    :goto_40
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

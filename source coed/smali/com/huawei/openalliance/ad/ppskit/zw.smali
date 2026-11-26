###### Class com.huawei.openalliance.ad.ppskit.zw (com.huawei.openalliance.ad.ppskit.zw)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/zw;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

###### Class com.huawei.openalliance.ad.ppskit.zw.a (com.huawei.openalliance.ad.ppskit.zw$a)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/zw$a;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/zw;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/zw$a$a;
    }
.end annotation


# static fields
.field static final a:I = 0x1

.field private static final b:Ljava/lang/String; = "IOpenID"

.field private static final c:Ljava/lang/String; = "com.heytap.openid.IOpenID"


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.heytap.openid.IOpenID"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/zw;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;->a:Lcom/huawei/openalliance/ad/ppskit/zw;

    return-object v0
.end method

.method public static a(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ppskit/zw;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    const-string v1, "com.heytap.openid.IOpenID"

    invoke-interface {p0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    if-eqz v1, :cond_15

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/zw;

    if-eqz v2, :cond_15

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/zw;

    return-object v1

    :catchall_13
    move-exception p0

    goto :goto_1b

    :cond_15
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;-><init>(Landroid/os/IBinder;)V
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_13

    return-object v1

    :goto_1b
    const-string v1, "IOpenID"

    const-string v2, "IOpenID err: "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/zw;)Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;->a:Lcom/huawei/openalliance/ad/ppskit/zw;

    if-nez v0, :cond_a

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;->a:Lcom/huawei/openalliance/ad/ppskit/zw;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    const-string v0, "com.heytap.openid.IOpenID"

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

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/zw;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.zw.a.C0180a (com.huawei.openalliance.ad.ppskit.zw$a$a)
.class Lcom/huawei/openalliance/ad/ppskit/zw$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/zw;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static a:Lcom/huawei/openalliance/ad/ppskit/zw;


# instance fields
.field private b:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;->b:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "com.heytap.openid.IOpenID"

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.heytap.openid.IOpenID"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;->b:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_37

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zw$a;->a()Lcom/huawei/openalliance/ad/ppskit/zw;

    move-result-object v2

    if-eqz v2, :cond_37

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zw$a;->a()Lcom/huawei/openalliance/ad/ppskit/zw;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/zw;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_35

    :goto_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-object p1

    :catchall_35
    move-exception p1

    goto :goto_3f

    :cond_37
    :try_start_37
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_35

    goto :goto_2e

    :goto_3f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/zw$a$a;->b:Landroid/os/IBinder;

    return-object v0
.end method

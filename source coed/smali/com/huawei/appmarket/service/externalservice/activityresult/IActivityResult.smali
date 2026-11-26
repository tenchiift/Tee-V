###### Class com.huawei.appmarket.service.externalservice.activityresult.IActivityResult (com.huawei.appmarket.service.externalservice.activityresult.IActivityResult)
.class public interface abstract Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract onActivityCancel(I)V
.end method

###### Class com.huawei.appmarket.service.externalservice.activityresult.IActivityResult.a (com.huawei.appmarket.service.externalservice.activityresult.IActivityResult$a)
.class public abstract Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;
    }
.end annotation


# static fields
.field static final Code:I = 0x1

.field private static final V:Ljava/lang/String; = "com.huawei.appmarket.service.externalservice.activityresult.IActivityResult"


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.appmarket.service.externalservice.activityresult.IActivityResult"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code()Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;
    .registers 1

    sget-object v0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;->b:Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    return-object v0
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.huawei.appmarket.service.externalservice.activityresult.IActivityResult"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    return-object v0

    :cond_13
    new-instance v0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p0, v0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;->a:Landroid/os/IBinder;

    return-object v0
.end method

.method public static Code(Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;)Z
    .registers 2

    sget-object v0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;->b:Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    if-nez v0, :cond_c

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;->b:Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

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

    const-string v0, "com.huawei.appmarket.service.externalservice.activityresult.IActivityResult"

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

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-interface {p0, p1}, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;->onActivityCancel(I)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1
.end method

###### Class com.huawei.appmarket.service.externalservice.activityresult.IActivityResult.a.C0099a (com.huawei.appmarket.service.externalservice.activityresult.IActivityResult$a$a)
.class public final Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static b:Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;


# instance fields
.field public a:Landroid/os/IBinder;


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;->a:Landroid/os/IBinder;

    return-object v0
.end method

.method public final onActivityCancel(I)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.appmarket.service.externalservice.activityresult.IActivityResult"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v2, p0, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a$a;->a:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_30

    invoke-static {}, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a;->Code()Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    move-result-object v2

    if-eqz v2, :cond_30

    invoke-static {}, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a;->Code()Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;->onActivityCancel(I)V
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

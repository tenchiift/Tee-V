###### Class com.huawei.openalliance.ad.ipc.e (com.huawei.openalliance.ad.ipc.e)
.class public interface abstract Lcom/huawei/openalliance/ad/ipc/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract Code(Ljava/lang/String;ILjava/lang/String;)V
.end method

###### Class com.huawei.openalliance.ad.ipc.e.a (com.huawei.openalliance.ad.ipc.e$a)
.class public abstract Lcom/huawei/openalliance/ad/ipc/e$a;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ipc/e$a$a;
    }
.end annotation


# static fields
.field static final Code:I = 0x1

.field private static final I:Ljava/lang/String; = "com.huawei.android.hms.ppskit.IPPSResultCallback"

.field private static final V:Ljava/lang/String; = "IPPSResultCallback"


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.android.hms.ppskit.IPPSResultCallback"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ipc/e;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    const-string v1, "com.huawei.android.hms.ppskit.IPPSResultCallback"

    invoke-interface {p0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    if-eqz v1, :cond_15

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ipc/e;

    if-eqz v2, :cond_15

    check-cast v1, Lcom/huawei/openalliance/ad/ipc/e;

    return-object v1

    :catchall_13
    move-exception p0

    goto :goto_1b

    :cond_15
    new-instance v1, Lcom/huawei/openalliance/ad/ipc/e$a$a;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ipc/e$a$a;-><init>(Landroid/os/IBinder;)V
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_13

    return-object v1

    :goto_1b
    const-string v1, "IPPSResultCallback"

    const-string v2, "IPPSResultCallback err: "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    const-string v0, "com.huawei.android.hms.ppskit.IPPSResultCallback"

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

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p4, p2}, Lcom/huawei/openalliance/ad/ipc/e;->Code(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1
.end method

###### Class com.huawei.openalliance.ad.ipc.e.a.C0145a (com.huawei.openalliance.ad.ipc.e$a$a)
.class Lcom/huawei/openalliance/ad/ipc/e$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/e$a$a;->Code:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.ppskit.IPPSResultCallback"

    return-object v0
.end method

.method public Code(Ljava/lang/String;ILjava/lang/String;)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.android.hms.ppskit.IPPSResultCallback"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/e$a$a;->Code:Landroid/os/IBinder;

    const/4 p2, 0x1

    const/4 p3, 0x0

    invoke-interface {p1, p2, v0, v1, p3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_27

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_27
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/e$a$a;->Code:Landroid/os/IBinder;

    return-object v0
.end method

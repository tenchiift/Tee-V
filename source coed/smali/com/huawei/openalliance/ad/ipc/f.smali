###### Class com.huawei.openalliance.ad.ipc.f (com.huawei.openalliance.ad.ipc.f)
.class public interface abstract Lcom/huawei/openalliance/ad/ipc/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract Code()V
.end method

.method public abstract Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/e;)V
.end method

###### Class com.huawei.openalliance.ad.ipc.f.a (com.huawei.openalliance.ad.ipc.f$a)
.class public abstract Lcom/huawei/openalliance/ad/ipc/f$a;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ipc/f$a$a;
    }
.end annotation


# static fields
.field static final Code:I = 0x1

.field private static final I:Ljava/lang/String; = "IPPSServiceApi"

.field static final V:I = 0x2

.field private static final Z:Ljava/lang/String; = "com.huawei.android.hms.ppskit.IPPSServiceApi"


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ipc/f;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    const-string v1, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    invoke-interface {p0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    if-eqz v1, :cond_15

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ipc/f;

    if-eqz v2, :cond_15

    check-cast v1, Lcom/huawei/openalliance/ad/ipc/f;

    return-object v1

    :catchall_13
    move-exception p0

    goto :goto_1b

    :cond_15
    new-instance v1, Lcom/huawei/openalliance/ad/ipc/f$a$a;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ipc/f$a$a;-><init>(Landroid/os/IBinder;)V
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_13

    return-object v1

    :goto_1b
    const-string v1, "IPPSServiceApi"

    const-string v2, "IPPSServiceApi err: "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static Code(Lcom/huawei/openalliance/ad/ipc/f;)Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ipc/f$a$a;->Code:Lcom/huawei/openalliance/ad/ipc/f;

    if-nez v0, :cond_a

    if-eqz p0, :cond_a

    sput-object p0, Lcom/huawei/openalliance/ad/ipc/f$a$a;->Code:Lcom/huawei/openalliance/ad/ipc/f;

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static V()Lcom/huawei/openalliance/ad/ipc/f;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ipc/f$a$a;->Code:Lcom/huawei/openalliance/ad/ipc/f;

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    const-string v0, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    const/4 v1, 0x1

    if-eq p1, v1, :cond_30

    const/4 v2, 0x2

    if-eq p1, v2, :cond_16

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_12

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :cond_12
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ipc/e$a;->Code(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ipc/e;

    move-result-object p2

    invoke-interface {p0, p1, p4, p2}, Lcom/huawei/openalliance/ad/ipc/f;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/e;)V

    :goto_2c
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v1

    :cond_30
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ipc/f;->Code()V

    goto :goto_2c
.end method

###### Class com.huawei.openalliance.ad.ipc.f.a.C0146a (com.huawei.openalliance.ad.ipc.f$a$a)
.class Lcom/huawei/openalliance/ad/ipc/f$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static Code:Lcom/huawei/openalliance/ad/ipc/f;


# instance fields
.field private V:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/f$a$a;->V:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/f$a$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_2d

    invoke-static {}, Lcom/huawei/openalliance/ad/ipc/f$a;->V()Lcom/huawei/openalliance/ad/ipc/f;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-static {}, Lcom/huawei/openalliance/ad/ipc/f$a;->V()Lcom/huawei/openalliance/ad/ipc/f;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ipc/f;->Code()V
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

.method public Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/e;)V
    .registers 9

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz p3, :cond_1c

    invoke-interface {p3}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_1d

    :catchall_1a
    move-exception p1

    goto :goto_42

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/f$a$a;->V:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    if-nez v2, :cond_3e

    invoke-static {}, Lcom/huawei/openalliance/ad/ipc/f$a;->V()Lcom/huawei/openalliance/ad/ipc/f;

    move-result-object v2

    if-eqz v2, :cond_3e

    invoke-static {}, Lcom/huawei/openalliance/ad/ipc/f$a;->V()Lcom/huawei/openalliance/ad/ipc/f;

    move-result-object v2

    invoke-interface {v2, p1, p2, p3}, Lcom/huawei/openalliance/ad/ipc/f;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/e;)V
    :try_end_37
    .catchall {:try_start_8 .. :try_end_37} :catchall_1a

    :goto_37
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_3e
    :try_start_3e
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_1a

    goto :goto_37

    :goto_42
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public V()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    return-object v0
.end method

.method public asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/f$a$a;->V:Landroid/os/IBinder;

    return-object v0
.end method

###### Class com.huawei.android.hms.ppskit.b (com.huawei.android.hms.ppskit.b)
.class public interface abstract Lcom/huawei/android/hms/ppskit/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract a(Ljava/lang/String;Ljava/lang/String;I)V
.end method

###### Class com.huawei.android.hms.ppskit.b.a (com.huawei.android.hms.ppskit.b$a)
.class public abstract Lcom/huawei/android/hms/ppskit/b$a;
.super Landroid/os/Binder;

# interfaces
.implements Lcom/huawei/android/hms/ppskit/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/android/hms/ppskit/b$a$a;
    }
.end annotation


# static fields
.field public static final synthetic a:I

###### Class com.huawei.android.hms.ppskit.b.a.C0096a (com.huawei.android.hms.ppskit.b$a$a)
.class public final Lcom/huawei/android/hms/ppskit/b$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/android/hms/ppskit/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Landroid/os/IBinder;


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_8
    const-string v2, "com.huawei.android.hms.ppskit.IPPSChannelInfoService"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p1, p0, Lcom/huawei/android/hms/ppskit/b$a$a;->a:Landroid/os/IBinder;

    const/4 p2, 0x2

    const/4 p3, 0x0

    invoke-interface {p1, p2, v0, v1, p3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    if-nez p1, :cond_25

    sget p1, Lcom/huawei/android/hms/ppskit/b$a;->a:I

    goto :goto_25

    :catchall_23
    move-exception p1

    goto :goto_2f

    :cond_25
    :goto_25
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_23

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :goto_2f
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public final asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lcom/huawei/android/hms/ppskit/b$a$a;->a:Landroid/os/IBinder;

    return-object v0
.end method

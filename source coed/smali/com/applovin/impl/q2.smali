###### Class com.applovin.impl.q2 (com.applovin.impl.q2)
.class public Lcom/applovin/impl/q2;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/applovin/impl/sdk/l;

.field private final b:Lcom/applovin/impl/sdk/p;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/q2;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/q2;->b:Lcom/applovin/impl/sdk/p;

    return-void
.end method


# virtual methods
.method public a(J)Lcom/applovin/impl/u4;
    .registers 11

    const-string v1, "LicenseVerificationManager"

    new-instance v4, Lcom/applovin/impl/u4;

    const-string v0, "verify_license"

    invoke-direct {v4, v0}, Lcom/applovin/impl/u4;-><init>(Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-lez v0, :cond_1e

    new-instance v5, Ljava/lang/Exception;

    const-string v0, "License Verification Timed Out"

    invoke-direct {v5, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/applovin/impl/q2;->a:Lcom/applovin/impl/sdk/l;

    const-string v6, "verify_license_timeout"

    move-wide v2, p1

    invoke-static/range {v2 .. v7}, Lcom/applovin/impl/l6;->a(JLcom/applovin/impl/u4;Ljava/lang/Object;Ljava/lang/String;Lcom/applovin/impl/sdk/l;)V

    :cond_1e
    :try_start_1e
    new-instance p1, Landroid/content/Intent;

    const-string p2, "com.android.vending.licensing.ILicensingService"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "com.android.vending"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    new-instance p2, Lcom/applovin/impl/q2$a;

    iget-object v0, p0, Lcom/applovin/impl/q2;->b:Lcom/applovin/impl/sdk/p;

    invoke-direct {p2, v0, v4}, Lcom/applovin/impl/q2$a;-><init>(Lcom/applovin/impl/sdk/p;Lcom/applovin/impl/u4;)V

    invoke-static {}, Lcom/applovin/impl/sdk/l;->p()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, p1, p2, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1

    if-nez p1, :cond_5a

    new-instance p1, Ljava/lang/Exception;

    const-string p2, "Failed to bind to license service"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p2

    if-eqz p2, :cond_57

    iget-object p2, p0, Lcom/applovin/impl/q2;->b:Lcom/applovin/impl/sdk/p;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Lcom/applovin/impl/sdk/p;->k(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_57

    :catch_54
    move-exception v0

    move-object p1, v0

    goto :goto_5b

    :cond_57
    :goto_57
    invoke-virtual {v4, p1}, Lcom/applovin/impl/u4;->a(Ljava/lang/Object;)Lcom/applovin/impl/u4;
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_5a} :catch_54

    :cond_5a
    return-object v4

    :goto_5b
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p2

    if-eqz p2, :cond_68

    iget-object p2, p0, Lcom/applovin/impl/q2;->b:Lcom/applovin/impl/sdk/p;

    const-string v0, "Failed to verify license"

    invoke-virtual {p2, v1, v0, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_68
    invoke-virtual {v4, p1}, Lcom/applovin/impl/u4;->a(Ljava/lang/Object;)Lcom/applovin/impl/u4;

    return-object v4
.end method

###### Class com.applovin.impl.q2.a (com.applovin.impl.q2$a)
.class Lcom/applovin/impl/q2$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Lcom/applovin/impl/sdk/p;

.field private final b:Lcom/applovin/impl/u4;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/p;Lcom/applovin/impl/u4;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/q2$a;->a:Lcom/applovin/impl/sdk/p;

    iput-object p2, p0, Lcom/applovin/impl/q2$a;->b:Lcom/applovin/impl/u4;

    return-void
.end method

.method private a()V
    .registers 5

    :try_start_0
    invoke-static {}, Lcom/applovin/impl/sdk/l;->p()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object v1, p0, Lcom/applovin/impl/q2$a;->a:Lcom/applovin/impl/sdk/p;

    const-string v2, "LicenseVerificationManager"

    const-string v3, "Failed to unbind license service"

    invoke-virtual {v1, v2, v3, v0}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_18
    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/q2$a;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/q2$a;->a()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 9

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    const-string v1, "LicenseVerificationManager"

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/applovin/impl/q2$a;->a:Lcom/applovin/impl/sdk/p;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "License service connected: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    new-instance p1, Ljava/security/SecureRandom;

    invoke-direct {p1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {p1}, Ljava/util/Random;->nextInt()I

    move-result p1

    new-instance v0, Lcom/applovin/impl/q2$b;

    iget-object v2, p0, Lcom/applovin/impl/q2$a;->a:Lcom/applovin/impl/sdk/p;

    iget-object v3, p0, Lcom/applovin/impl/q2$a;->b:Lcom/applovin/impl/u4;

    new-instance v4, Lcom/applovin/impl/xa;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lcom/applovin/impl/xa;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v2, v3, p1, v4}, Lcom/applovin/impl/q2$b;-><init>(Lcom/applovin/impl/sdk/p;Lcom/applovin/impl/u4;ILjava/lang/Runnable;)V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    :try_start_37
    const-string v3, "com.android.vending.licensing.ILicensingService"

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    int-to-long v3, p1

    invoke-virtual {v2, v3, v4}, Landroid/os/Parcel;->writeLong(J)V

    invoke-static {}, Lcom/applovin/impl/sdk/l;->p()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    const/4 p1, 0x0

    const/4 v0, 0x1

    invoke-interface {p2, v0, v2, p1, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_54} :catch_64
    .catchall {:try_start_37 .. :try_end_54} :catchall_62

    if-eqz p1, :cond_5a

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-void

    :cond_5a
    :try_start_5a
    new-instance p1, Landroid/os/RemoteException;

    const-string p2, "transact() returned false"

    invoke-direct {p1, p2}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_62} :catch_64
    .catchall {:try_start_5a .. :try_end_62} :catchall_62

    :catchall_62
    move-exception p1

    goto :goto_7e

    :catch_64
    move-exception p1

    :try_start_65
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p2

    if-eqz p2, :cond_72

    iget-object p2, p0, Lcom/applovin/impl/q2$a;->a:Lcom/applovin/impl/sdk/p;

    const-string v0, "Failed to check license"

    invoke-virtual {p2, v1, v0, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_72
    invoke-direct {p0}, Lcom/applovin/impl/q2$a;->a()V

    iget-object p2, p0, Lcom/applovin/impl/q2$a;->b:Lcom/applovin/impl/u4;

    invoke-virtual {p2, p1}, Lcom/applovin/impl/u4;->a(Ljava/lang/Object;)Lcom/applovin/impl/u4;
    :try_end_7a
    .catchall {:try_start_65 .. :try_end_7a} :catchall_62

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-void

    :goto_7e
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "License service disconnected"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/applovin/impl/q2$a;->a:Lcom/applovin/impl/sdk/p;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LicenseVerificationManager"

    invoke-virtual {v0, v2, v1}, Lcom/applovin/impl/sdk/p;->k(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    iget-object v0, p0, Lcom/applovin/impl/q2$a;->b:Lcom/applovin/impl/u4;

    invoke-virtual {v0, p1}, Lcom/applovin/impl/u4;->a(Ljava/lang/Object;)Lcom/applovin/impl/u4;

    return-void
.end method

###### Class com.applovin.impl.q2.b (com.applovin.impl.q2$b)
.class final Lcom/applovin/impl/q2$b;
.super Landroid/os/Binder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field private final a:Lcom/applovin/impl/sdk/p;

.field private final b:Lcom/applovin/impl/u4;

.field private final c:I

.field private final d:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/p;Lcom/applovin/impl/u4;ILjava/lang/Runnable;)V
    .registers 5

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/q2$b;->a:Lcom/applovin/impl/sdk/p;

    iput-object p2, p0, Lcom/applovin/impl/q2$b;->b:Lcom/applovin/impl/u4;

    iput p3, p0, Lcom/applovin/impl/q2$b;->c:I

    iput-object p4, p0, Lcom/applovin/impl/q2$b;->d:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public getInterfaceDescriptor()Ljava/lang/String;
    .registers 2

    const-string v0, "com.android.vending.licensing.ILicenseResultListener"

    return-object v0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 10

    const-string v0, "LicenseVerificationManager"

    const-string v1, "Verified with code "

    const/4 v2, 0x1

    if-eq p1, v2, :cond_c

    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    :cond_c
    :try_start_c
    const-string p1, "com.android.vending.licensing.ILicenseResultListener"

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v3

    if-eqz v3, :cond_37

    iget-object v3, p0, Lcom/applovin/impl/q2$b;->a:Lcom/applovin/impl/sdk/p;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_37

    :catchall_35
    move-exception p1

    goto :goto_61

    :cond_37
    :goto_37
    iget-object v1, p0, Lcom/applovin/impl/q2$b;->b:Lcom/applovin/impl/u4;

    invoke-static {}, Lcom/applovin/impl/r2;->a()Lcom/applovin/impl/r2$a;

    move-result-object v3

    invoke-virtual {v3, p4}, Lcom/applovin/impl/r2$a;->b(Ljava/lang/String;)Lcom/applovin/impl/r2$a;

    move-result-object p4

    invoke-virtual {p4, p2}, Lcom/applovin/impl/r2$a;->a(Ljava/lang/String;)Lcom/applovin/impl/r2$a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/applovin/impl/r2$a;->b(I)Lcom/applovin/impl/r2$a;

    move-result-object p1

    iget p2, p0, Lcom/applovin/impl/q2$b;->c:I

    invoke-virtual {p1, p2}, Lcom/applovin/impl/r2$a;->a(I)Lcom/applovin/impl/r2$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/r2$a;->a()Lcom/applovin/impl/r2;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/applovin/impl/u4;->b(Ljava/lang/Object;)Lcom/applovin/impl/u4;

    if-eqz p3, :cond_5b

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V
    :try_end_5b
    .catchall {:try_start_c .. :try_end_5b} :catchall_35

    :cond_5b
    iget-object p1, p0, Lcom/applovin/impl/q2$b;->d:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v2

    :goto_61
    :try_start_61
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p2

    if-eqz p2, :cond_71

    iget-object p2, p0, Lcom/applovin/impl/q2$b;->a:Lcom/applovin/impl/sdk/p;

    const-string p3, "Exception handling verifyLicense callback"

    invoke-virtual {p2, v0, p3, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_71

    :catchall_6f
    move-exception p1

    goto :goto_82

    :cond_71
    :goto_71
    iget-object p2, p0, Lcom/applovin/impl/q2$b;->b:Lcom/applovin/impl/u4;

    new-instance p3, Ljava/lang/Exception;

    invoke-direct {p3, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p2, p3}, Lcom/applovin/impl/u4;->a(Ljava/lang/Object;)Lcom/applovin/impl/u4;
    :try_end_7b
    .catchall {:try_start_61 .. :try_end_7b} :catchall_6f

    iget-object p1, p0, Lcom/applovin/impl/q2$b;->d:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    return p1

    :goto_82
    iget-object p2, p0, Lcom/applovin/impl/q2$b;->d:Ljava/lang/Runnable;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    throw p1
.end method

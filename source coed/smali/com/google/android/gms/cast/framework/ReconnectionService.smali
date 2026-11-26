###### Class com.google.android.gms.cast.framework.ReconnectionService (com.google.android.gms.cast.framework.ReconnectionService)
.class public Lcom/google/android/gms/cast/framework/ReconnectionService;
.super Landroid/app/Service;


# static fields
.field public static final b:Lo7/b;


# instance fields
.field public a:Lj7/p;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "ReconnectionService"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/cast/framework/ReconnectionService;->b:Lo7/b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 6
    .param p1    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/ReconnectionService;->a:Lj7/p;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    :try_start_5
    invoke-interface {v0, p1}, Lj7/p;->J(Landroid/content/Intent;)Landroid/os/IBinder;

    move-result-object p1
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_9} :catch_a

    return-object p1

    :catch_a
    const-class p1, Lj7/p;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "onBind"

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const/4 v2, 0x1

    aput-object p1, v0, v2

    const-string p1, "Unable to call %s on %s."

    sget-object v2, Lcom/google/android/gms/cast/framework/ReconnectionService;->b:Lo7/b;

    invoke-virtual {v2, p1, v0}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_22
    return-object v1
.end method

.method public final onCreate()V
    .registers 11

    const-string v0, "getWrappedThis"

    const-string v1, "Unable to call %s on %s."

    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v2

    invoke-virtual {v2}, Lj7/b;->b()Lj7/g;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    :try_start_13
    iget-object v3, v3, Lj7/g;->a:Lj7/u;

    invoke-interface {v3}, Lj7/u;->g()Lz7/a;

    move-result-object v3
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_19} :catch_1a

    goto :goto_2c

    :catch_1a
    sget-object v3, Lj7/g;->c:Lo7/b;

    const-class v8, Lj7/u;

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v0, v9, v5

    aput-object v8, v9, v4

    invoke-virtual {v3, v1, v9}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v3, v7

    :goto_2c
    const-string v8, "Must be called from the main thread."

    invoke-static {v8}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v2, v2, Lj7/b;->d:Lj7/h0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_36
    iget-object v2, v2, Lj7/h0;->a:Lj7/m;

    invoke-interface {v2}, Lj7/m;->h()Lz7/a;

    move-result-object v0
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3c} :catch_3d

    goto :goto_4f

    :catch_3d
    sget-object v2, Lj7/h0;->b:Lo7/b;

    const-class v8, Lj7/m;

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v0, v9, v5

    aput-object v8, v9, v4

    invoke-virtual {v2, v1, v9}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v0, v7

    :goto_4f
    sget-object v2, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    if-eqz v3, :cond_7b

    if-nez v0, :cond_56

    goto :goto_7b

    :cond_56
    :try_start_56
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/google/android/gms/internal/cast/a4;->a(Landroid/content/Context;)Lcom/google/android/gms/internal/cast/e7;

    move-result-object v2

    new-instance v8, Lz7/b;

    invoke-direct {v8, p0}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v8, v3, v0}, Lcom/google/android/gms/internal/cast/e7;->g0(Lz7/b;Lz7/a;Lz7/a;)Lj7/p;

    move-result-object v7
    :try_end_67
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_67} :catch_68
    .catch Lj7/x; {:try_start_56 .. :try_end_67} :catch_68

    goto :goto_7b

    :catch_68
    sget-object v0, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    const-class v2, Lcom/google/android/gms/internal/cast/e7;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    const-string v8, "newReconnectionServiceImpl"

    aput-object v8, v3, v5

    aput-object v2, v3, v4

    invoke-virtual {v0, v1, v3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7b
    :goto_7b
    iput-object v7, p0, Lcom/google/android/gms/cast/framework/ReconnectionService;->a:Lj7/p;

    if-eqz v7, :cond_99

    :try_start_7f
    invoke-interface {v7}, Lj7/p;->g()V
    :try_end_82
    .catch Landroid/os/RemoteException; {:try_start_7f .. :try_end_82} :catch_83

    goto :goto_96

    :catch_83
    const-class v0, Lj7/p;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    const-string v3, "onCreate"

    aput-object v3, v2, v5

    aput-object v0, v2, v4

    sget-object v0, Lcom/google/android/gms/cast/framework/ReconnectionService;->b:Lo7/b;

    invoke-virtual {v0, v1, v2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_96
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    :cond_99
    return-void
.end method

.method public final onDestroy()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/ReconnectionService;->a:Lj7/p;

    if-eqz v0, :cond_23

    :try_start_4
    invoke-interface {v0}, Lj7/p;->q()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    goto :goto_20

    :catch_8
    const-class v0, Lj7/p;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onDestroy"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Unable to call %s on %s."

    sget-object v2, Lcom/google/android/gms/cast/framework/ReconnectionService;->b:Lo7/b;

    invoke-virtual {v2, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_20
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    :cond_23
    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .registers 6
    .param p1    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/ReconnectionService;->a:Lj7/p;

    const/4 v1, 0x2

    if-eqz v0, :cond_21

    :try_start_5
    invoke-interface {v0, p2, p3, p1}, Lj7/p;->t0(IILandroid/content/Intent;)I

    move-result p1
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_9} :catch_a

    return p1

    :catch_a
    const-class p1, Lj7/p;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    const-string p3, "onStartCommand"

    const/4 v0, 0x0

    aput-object p3, p2, v0

    const/4 p3, 0x1

    aput-object p1, p2, p3

    const-string p1, "Unable to call %s on %s."

    sget-object p3, Lcom/google/android/gms/cast/framework/ReconnectionService;->b:Lo7/b;

    invoke-virtual {p3, p1, p2}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    return v1
.end method

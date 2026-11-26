###### Class com.huawei.android.hms.ppskit.PpsCoreService (com.huawei.android.hms.ppskit.PpsCoreService)
.class public Lcom/huawei/android/hms/ppskit/PpsCoreService;
.super Landroid/app/Service;


# static fields
.field public static final synthetic b:I


# instance fields
.field public a:Lcom/huawei/android/hms/ppskit/PpsCoreService$a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 4

    :try_start_0
    iget-object p1, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService;->a:Lcom/huawei/android/hms/ppskit/PpsCoreService$a;

    if-nez p1, :cond_19

    new-instance p1, Lcom/huawei/android/hms/ppskit/PpsCoreService$a;

    invoke-direct {p1}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    invoke-virtual {p1, p1, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p1, Lcom/huawei/android/hms/ppskit/PpsCoreService$a;->b:Landroid/content/Context;

    iput-object p1, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService;->a:Lcom/huawei/android/hms/ppskit/PpsCoreService$a;

    goto :goto_19

    :catchall_17
    move-exception p1

    goto :goto_1c

    :cond_19
    :goto_19
    iget-object p1, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService;->a:Lcom/huawei/android/hms/ppskit/PpsCoreService$a;
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_17

    return-object p1

    :goto_1c
    const-string v0, "PpsCoreService"

    const-string v1, "onBind: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final onCreate()V
    .registers 4

    const-string v0, "PpsCoreService"

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    :try_start_5
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/i;

    const/4 v1, 0x3

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bt;->a(Landroid/content/Context;I)V

    const-string v1, "service onCreate"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->init(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/android/hms/ppskit/a;

    invoke-direct {v1, p0}, Lcom/huawei/android/hms/ppskit/a;-><init>(Lcom/huawei/android/hms/ppskit/PpsCoreService;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V
    :try_end_1f
    .catchall {:try_start_5 .. :try_end_1f} :catchall_20

    return-void

    :catchall_20
    move-exception v1

    const-string v2, "onCreate: "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final onDestroy()V
    .registers 4

    const-string v0, "PpsCoreService"

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    :try_start_5
    const-string v1, "service onDestroy"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "freeUnnecessaryMemory"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/android/hms/ppskit/PpsCoreService$b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/bi;->a()Lcom/huawei/openalliance/ad/ppskit/bi;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/bi;->b()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/br;->c()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/eh;->c()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/eg;->c()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/ef;->c()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/br;->c()V
    :try_end_2d
    .catchall {:try_start_5 .. :try_end_2d} :catchall_2e

    return-void

    :catchall_2e
    move-exception v1

    const-string v2, "onDestroy: "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    :cond_b
    const/4 p1, 0x2

    return p1
.end method

.method public final onUnbind(Landroid/content/Intent;)Z
    .registers 5

    const-string v0, "PpsCoreService"

    :try_start_2
    const-string v1, "service onUnbind"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v1

    const-string v2, "onUnbind: "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_e
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

###### Class com.huawei.android.hms.ppskit.PpsCoreService.a (com.huawei.android.hms.ppskit.PpsCoreService$a)
.class public final Lcom/huawei/android/hms/ppskit/PpsCoreService$a;
.super Lcom/huawei/android/hms/ppskit/e$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;
    }
.end annotation


# instance fields
.field public b:Landroid/content/Context;


# virtual methods
.method public final a()V
    .registers 2

    new-instance v0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$a;

    invoke-direct {v0, p0}, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$a;-><init>(Lcom/huawei/android/hms/ppskit/PpsCoreService$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final d0(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/bi;->a()Lcom/huawei/openalliance/ad/ppskit/bi;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/bi;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/fa;

    move-result-object v3

    if-eqz v3, :cond_15

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/fa;->b()I

    move-result v0

    goto :goto_17

    :cond_15
    const/16 v0, 0xb

    :goto_17
    new-instance v1, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;

    iget-object v2, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a;->b:Landroid/content/Context;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v7}, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/fa;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {v1, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

###### Class com.huawei.android.hms.ppskit.PpsCoreService.a.RunnableC0095a (com.huawei.android.hms.ppskit.PpsCoreService$a$a)
.class public final Lcom/huawei/android/hms/ppskit/PpsCoreService$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/huawei/android/hms/ppskit/PpsCoreService$a;


# direct methods
.method public constructor <init>(Lcom/huawei/android/hms/ppskit/PpsCoreService$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$a;->a:Lcom/huawei/android/hms/ppskit/PpsCoreService$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx;

    iget-object v1, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$a;->a:Lcom/huawei/android/hms/ppskit/PpsCoreService$a;

    iget-object v1, v1, Lcom/huawei/android/hms/ppskit/PpsCoreService$a;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    const-string v1, ""

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uy;->b(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.android.hms.ppskit.PpsCoreService.a.b (com.huawei.android.hms.ppskit.PpsCoreService$a$b)
.class public final Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Lcom/huawei/android/hms/ppskit/d;

.field public final e:Ljava/lang/String;

.field public final f:Lcom/huawei/openalliance/ad/ppskit/fa;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/fa;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->d:Lcom/huawei/android/hms/ppskit/d;

    iput-object p6, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->e:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->f:Lcom/huawei/openalliance/ad/ppskit/fa;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    sget v0, Lcom/huawei/android/hms/ppskit/PpsCoreService;->b:I

    iget-object v1, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->f:Lcom/huawei/openalliance/ad/ppskit/fa;

    iget-object v7, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->b:Ljava/lang/String;

    iget-object v6, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->d:Lcom/huawei/android/hms/ppskit/d;

    const/4 v8, -0x1

    const-string v9, "PpsCoreService"

    if-eqz v1, :cond_e3

    iget-object v2, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/fa;->a()I

    move-result v3

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v10, 0x2

    new-array v11, v10, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v4, v11, v12

    const/4 v13, 0x1

    aput-object v5, v11, v13

    const-string v4, "isCmdAllowAccess rom: %s permitRegion: %d"

    invoke-static {v9, v4, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_38

    if-eqz v3, :cond_3a

    if-ne v3, v13, :cond_c4

    goto :goto_3a

    :cond_38
    if-ne v3, v13, :cond_c4

    :cond_3a
    :goto_3a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "call method: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "callerPkg: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->e:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    iget-object v4, p0, Lcom/huawei/android/hms/ppskit/PpsCoreService$a$b;->c:Ljava/lang/String;

    if-eqz v0, :cond_73

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v5, v13, [Ljava/lang/Object;

    aput-object v0, v5, v12

    const-string v0, "param: %s"

    invoke-static {v9, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_73
    :try_start_73
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "sdk_version"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "content"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/fa;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    :try_end_87
    .catchall {:try_start_73 .. :try_end_87} :catchall_88

    return-void

    :catchall_88
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v2, v10, [Ljava/lang/Object;

    aput-object v7, v2, v12

    aput-object v1, v2, v13

    const-string v1, "call method %s, ex: %s"

    invoke-static {v9, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v7, v8, v1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    const/4 v1, 0x3

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    return-void

    :cond_c4
    new-array v0, v13, [Ljava/lang/Object;

    aput-object v7, v0, v12

    const-string v2, "method %s not allowed to access"

    invoke-static {v9, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "cmd not allowed to access in region "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/fa;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v7, v8, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_e3
    const-string v0, "api for "

    const-string v1, " is not found"

    invoke-static {v0, v7, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "call "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v6, v7, v8, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.android.hms.ppskit.PpsCoreService.b (com.huawei.android.hms.ppskit.PpsCoreService$b)
.class public final Lcom/huawei/android/hms/ppskit/PpsCoreService$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/im;->a()V

    return-void
.end method

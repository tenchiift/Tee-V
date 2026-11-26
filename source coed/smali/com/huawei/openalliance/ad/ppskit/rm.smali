###### Class com.huawei.openalliance.ad.ppskit.rm (com.huawei.openalliance.ad.ppskit.rm)
.class public Lcom/huawei/openalliance/ad/ppskit/rm;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "TvSplashReqRegisterEntr"

.field private static final b:I = 0x78

.field private static final c:Ljava/lang/String; = "com.huawei.android.ppskit.CHCHE_AD_ACTION"

.field private static volatile d:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 4

    const-string v0, "start"

    const-string v1, "TvSplashReqRegisterEntr"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->j(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_21

    :cond_18
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/rm;->c(Landroid/content/Context;)V

    const-string v0, "com.huawei.android.ppskit.CHCHE_AD_ACTION"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/rm;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_21
    :goto_21
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->j(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v0, v2

    const-string p0, "register failed, mainProcess: %s"

    invoke-static {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 3

    if-eqz p1, :cond_15

    invoke-virtual {p1, p2}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    const-string p1, "TvSplashReqRegisterEntr"

    const-string p2, "cache interval changed, restart"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/rm;->b(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/rm;->a(Landroid/content/Context;)V

    :cond_15
    return-void
.end method

.method public static synthetic a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/rm;->b(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .registers 3

    const-string v0, "TvSplashReqRegisterEntr"

    const-string v1, "stop"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/rm;->d(Landroid/content/Context;)V

    const-string v0, "com.huawei.android.ppskit.CHCHE_AD_ACTION"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/re;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 9

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/re;->a(Landroid/content/Context;Ljava/lang/String;)V

    const-string v0, "package:"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->av()I

    move-result p1

    const v0, 0xea60

    mul-int p1, p1, v0

    int-to-long v3, p1

    const-wide/32 v5, 0x927c0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/re;->a(Landroid/content/Context;Landroid/content/Intent;JJ)V

    return-void
.end method

.method private static c(Landroid/content/Context;)V
    .registers 6

    const-string v0, "TvSplashReqRegisterEntr"

    :try_start_2
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/rm;->d(Landroid/content/Context;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rm;->d:Landroid/content/BroadcastReceiver;

    if-nez v1, :cond_10

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/rm$a;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/rm$a;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/rm;->d:Landroid/content/BroadcastReceiver;

    :cond_10
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "com.huawei.android.ppskit.CHCHE_AD_ACTION"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "package"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const-string v2, "register receiver"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/rm;->d:Landroid/content/BroadcastReceiver;

    const-string v3, "com.huawei.permission.hms.ads.START_SERVICE"

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v1, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_2c
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2c} :catch_33
    .catchall {:try_start_2 .. :try_end_2c} :catchall_2d

    return-void

    :catchall_2d
    const-string p0, "registerReceiver Exception"

    :goto_2f
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_36

    :catch_33
    const-string p0, "registerReceiver IllegalStateException"

    goto :goto_2f

    :goto_36
    return-void
.end method

.method private static d(Landroid/content/Context;)V
    .registers 3

    const-string v0, "TvSplashReqRegisterEntr"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_24

    :cond_9
    :try_start_9
    const-string v1, "unregister receiver"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rm;->d:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_24

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rm;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/rm;->d:Landroid/content/BroadcastReceiver;
    :try_end_1a
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_1a} :catch_21
    .catchall {:try_start_9 .. :try_end_1a} :catchall_1b

    return-void

    :catchall_1b
    const-string p0, "unregisterReceiver exception"

    :goto_1d
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_24

    :catch_21
    const-string p0, "unregisterReceiver IllegalStateException"

    goto :goto_1d

    :cond_24
    :goto_24
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.rm.a (com.huawei.openalliance.ad.ppskit.rm$a)
.class Lcom/huawei/openalliance/ad/ppskit/rm$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "CacheAdTriggerReceiver"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    const-string v0, "com.huawei.android.ppskit.CHCHE_AD_ACTION"

    const-string v1, "CacheAdTriggerReceiver"

    :try_start_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_16

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/rm;->a(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_16

    :catchall_12
    move-exception p1

    goto :goto_4e

    :catch_14
    move-exception p1

    goto :goto_54

    :cond_16
    :goto_16
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    const/16 v0, 0xb

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->a(I)Z

    move-result p2

    if-eqz p2, :cond_2c

    const-string p1, "currently is rest, not request"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2c
    const/16 p2, 0x78

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cq;->a(I)J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    const-string p2, "CacheAdTriggerReceiver delay: %s"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-static {v1, p2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/rm$a$1;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/rm$a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/rm$a;Landroid/content/Context;)V

    invoke-static {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V
    :try_end_4d
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4d} :catch_14
    .catchall {:try_start_4 .. :try_end_4d} :catchall_12

    return-void

    :goto_4e
    const-string p2, "onReceive ex: "

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_59

    :goto_54
    const-string p2, "onReceive "

    invoke-static {p1, p2, v1}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_59
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.rm.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.rm$a$1)
.class Lcom/huawei/openalliance/ad/ppskit/rm$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/rm$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/rm$a;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rm$a$1;->b:Lcom/huawei/openalliance/ad/ppskit/rm$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/rm$a$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "CacheAdTriggerReceiver"

    const-string v1, "CacheAdTriggerReceiver trigger"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rm$a$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/rl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/rl;->a()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tn;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rm$a$1;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tn;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    return-void
.end method

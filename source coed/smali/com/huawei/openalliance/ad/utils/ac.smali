###### Class com.huawei.openalliance.ad.utils.ac (com.huawei.openalliance.ad.utils.ac)
.class public Lcom/huawei/openalliance/ad/utils/ac;
.super Landroid/content/BroadcastReceiver;


# static fields
.field private static final Code:Ljava/lang/String; = "KitPreloadReceiver"

.field private static volatile V:Lcom/huawei/openalliance/ad/utils/ac;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static synthetic Code()Lcom/huawei/openalliance/ad/utils/ac;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/utils/ac;->V:Lcom/huawei/openalliance/ad/utils/ac;

    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/utils/ac;)Lcom/huawei/openalliance/ad/utils/ac;
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/utils/ac;->V:Lcom/huawei/openalliance/ad/utils/ac;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/utils/ac$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/utils/ac$1;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Z(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string v0, "KitPreloadReceiver"

    if-nez p2, :cond_5

    goto :goto_25

    :cond_5
    :try_start_5
    new-instance v1, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-direct {v1, p2}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v1, "com.huawei.hwid.pps.preload"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_25

    const-string p2, "onReceive kit preload"

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ab;->Code(Landroid/content/Context;)V
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    move-exception p1

    goto :goto_26

    :cond_25
    :goto_25
    return-void

    :goto_26
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    const-string p1, "onReceive Exception: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ac.AnonymousClass1 (com.huawei.openalliance.ad.utils.ac$1)
.class final Lcom/huawei/openalliance/ad/utils/ac$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ac$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ac$1;->Code:Landroid/content/Context;

    if-eqz v0, :cond_28

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.huawei.hwid.pps.preload"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/ac;->Code()Lcom/huawei/openalliance/ad/utils/ac;

    move-result-object v1

    if-nez v1, :cond_1c

    new-instance v1, Lcom/huawei/openalliance/ad/utils/ac;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/utils/ac;-><init>()V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ac;->Code(Lcom/huawei/openalliance/ad/utils/ac;)Lcom/huawei/openalliance/ad/utils/ac;

    :cond_1c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ac$1;->Code:Landroid/content/Context;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/ac;->Code()Lcom/huawei/openalliance/ad/utils/ac;

    move-result-object v2

    const-string v3, "com.huawei.permission.app.DOWNLOAD"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    :cond_28
    return-void
.end method

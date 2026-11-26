###### Class com.huawei.openalliance.ad.inter.HiAd (com.huawei.openalliance.ad.inter.HiAd)
.class public final Lcom/huawei/openalliance/ad/inter/HiAd;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/IHiAd;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/inter/HiAd$a;,
        Lcom/huawei/openalliance/ad/inter/HiAd$b;
    }
.end annotation


# static fields
.field private static final B:[B

.field private static final I:Ljava/lang/String; = "hw_sc.build.os.enable"

.field private static final V:Ljava/lang/String; = "HiAd"

.field private static Z:Lcom/huawei/openalliance/ad/inter/HiAd;


# instance fields
.field private C:Landroid/content/Context;

.field Code:Lcom/huawei/hms/ads/RequestOptions;

.field private D:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

.field private F:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/BroadcastReceiver;",
            "Landroid/content/IntentFilter;",
            ">;"
        }
    .end annotation
.end field

.field private L:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

.field private S:Lcom/huawei/hms/ads/ec;

.field private a:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

.field private b:Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

.field private c:I

.field private d:Ljava/lang/Integer;

.field private e:Z

.field private f:Ljava/lang/Boolean;

.field private g:Landroid/content/BroadcastReceiver;

.field private h:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/inter/HiAd;->B:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->F:Ljava/util/Map;

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->c:I

    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/HiAd$1;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->g:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$10;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/HiAd$10;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    new-instance p1, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->build()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->Code:Lcom/huawei/hms/ads/RequestOptions;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->L()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->a()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->b()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/av;->Code(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->C()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->isEnableUserInfo()Z

    move-result p1

    if-eqz p1, :cond_4e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->D()V

    :cond_4e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->F()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->f()Z

    move-result p1

    if-eqz p1, :cond_5c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->S()V

    :cond_5c
    return-void
.end method

.method public static B()Z
    .registers 4

    const-string v0, "hw_sc.build.os.enable"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "HiAd"

    const-string v3, "hmftype: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private C()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->C()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/HiAd$5;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;
    .registers 1
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object p0

    return-object p0
.end method

.method private Code(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$11;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/inter/HiAd$11;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/HiAd;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->e:Z

    return p1
.end method

.method private D()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/HiAd$8;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method private F()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$7;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/HiAd$7;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private I(Landroid/content/Context;)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->a(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "HiAd"

    const-string v3, "has install permission is: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lcom/huawei/openalliance/ad/inter/HiAd$a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/inter/HiAd$a;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd$1;)V

    const-class v2, Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->V(Landroid/content/Context;ZLcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->c()V

    return-void
.end method

.method private L()V
    .registers 4

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private S()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/r;->Code()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/inter/HiAd;->B()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_15

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/HiAd$6;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    :cond_15
    :goto_15
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/HiAd;)Lcom/huawei/hms/ads/ec;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    return-object p0
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/inter/HiAd;->B:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/inter/HiAd;->Z:Lcom/huawei/openalliance/ad/inter/HiAd;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/inter/HiAd;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/HiAd;->Z:Lcom/huawei/openalliance/ad/inter/HiAd;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/inter/HiAd;->Z:Lcom/huawei/openalliance/ad/inter/HiAd;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/inter/HiAd;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->F:Ljava/util/Map;

    return-object p0
.end method

.method private a()V
    .registers 4

    const-string v0, "HiAd"

    const-string v1, "registerUSBObserver"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.hardware.usb.action.USB_STATE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->g:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private c()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->d()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->e()V

    return-void
.end method

.method private d()V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/au;->Z(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v2, "hiad"

    invoke-static {v0, v1, v2, v1}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1f

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/q;->Code(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method public static disableUserInfo(Landroid/content/Context;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-nez p0, :cond_5

    const-string v0, "is null"

    goto :goto_7

    :cond_5
    const-string v0, "not null"

    :goto_7
    const-string v1, "disableUserInfo, context "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "HiAd"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :cond_15

    return-void

    :cond_15
    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ec;->Code(Z)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p0

    invoke-interface {p0, v1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->enableUserInfo(Z)V

    return-void
.end method

.method private e()V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/au;->B(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v2, "hiad"

    invoke-static {v0, v1, v2, v1}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1f

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/q;->Code(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public Code()Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->L:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    return-object v0
.end method

.method public Code(Landroid/content/BroadcastReceiver;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->F:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public Code(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->F:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public I()Ljava/lang/Integer;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->d:Ljava/lang/Integer;

    return-object v0
.end method

.method public V()Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->D:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/media/d;

    move-result-object v0

    return-object v0
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->e:Z

    return v0
.end method

.method public enableSharePd(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/ec;->V(Z)V

    return-void
.end method

.method public enableUserInfo(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/ec;->Code(Z)V

    if-nez p1, :cond_19

    new-instance p1, Lcom/huawei/openalliance/ad/inter/HiAd$9;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/inter/HiAd$9;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_19
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->S()V

    return-void
.end method

.method public getAppActivateStyle()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->Y()I

    move-result v0

    return v0
.end method

.method public getAppDownloadManager()Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->a:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    if-nez v0, :cond_e

    const-string v0, "com.huawei.openalliance.ad.download.app.PPSAppDownloadManager"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aq;->V(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->a:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->a:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    return-object v0
.end method

.method public getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->b:Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    return-object v0
.end method

.method public getRequestConfiguration()Lcom/huawei/hms/ads/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->Code:Lcom/huawei/hms/ads/RequestOptions;

    return-object v0
.end method

.method public informReady()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/e;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/e;->V()V

    return-void
.end method

.method public initGrs(Ljava/lang/String;)V
    .registers 9

    const-string v0, "HiAd"

    :try_start_2
    const-string v1, "initGrs, appName: %s"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;

    const-string v3, "setGrsAppName"

    new-array v5, v2, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v4

    new-array v6, v2, [Ljava/lang/Object;

    aput-object p1, v6, v4

    const/4 p1, 0x0

    invoke-static {p1, v1, v3, v5, v6}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "init"

    new-array v5, v2, [Ljava/lang/Class;

    const-class v6, Landroid/content/Context;

    aput-object v6, v5, v4

    iget-object v6, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v6, v2, v4

    invoke-static {p1, v1, v3, v5, v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_30
    .catchall {:try_start_2 .. :try_end_30} :catchall_31

    return-void

    :catchall_31
    const-string p1, "fail to find ServerConfig in adscore"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public initGrs(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    const-string v0, "HiAd"

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->initGrs(Ljava/lang/String;)V

    :try_start_5
    const-string v1, "initGrs, appName: %s, countryCode: %s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;

    const-string v2, "setRouterCountryCode"

    new-array v4, p1, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v3

    new-array p1, p1, [Ljava/lang/Object;

    aput-object p2, p1, v3

    const/4 v3, 0x0

    invoke-static {v3, v1, v2, v4, p1}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/ec;->Z(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_5 .. :try_end_2a} :catchall_2b

    return-void

    :catchall_2b
    const-string p1, "fail to find ServerConfig in adscore"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public initLog(ZI)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->initLog(ZILjava/lang/String;)V

    return-void
.end method

.method public initLog(ZILjava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_10

    :cond_9
    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/utils/ag;->Code(Landroid/content/Context;ILjava/lang/String;)V

    :cond_10
    :goto_10
    return-void
.end method

.method public isAppAutoOpenForbidden()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->ac()Z

    move-result v0

    return v0
.end method

.method public isAppInstalledNotify()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->X()Z

    move-result v0

    return v0
.end method

.method public isEnableUserInfo()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->f()Z

    move-result v0

    return v0
.end method

.method public isNewProcess()Z
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->c:I

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    if-eq v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    if-eqz v0, :cond_13

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->c:I

    :cond_13
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isNewProcess:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HiAd"

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public isOpenWebPageByBrowser()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->f:Ljava/lang/Boolean;

    return-object v0
.end method

.method public onBackground()V
    .registers 2

    const-string v0, "stopTimer"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public onForeground()V
    .registers 2

    const-string v0, "startTimer"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    if-eqz v0, :cond_c

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->I(Landroid/content/Context;)V

    :cond_c
    return-void
.end method

.method public setAppActivateStyle(I)V
    .registers 8

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->isAppInstalledNotify()Z

    move-result v1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    new-instance v4, Lcom/huawei/openalliance/ad/inter/HiAd$3;

    invoke-direct {v4, p0, p1}, Lcom/huawei/openalliance/ad/inter/HiAd$3;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;I)V

    const-class v5, Ljava/lang/String;

    const-string v3, "activate_style"

    move v2, p1

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;ZILjava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public setAppAutoOpenForbidden(Z)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set app AutoOpenForbidden: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HiAd"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/inter/HiAd$4;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/inter/HiAd$4;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;Z)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;ZLcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public setAppDownloadListener(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->L:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$b;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/inter/HiAd$b;-><init>(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAppInstalledNotify(Z)V
    .registers 10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set app installed notify: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HiAd"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getAppActivateStyle()I

    move-result v4

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->C:Landroid/content/Context;

    new-instance v6, Lcom/huawei/openalliance/ad/inter/HiAd$2;

    invoke-direct {v6, p0, p1}, Lcom/huawei/openalliance/ad/inter/HiAd$2;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;Z)V

    const-class v7, Ljava/lang/String;

    const-string v5, "full_screen_notify"

    move v3, p1

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;ZILjava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public setAppMuted(Z)V
    .registers 2

    return-void
.end method

.method public setAppVolume(F)V
    .registers 2

    return-void
.end method

.method public setApplicationCode(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public setBrand(I)V
    .registers 2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->d:Ljava/lang/Integer;

    return-void
.end method

.method public setConsent(Ljava/lang/String;)V
    .registers 4

    const-string v0, "HiAd"

    const-string v1, "set TCF consent string"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$12;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/inter/HiAd$12;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setCountryCode(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->S:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/ec;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public setExtensionActionListener(Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->b:Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    return-void
.end method

.method public setMultiMediaPlayingManager(Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->D:Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    return-void
.end method

.method public setOpenWebPageByBrowser(Z)V
    .registers 2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->f:Ljava/lang/Boolean;

    return-void
.end method

.method public setRequestConfiguration(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd;->Code:Lcom/huawei/hms/ads/RequestOptions;

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass1 (com.huawei.openalliance.ad.inter.HiAd$1)
.class Lcom/huawei/openalliance/ad/inter/HiAd$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$1;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-eqz p2, :cond_2f

    :try_start_2
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_2f

    :cond_9
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "connected"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$1;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;Z)Z

    invoke-static {}, Lcom/huawei/hms/ads/jd;->Code()V

    return-void

    :catchall_1f
    move-exception p1

    goto :goto_28

    :cond_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$1;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;Z)Z
    :try_end_27
    .catchall {:try_start_2 .. :try_end_27} :catchall_1f

    return-void

    :goto_28
    const-string p2, "HiAd"

    const-string v0, "onReceive error:"

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2f
    :goto_2f
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass10 (com.huawei.openalliance.ad.inter.HiAd$10)
.class Lcom/huawei/openalliance/ad/inter/HiAd$10;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-nez p2, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;-><init>(Lcom/huawei/openalliance/ad/inter/HiAd$10;Landroid/content/Intent;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass10.AnonymousClass1 (com.huawei.openalliance.ad.inter.HiAd$10$1)
.class Lcom/huawei/openalliance/ad/inter/HiAd$10$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Intent;

.field final synthetic I:Lcom/huawei/openalliance/ad/inter/HiAd$10;

.field final synthetic V:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd$10;Landroid/content/Intent;Landroid/content/Context;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;->I:Lcom/huawei/openalliance/ad/inter/HiAd$10;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;->Code:Landroid/content/Intent;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;->V:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;->Code:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;->I:Lcom/huawei/openalliance/ad/inter/HiAd$10;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/inter/HiAd$10;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Z(Lcom/huawei/openalliance/ad/inter/HiAd;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/BroadcastReceiver;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/IntentFilter;

    if-eqz v2, :cond_16

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->matchAction(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;->V:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/HiAd$10$1;->Code:Landroid/content/Intent;

    invoke-virtual {v3, v2, v4}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_16

    :cond_3e
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass11 (com.huawei.openalliance.ad.inter.HiAd$11)
.class Lcom/huawei/openalliance/ad/inter/HiAd$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$11;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$11;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "com.huawei.openalliance.ad.inter.n"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_28

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/HiAd$11;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v4

    const/4 v3, 0x0

    const-string v4, "getInstance"

    invoke-static {v3, v0, v4, v2, v1}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_28

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$11;->Code:Ljava/lang/String;

    invoke-static {v1, v0, v2, v3, v3}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_28
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass12 (com.huawei.openalliance.ad.inter.HiAd$12)
.class Lcom/huawei/openalliance/ad/inter/HiAd$12;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$12;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$12;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$12;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$12;->Code:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "setTCFConsentString"

    invoke-virtual {v0, v3, v1, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass2 (com.huawei.openalliance.ad.inter.HiAd$2)
.class Lcom/huawei/openalliance/ad/inter/HiAd$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Z

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;Z)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$2;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$2;->Code:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$2;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$2;->Code:Z

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/ec;->I(Z)V

    :cond_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass3 (com.huawei.openalliance.ad.inter.HiAd$3)
.class Lcom/huawei/openalliance/ad/inter/HiAd$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$3;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    iput p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$3;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$3;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iget p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$3;->Code:I

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/ec;->F(I)V

    :cond_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass4 (com.huawei.openalliance.ad.inter.HiAd$4)
.class Lcom/huawei/openalliance/ad/inter/HiAd$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Z

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;Z)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$4;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$4;->Code:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 p2, 0xc8

    if-ne p1, p2, :cond_2c

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "set app AutoOpenForbidden: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$4;->Code:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HiAd"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$4;->V:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/inter/HiAd$4;->Code:Z

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/ec;->Z(Z)V

    :cond_2c
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass5 (com.huawei.openalliance.ad.inter.HiAd$5)
.class Lcom/huawei/openalliance/ad/inter/HiAd$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$5;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$5;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/consent/inter/Consent;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/ads/consent/inter/Consent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/consent/inter/Consent;->getNpaAccordingToServerConsent()Ljava/lang/Integer;

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass6 (com.huawei.openalliance.ad.inter.HiAd$6)
.class Lcom/huawei/openalliance/ad/inter/HiAd$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$6;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    invoke-static {}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->getInstance()Lcom/huawei/hag/abilitykit/api/KitSdkManager;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$6;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->initSync(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "HiAd"

    const-string v2, "init abilitySDK retCode is %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass7 (com.huawei.openalliance.ad.inter.HiAd$7)
.class Lcom/huawei/openalliance/ad/inter/HiAd$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$7;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$7;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/da;->Code(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$7;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/g;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass8 (com.huawei.openalliance.ad.inter.HiAd$8)
.class Lcom/huawei/openalliance/ad/inter/HiAd$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$8;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$8;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->V(Lcom/huawei/openalliance/ad/inter/HiAd;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->ad()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$8;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/m;->V(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object v3, v4, v2

    const-string v2, "HiAd"

    const-string v3, "preRequest, type: %s, isTv: %s"

    invoke-static {v2, v3, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v0, :cond_31

    if-nez v1, :cond_31

    return-void

    :cond_31
    :try_start_31
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "preReqType"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "isTv"

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$8;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Lcom/huawei/openalliance/ad/inter/HiAd;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v1, "preRequest"

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v4, v4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_58
    .catch Lorg/json/JSONException; {:try_start_31 .. :try_end_58} :catch_59

    return-void

    :catch_59
    const-string v0, "preRequest error."

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.AnonymousClass9 (com.huawei.openalliance.ad.inter.HiAd$9)
.class Lcom/huawei/openalliance/ad/inter/HiAd$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/HiAd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$9;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/HiAd$9;->Code:Lcom/huawei/openalliance/ad/inter/HiAd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->I(Lcom/huawei/openalliance/ad/inter/HiAd;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.a (com.huawei.openalliance.ad.inter.HiAd$a)
.class Lcom/huawei/openalliance/ad/inter/HiAd$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/inter/HiAd$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/HiAd$a;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p2

    const/16 v0, 0xc8

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "HiAd"

    if-ne p2, v0, :cond_16

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "success: set install permission in hms, %s"

    invoke-static {v3, p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_16
    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "error: set install permission in hms, %s"

    invoke-static {v3, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.HiAd.b (com.huawei.openalliance.ad.inter.HiAd$b)
.class Lcom/huawei/openalliance/ad/inter/HiAd$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final Code:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$b;->Code:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/HiAd$b;->Code:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/a;->Code(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.a (com.huawei.hms.ads.jsb.a)
.class public Lcom/huawei/hms/ads/jsb/a;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "JsbHelper"

.field private static final V:[B

.field private static Z:Lcom/huawei/hms/ads/jsb/a;


# instance fields
.field private B:Landroid/content/Context;

.field private I:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/download/g;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/jsb/a;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/jsb/a;->I:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/a;->B:Landroid/content/Context;

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jsb/a;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/jsb/a;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/jsb/a;

    move-result-object p0

    return-object p0
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/hms/ads/jsb/a;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/jsb/a;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/jsb/a;->Z:Lcom/huawei/hms/ads/jsb/a;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/jsb/a;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/jsb/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/jsb/a;->Z:Lcom/huawei/hms/ads/jsb/a;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/jsb/a;->Z:Lcom/huawei/hms/ads/jsb/a;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public Code()Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;
    .registers 2

    invoke-static {}, Lcom/huawei/hms/ads/jsb/a$a;->Code()Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    move-result-object v0

    return-object v0
.end method

.method public Code(Lcom/huawei/hms/ads/jsb/JsbConfig;)V
    .registers 6

    sget-object v0, Lcom/huawei/hms/ads/jsb/a;->V:[B

    monitor-enter v0

    if-eqz p1, :cond_49

    :try_start_5
    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/a;->B:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig;->Code()Z

    move-result v2

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->enableUserInfo(Z)V

    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/a;->B:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig;->Z()Z

    move-result v2

    const/4 v3, 0x3

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/IHiAd;->initLog(ZI)V

    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/a;->B:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_38

    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/a;->B:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig;->V()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->initGrs(Ljava/lang/String;)V

    goto :goto_49

    :catchall_36
    move-exception p1

    goto :goto_4b

    :cond_38
    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/a;->B:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig;->V()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig;->I()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->initGrs(Ljava/lang/String;Ljava/lang/String;)V

    :cond_49
    :goto_49
    monitor-exit v0

    return-void

    :goto_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_5 .. :try_end_4c} :catchall_36

    throw p1
.end method

.method public declared-synchronized Code(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/a;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/a;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jsb/a$b;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/a$b;->Code(Lcom/huawei/hms/ads/jsb/a$b;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/a;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_24

    :cond_22
    :goto_22
    monitor-exit p0

    return-void

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_20

    throw p1
.end method

.method public declared-synchronized Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 5

    monitor-enter p0

    if-eqz p2, :cond_1f

    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/a;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/a;->I:Ljava/util/Map;

    new-instance v1, Lcom/huawei/hms/ads/jsb/a$b;

    invoke-direct {v1, p2}, Lcom/huawei/hms/ads/jsb/a$b;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f

    :catchall_1c
    move-exception p1

    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw p1

    :cond_1f
    :goto_1f
    monitor-exit p0

    return-void
.end method

###### Class com.huawei.hms.ads.jsb.a.C0128a (com.huawei.hms.ads.jsb.a$a)
.class Lcom/huawei/hms/ads/jsb/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static Code:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.huawei.openalliance.ad.download.app.PPSAppDownloadManager"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aq;->V(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    sput-object v0, Lcom/huawei/hms/ads/jsb/a$a;->Code:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code()Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/jsb/a$a;->Code:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    return-object v0
.end method

###### Class com.huawei.hms.ads.jsb.a.b (com.huawei.hms.ads.jsb.a$b)
.class Lcom/huawei/hms/ads/jsb/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/download/g;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

.field private V:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/a$b;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz p1, :cond_e

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/g;)V

    :cond_e
    return-void
.end method

.method private Code()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/jsb/a$b;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1, p0}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/g;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/jsb/a$b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/jsb/a$b;->Code()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 2

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/hms/ads/jsb/a$b;->V:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    if-nez p1, :cond_14

    iget-object p1, p0, Lcom/huawei/hms/ads/jsb/a$b;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz p1, :cond_14

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/a$b;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/a$b;->V:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    :cond_14
    return-void
.end method

.method public Code(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 2

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

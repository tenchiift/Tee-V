###### Class com.huawei.openalliance.ad.ppskit.zu (com.huawei.openalliance.ad.ppskit.zu)
.class public final Lcom/huawei/openalliance/ad/ppskit/zu;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "PpsBITracker"

.field private static final b:Ljava/lang/String; = "HMS_API_CALLED"

.field private static final c:Ljava/lang/String; = "thirdpart"

.field private static final d:Ljava/lang/String; = "opendevice"

.field private static final f:I

.field private static final g:Lcom/huawei/openalliance/ad/ppskit/zu;


# instance fields
.field private final e:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zu;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/zu;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/zu;->g:Lcom/huawei/openalliance/ad/ppskit/zu;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/zu;->e:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/zu;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zu;->g:Lcom/huawei/openalliance/ad/ppskit/zu;

    return-object v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/util/LinkedHashMap;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "reportBI error:"

    const-string v1, "PpsBITracker"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zu;->b()Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_21

    :cond_b
    :try_start_b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/zu;->e:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/zu$a;

    invoke-direct {v3, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/zu$a;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_15} :catch_18
    .catchall {:try_start_b .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception p1

    goto :goto_1a

    :catch_18
    move-exception p1

    goto :goto_1e

    :goto_1a
    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_21

    :goto_1e
    invoke-static {p1, v0, v1}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_21
    return-void
.end method

.method public static synthetic a(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/zu;->b(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static b()Z
    .registers 1

    const-string v0, "com.huawei.hianalytics.process.HiAnalyticsInstance"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "com.huawei.hms.analytics.Tracker"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private static b(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "user_experience_involved"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_c

    goto :goto_25

    :catch_c
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isUserExperienceOpen()  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "PpsBITracker"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_25
    const/4 v1, 0x1

    if-ne p0, v1, :cond_29

    const/4 v0, 0x1

    :cond_29
    return v0
.end method

.method private d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const-string v0, "reportEventTrack error:"

    const-string v1, "PpsBITracker"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zu;->b()Z

    move-result v2

    if-nez v2, :cond_b

    goto :goto_21

    :cond_b
    :try_start_b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/zu;->e:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/zu$b;

    invoke-direct {v3, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/zu$b;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_15} :catch_18
    .catchall {:try_start_b .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception p1

    goto :goto_1a

    :catch_18
    move-exception p1

    goto :goto_1e

    :goto_1a
    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_21

    :goto_1e
    invoke-static {p1, v0, v1}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_21
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "old"

    invoke-virtual {v0, v1, p2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "new"

    invoke-virtual {v0, p2, p3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "HMS_OPEN_DEVICE_CLICK_OAID_RESET"

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/zu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "oaid"

    invoke-virtual {v0, v1, p2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "track_limit"

    invoke-virtual {v0, p2, p3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "HMS_OPEN_DEVICE_CLICK_OAID_TRACK_LIMIT"

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/zu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const-string v0, "PpsBITracker"

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "appid"

    const-string v3, "thirdpart"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "appname"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "service"

    const-string v2, "opendevice"

    invoke-virtual {v1, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "apiname"

    invoke-virtual {v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "HMS_API_CALLED"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/zu;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_28
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_28} :catch_30
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_28} :catch_29

    return-void

    :catch_29
    move-exception p1

    const-string p2, "trackReport "

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_35

    :catch_30
    const-string p1, "trackReport JSONException"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_35
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.zu.a (com.huawei.openalliance.ad.ppskit.zu$a)
.class Lcom/huawei/openalliance/ad/ppskit/zu$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private final b:Ljava/lang/String;

.field private final c:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/LinkedHashMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zu$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/zu$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/zu$a;->c:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/zu$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/zu;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string v0, "OpenDevice onReport BI"

    const-string v1, "PpsBITracker"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/hms/analytics/Tracker;->getInstance()Lcom/huawei/hms/analytics/Tracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/analytics/Tracker;->getAnalyticsInstance()Lcom/huawei/hianalytics/process/HiAnalyticsInstance;

    move-result-object v0

    if-nez v0, :cond_1f

    const-string v0, "instance is null return."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/zu$a;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/zu$a;->c:Ljava/util/LinkedHashMap;

    invoke-interface {v0, v1, v2}, Lcom/huawei/hianalytics/process/HiAnalyticsInstance;->onEvent(Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/hianalytics/process/HiAnalyticsInstance;->onReport(I)V

    :cond_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.zu.b (com.huawei.openalliance.ad.ppskit.zu$b)
.class Lcom/huawei/openalliance/ad/ppskit/zu$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Ljava/lang/String;

.field private final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zu$b;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/zu$b;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/zu$b;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "PpsBITracker"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/zu$b;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/zu;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string v1, "OpenDevice reportEventTrack"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/hms/analytics/Tracker;->getInstance()Lcom/huawei/hms/analytics/Tracker;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/analytics/Tracker;->getAnalyticsInstance()Lcom/huawei/hianalytics/process/HiAnalyticsInstance;

    move-result-object v1

    if-nez v1, :cond_21

    const-string v1, "instance is null return."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_1f
    move-exception v1

    goto :goto_2b

    :cond_21
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/zu$b;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/zu$b;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/zu$b;->c:Ljava/lang/String;

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/hianalytics/process/HiAnalyticsInstance;->onEvent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_2 .. :try_end_2a} :catchall_1f

    :cond_2a
    return-void

    :goto_2b
    const-string v2, "ReportETRunnable "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

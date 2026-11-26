###### Class com.huawei.openalliance.ad.ppskit.wm (com.huawei.openalliance.ad.ppskit.wm)
.class public Lcom/huawei/openalliance/ad/ppskit/wm;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "UserDetectionManager"

.field private static final b:Ljava/lang/String; = "user_detect_"

.field private static final c:Ljava/lang/String; = "riskToken"

.field private static final d:I = 0x1

.field private static e:Lcom/huawei/openalliance/ad/ppskit/wm;

.field private static final f:[B

.field private static final g:[B


# instance fields
.field private h:Lcom/huawei/openalliance/ad/ppskit/jw;

.field private i:Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

.field private j:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private k:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/wm;->f:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/wm;->g:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->k:Landroid/content/Context;

    new-instance v0, Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    invoke-direct {v0}, Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->i:Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->h:Lcom/huawei/openalliance/ad/ppskit/jw;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->j:Ljava/util/Map;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/wm;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->k:Landroid/content/Context;

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/wm;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/wm;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/wm;->e:Lcom/huawei/openalliance/ad/ppskit/wm;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/wm;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/wm;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/wm;->e:Lcom/huawei/openalliance/ad/ppskit/wm;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/wm;->e:Lcom/huawei/openalliance/ad/ppskit/wm;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/wm;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wm;->c(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wm$3;

    invoke-direct {v0, p0, p3, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/wm$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/wm;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wm$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wm$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/wm;Ljava/lang/String;)V

    invoke-static {v0, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/wm;)Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->i:Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    return-object p0
.end method

.method private c(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "UserDetectionManager"

    const-string v2, "releaseAntiFraud: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->j:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->h:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->h(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->i:Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;->releaseAntiFraud(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->h:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->ah()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    :cond_d
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v3, "UserDetectionManager"

    const-string v4, "releaseAntiFraud: %s"

    invoke-static {v3, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->i:Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    invoke-virtual {v2, v1}, Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;->releaseAntiFraud(Ljava/lang/String;)V

    goto :goto_11

    :cond_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->h:Lcom/huawei/openalliance/ad/ppskit/jw;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->g(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 11

    const-string v0, "user_detect_"

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_19

    :cond_9
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->k:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bw(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_1a

    :goto_19
    return-void

    :cond_1a
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/wm;->g:[B

    monitor-enter v1

    :try_start_1d
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->j:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->j:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_41

    :catchall_2e
    move-exception p1

    goto :goto_86

    :cond_30
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->j:Ljava/util/Map;

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_41
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->h:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->ah()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_52

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_52
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->h:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/jw;->ag()J

    move-result-wide v3

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_64

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/String;)V

    goto :goto_82

    :goto_62
    monitor-exit v1

    return-void

    :cond_64
    const-string v5, "UserDetectionManager"

    const-string v6, "initAntiFraud, pkg: %s"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object p1, v7, v8

    invoke-static {v5, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->h:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->g(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->i:Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    invoke-virtual {v2, p1}, Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;->initAntiFraud(Ljava/lang/String;)V

    :goto_82
    invoke-direct {p0, p1, v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_62

    :goto_86
    monitor-exit v1
    :try_end_87
    .catchall {:try_start_1d .. :try_end_87} :catchall_2e

    throw p1
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm;->k:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bw(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_16

    const/4 p1, 0x0

    return-object p1

    :cond_16
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;-><init>()V

    new-instance v5, Ljava/util/concurrent/CountDownLatch;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/wm$2;

    invoke-direct {v7, p0, p1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/wm$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/wm;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;Ljava/util/concurrent/CountDownLatch;)V

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v2, v3, v7}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    const-string v3, "UserDetectionManager"

    if-nez v2, :cond_38

    const-string v2, "CountDownLatch returns false"

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v0

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v2, v5

    aput-object v1, v2, v6

    const-string v0, "getRiskToken duration: %s ms, riskToken: %s"

    invoke-static {v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5c
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;->a()I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.wm.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.wm$1)
.class Lcom/huawei/openalliance/ad/ppskit/wm$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/wm;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/wm;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$1;->b:Lcom/huawei/openalliance/ad/ppskit/wm;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm$1;->b:Lcom/huawei/openalliance/ad/ppskit/wm;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$1;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Lcom/huawei/openalliance/ad/ppskit/wm;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.wm.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.wm$2)
.class Lcom/huawei/openalliance/ad/ppskit/wm$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;

.field final synthetic c:Ljava/util/concurrent/CountDownLatch;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/wm;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/wm;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;Ljava/util/concurrent/CountDownLatch;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->d:Lcom/huawei/openalliance/ad/ppskit/wm;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->c:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->d:Lcom/huawei/openalliance/ad/ppskit/wm;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wm;->b(Lcom/huawei/openalliance/ad/ppskit/wm;)Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->d:Lcom/huawei/openalliance/ad/ppskit/wm;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Lcom/huawei/openalliance/ad/ppskit/wm;)Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/wm$2;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;->getRiskTokenCache(Ljava/lang/String;Landroid/content/Context;Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerCallback;)V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "UserDetectionManager"

    const-string v2, "getRiskToken encounter exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.wm.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.wm$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/wm$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/wm$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/wm$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/wm$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(ILcom/huawei/hms/support/api/entity/safetydetect/userdetect/UserDetectInnerResponse;)V
    .registers 6

    if-nez p1, :cond_1e

    if-eqz p2, :cond_1e

    :try_start_4
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p2}, Lcom/huawei/hms/support/api/entity/safetydetect/userdetect/UserDetectInnerResponse;->getRiskToken()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "riskToken"

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/wm$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/wm$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;->a(Ljava/lang/String;)V

    goto :goto_1e

    :catchall_1c
    move-exception p1

    goto :goto_2d

    :cond_1e
    :goto_1e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/wm$2;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/wm$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;->a(I)V
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_1c

    :goto_25
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/wm$2;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/wm$2;->c:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :goto_2d
    :try_start_2d
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/wm$2;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/wm$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;

    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RiskToken;->a(I)V

    const-string p2, "UserDetectionManager"

    const-string v0, "getRiskToken encounter exception: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4a
    .catchall {:try_start_2d .. :try_end_4a} :catchall_4b

    goto :goto_25

    :catchall_4b
    move-exception p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/wm$2;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/wm$2;->c:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.wm.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.wm$3)
.class Lcom/huawei/openalliance/ad/ppskit/wm$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/wm;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/wm;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->d:Lcom/huawei/openalliance/ad/ppskit/wm;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->a:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->a:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->b:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    if-nez v0, :cond_d

    const/4 v0, -0x2

    :cond_d
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->d:Lcom/huawei/openalliance/ad/ppskit/wm;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Lcom/huawei/openalliance/ad/ppskit/wm;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wm$3;->c:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;->b(Ljava/lang/String;I)V

    return-void
.end method

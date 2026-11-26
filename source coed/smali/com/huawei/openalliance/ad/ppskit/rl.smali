###### Class com.huawei.openalliance.ad.ppskit.rl (com.huawei.openalliance.ad.ppskit.rl)
.class public Lcom/huawei/openalliance/ad/ppskit/rl;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "TvSplashManager"

.field private static final b:[B

.field private static c:Lcom/huawei/openalliance/ad/ppskit/rl;


# instance fields
.field private d:Landroid/content/Context;

.field private e:Lcom/huawei/openalliance/ad/ppskit/jw;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/rl;->b:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/rl;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/rl;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->ax()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "TvSplashManager"

    const/4 v3, 0x0

    if-nez v1, :cond_8e

    const-string v1, "NULL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_8e

    :cond_18
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    invoke-direct {v0, v5, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :try_start_2c
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lha/q;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v5

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v4

    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->h(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v4

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v4, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->b(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v0

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->b(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v0

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->c(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v0

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->d(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->c(Ljava/lang/String;)V

    if-eqz v5, :cond_7c

    iget-object p1, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object p1

    iget-object v0, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    :cond_7c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->e(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;
    :try_end_83
    .catch Lha/r; {:try_start_2c .. :try_end_83} :catch_84

    goto :goto_89

    :catch_84
    const-string p1, "get oaid exception"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_89
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->n()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object p1

    return-object p1

    :cond_8e
    :goto_8e
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "current pkg has no slotId: %s"

    invoke-static {v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/rl;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rl;->b:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rl;->c:Lcom/huawei/openalliance/ad/ppskit/rl;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/rl;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/rl;->c:Lcom/huawei/openalliance/ad/ppskit/rl;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/rl;->c:Lcom/huawei/openalliance/ad/ppskit/rl;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 9

    const-string v0, "startCache"

    const-string v1, "TvSplashManager"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/constant/fs;->J:Landroid/net/Uri;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_16} :catch_1e
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    const-string v2, "startCache "

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_23

    :catch_1e
    const-string v0, "startCache IllegalArgumentException"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_23
    return-void
.end method

.method public b()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/rl$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/rl;)V

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->aC()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rl;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->q(Ljava/lang/String;)V

    :cond_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.rl.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.rl$1)
.class Lcom/huawei/openalliance/ad/ppskit/rl$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/rl;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/rl;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Lcom/huawei/openalliance/ad/ppskit/rl;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/rk;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/rk;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/rk;->b()Z

    move-result v1

    const-string v2, "TvSplashManager"

    if-eqz v1, :cond_1a

    const-string v1, "already installed mgt apk, not request ad"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1a
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->ae()Z

    move-result v1

    if-nez v1, :cond_2c

    const-string v1, "wisSplash disabled, not request ad"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v3

    const-string v1, "yyyy-MM-dd"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v5

    invoke-interface {v5}, Lcom/huawei/openalliance/ad/ppskit/jw;->ay()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v6

    invoke-interface {v6}, Lcom/huawei/openalliance/ad/ppskit/jw;->aA()I

    move-result v6

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v7, 0x0

    if-nez v5, :cond_53

    const/4 v6, 0x0

    goto :goto_69

    :cond_53
    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v5

    invoke-interface {v5}, Lcom/huawei/openalliance/ad/ppskit/jw;->au()I

    move-result v5

    if-lt v6, v5, :cond_69

    const-string v3, "cache ad time too many times for:"

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_69
    :goto_69
    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v5

    invoke-interface {v5}, Lcom/huawei/openalliance/ad/ppskit/jw;->aw()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7f

    const-string v1, "current pkg is null"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_7f
    const-string v5, "startCacheTvSplash"

    invoke-static {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v5, v9}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Lcom/huawei/openalliance/ad/ppskit/rl;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object v11

    if-nez v11, :cond_92

    const-string v1, "adSlotParam is null, not request ad"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_92
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Lcom/huawei/openalliance/ad/ppskit/rl;)Landroid/content/Context;

    move-result-object v2

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Lcom/huawei/openalliance/ad/ppskit/rl;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_ba

    iget-object v5, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v11, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Ljava/lang/String;)V

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v11, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Z)V

    :cond_ba
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Lcom/huawei/openalliance/ad/ppskit/rl;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->y(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v11, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k(Ljava/lang/Integer;)V

    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/sx;

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Lcom/huawei/openalliance/ad/ppskit/rl;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v8, v2}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    const-string v2, "3.4.66.300"

    invoke-virtual {v8, v2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    const/16 v5, 0x10

    invoke-virtual {v8, v9, v11, v5}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v10

    new-instance v12, Lcom/huawei/openalliance/ad/ppskit/ek$a;

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/rl;->a(Lcom/huawei/openalliance/ad/ppskit/rl;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v13

    invoke-direct {v12, v5, v2, v13, v7}, Lcom/huawei/openalliance/ad/ppskit/ek$a;-><init>(Landroid/content/Context;Ljava/lang/String;IZ)V

    const/4 v13, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v8 .. v16}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/vl;Lcom/huawei/openalliance/ad/ppskit/ux;JZ)V

    if-eqz v10, :cond_11d

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result v2

    const/16 v5, 0xc8

    if-ne v2, v5, :cond_11d

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    invoke-interface {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/jw;->m(J)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->p(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/rl$1;->a:Lcom/huawei/openalliance/ad/ppskit/rl;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/rl;->b(Lcom/huawei/openalliance/ad/ppskit/rl;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    add-int/lit8 v6, v6, 0x1

    invoke-interface {v1, v6}, Lcom/huawei/openalliance/ad/ppskit/jw;->b(I)V

    :cond_11d
    return-void
.end method

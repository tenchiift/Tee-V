###### Class com.huawei.openalliance.ad.ppskit.ht (com.huawei.openalliance.ad.ppskit.ht)
.class public Lcom/huawei/openalliance/ad/ppskit/ht;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AppTrackWhitePkgListChecker"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private b(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const-string p1, "com.huawei.wisdomscreen"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private c(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->aU()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "AppTrackWhitePkgListChecker"

    if-eqz v1, :cond_17

    const-string p1, "server white list is null"

    :goto_13
    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_17
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v4, Ljava/util/List;

    aput-object v4, v1, v2

    const-class v4, Ljava/util/Map;

    invoke-static {v0, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const-string p1, "server white list toObjectException"

    goto :goto_13

    :cond_2f
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const-string p1, "server white list is empty"

    goto :goto_13

    :cond_3e
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ht;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ht;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    aput-object v0, v2, v1

    const-string p2, "AppTrackWhitePkgListChecker"

    const-string v0, "check %s, result:%s"

    invoke-static {p2, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p1
.end method

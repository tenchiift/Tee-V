###### Class com.huawei.openalliance.ad.ppskit.da (com.huawei.openalliance.ad.ppskit.da)
.class public Lcom/huawei/openalliance/ad/ppskit/da;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field public static final b:I = 0x1

.field private static final c:Ljava/lang/String; = "CmdQueryCacheSplashAd"

.field private static final d:I = 0x21


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "queryCacheSplashAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 13

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v3

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v6

    move-object v1, p2

    move-wide v4, p3

    invoke-interface/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;Ljava/lang/String;IJI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJLjava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IJ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;"
        }
    .end annotation

    const-string v0, "query CachedContentV3"

    const-string v1, "CmdQueryCacheSplashAd"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object v2

    invoke-interface {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(Ljava/lang/String;)V

    const/4 v8, -0x1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-wide v6, p5

    invoke-interface/range {v2 .. v8}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;IJI)Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p4

    const/4 p5, 0x0

    if-eqz p4, :cond_1f

    return-object p5

    :cond_1f
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_23
    :goto_23
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_4a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p4, :cond_47

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p6

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, p7

    invoke-interface {p6, p3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/ko;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result p6

    if-nez p6, :cond_23

    const-string p1, "v3 content got"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p4

    :cond_47
    move-object/from16 v2, p7

    goto :goto_23

    :cond_4a
    return-object p5
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "call from "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v8, "CmdQueryCacheSplashAd"

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ho;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ho;-><init>(Landroid/content/Context;)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/hq;

    invoke-direct {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/hq;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/hp;->a(Lcom/huawei/openalliance/ad/ppskit/hp;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->k(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v3, v5, :cond_2a

    const/4 v3, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v3, 0x0

    :goto_2b
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v6, v7, v4

    const-string v6, "readScreenOn: %s"

    invoke-static {v8, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/ho;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v6, 0x0

    if-nez v0, :cond_bb

    if-nez v3, :cond_bb

    const-string v0, "query cached content"

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    new-array v3, v4, [Ljava/lang/Class;

    invoke-static {p4, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v0

    if-eq v0, v5, :cond_62

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v0

    const/16 v3, 0x12

    if-eq v0, v3, :cond_62

    invoke-virtual {v9, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->e(I)V

    :cond_62
    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_6e

    const-string v0, "query cached content, callerSdkVersion is wrong, please check it!"

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v6

    :cond_6e
    const/16 v3, 0x21

    if-ge v0, v3, :cond_75

    invoke-virtual {v9, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(I)V

    :cond_75
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->v(Ljava/lang/String;)J

    move-result-wide v5

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v4

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->R()Ljava/util/Map;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/da;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IJLjava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v7

    move-wide v3, v5

    if-nez v7, :cond_a2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/da;->a(Landroid/content/Context;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v7

    :cond_a2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "content record "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v7}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v6

    :cond_bb
    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

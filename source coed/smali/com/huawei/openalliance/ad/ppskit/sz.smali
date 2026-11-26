###### Class com.huawei.openalliance.ad.ppskit.sz (com.huawei.openalliance.ad.ppskit.sz)
.class public Lcom/huawei/openalliance/ad/ppskit/sz;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/uz;


# static fields
.field private static final a:Ljava/lang/String; = "AppDataCollectionProcessor"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private c:Lcom/huawei/openalliance/ad/ppskit/kd;

.field private d:Landroid/content/Context;

.field private e:Lcom/huawei/openalliance/ad/ppskit/kc;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->b:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/v;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kc;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->e:Lcom/huawei/openalliance/ad/ppskit/kc;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kd;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->c:Lcom/huawei/openalliance/ad/ppskit/kd;

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;
    .registers 10

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->g()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_11

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    :cond_11
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->i()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->a(Ljava/lang/Long;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->b(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->c(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->v(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->G(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->f(Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/sz;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/sz;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->n(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->r(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->f(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_6f

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    if-eqz p1, :cond_6f

    iget-object p2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->t(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->s(Ljava/lang/String;)V

    :cond_6f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->Q(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->G(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->R(Ljava/lang/String;)V

    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->O(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;->b()Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, "0"

    goto :goto_22

    :cond_20
    const-string v0, "1"

    :goto_22
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->P(Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_20

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->g(Ljava/lang/String;)V

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->b(Ljava/lang/Integer;)V

    :cond_20
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    const/4 v0, 0x0

    const-string v1, "AppDataCollectionProcessor"

    if-eqz p1, :cond_f

    const-string p1, "insApps empty"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_f
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    const/4 p1, 0x1

    aput-object p3, v2, p1

    const-string p3, "insApps size:%s, eventType:%s"

    invoke-static {v1, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->c:Lcom/huawei/openalliance/ad/ppskit/kd;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p3, p2, v3}, Lcom/huawei/openalliance/ad/ppskit/kd;->a(Ljava/util/List;Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;

    move-result-object p2

    if-eqz p2, :cond_c4

    const/16 p3, 0xc8

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->b()I

    move-result v3

    if-ne p3, v3, :cond_c4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->e()Ljava/util/List;

    move-result-object p3

    if-eqz p3, :cond_c4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->f()Ljava/lang/Integer;

    move-result-object p3

    if-eqz p3, :cond_c4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->e()Ljava/util/List;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p3

    if-nez p3, :cond_85

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->e()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5c

    :cond_6c
    const-string v0, ","

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->e:Lcom/huawei/openalliance/ad/ppskit/kc;

    invoke-interface {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/kc;->c(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->d:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->h()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->b(Ljava/util/List;)V

    goto :goto_8c

    :cond_85
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->e:Lcom/huawei/openalliance/ad/ppskit/kc;

    const-string v0, ""

    invoke-interface {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/kc;->c(Ljava/lang/String;)V

    :goto_8c
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->f()Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a8

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->e:Lcom/huawei/openalliance/ad/ppskit/kc;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/kc;->d(Ljava/lang/String;)V

    goto :goto_ad

    :cond_a8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->e:Lcom/huawei/openalliance/ad/ppskit/kc;

    invoke-interface {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/kc;->d(Ljava/lang/String;)V

    :goto_ad
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->e:Lcom/huawei/openalliance/ad/ppskit/kc;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->a()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kc;->a(Ljava/lang/Integer;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->e:Lcom/huawei/openalliance/ad/ppskit/kc;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->g()Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/kc;->b(Ljava/lang/Integer;)V

    return p1

    :cond_c4
    if-eqz p2, :cond_d4

    const/16 p3, 0xce

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;->b()I

    move-result p2

    if-ne p3, p2, :cond_d4

    const-string p2, "report same insApps data collection"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    :cond_d4
    const-string p1, "report insApps data collection failed"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public a(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;J)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollectInfo;",
            ">;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "J)Z"
        }
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p6

    const/4 p7, 0x0

    const-string v0, "AppDataCollectionProcessor"

    if-eqz p6, :cond_f

    const-string p1, "apinfos empty"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return p7

    :cond_f
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p6

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p6, v1, p7

    const/4 p6, 0x1

    aput-object p5, v1, p6

    const-string v2, "appInfos size:%s, eventType:%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/sz;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;

    move-result-object p5

    if-eqz p4, :cond_30

    const-string p4, "All"

    :goto_2c
    invoke-virtual {p5, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->i(Ljava/lang/String;)V

    goto :goto_33

    :cond_30
    const-string p4, "Inc"

    goto :goto_2c

    :goto_33
    invoke-virtual {p5, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->a(Ljava/util/List;)V

    invoke-virtual {p5, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->N(Ljava/lang/String;)V

    new-instance p2, Ljava/security/SecureRandom;

    invoke-direct {p2}, Ljava/security/SecureRandom;-><init>()V

    const p3, 0x7fffffff

    invoke-virtual {p2, p3}, Ljava/util/Random;->nextInt(I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;->a(Ljava/lang/String;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sz;->b:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {p3, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kg;->b(Ljava/lang/String;Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;

    move-result-object p1

    if-eqz p1, :cond_69

    const/16 p2, 0xc8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;->a()I

    move-result p1

    if-ne p2, p1, :cond_69

    return p6

    :cond_69
    const-string p1, "report app data collection failed"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return p7
.end method

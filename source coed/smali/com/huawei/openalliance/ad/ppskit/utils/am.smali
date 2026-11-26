###### Class com.huawei.openalliance.ad.ppskit.utils.am (com.huawei.openalliance.ad.ppskit.utils.am)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/am;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x1

.field private static final b:Ljava/lang/String; = "ExSplashUtil"

.field private static final c:I = 0x1

.field private static final d:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            ">;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/am;->d(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_62

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/al;->c(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    const-string v2, "ExSplashUtil"

    if-eqz v1, :cond_19

    const-string p0, "exsplash list is null"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_22
    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v3

    invoke-interface {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ad(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "splash mode is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " for "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    if-eq v4, v3, :cond_58

    const/4 v4, 0x4

    if-eq v4, v3, :cond_58

    const/4 v4, 0x5

    if-ne v4, v3, :cond_22

    :cond_58
    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/am;->e(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object v3

    if-eqz v3, :cond_22

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :cond_62
    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V
    .registers 7

    if-eqz p2, :cond_53

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_53

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_53

    :cond_f
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object p0, v1, v2

    const-string v2, "ExSplashUtil"

    const-string v3, "notify %s to %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->aq()Ljava/lang/String;

    move-result-object v2

    const-string v3, "exsplash_unique_id"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    const-string v1, "com.huawei.hms.ads.EXSPLASH_DISMISS"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_48

    const/4 p1, 0x3

    invoke-interface {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->i(Ljava/lang/String;I)V

    return-void

    :cond_48
    const-string v1, "com.huawei.hms.ads.EXSPLASH_AD_LOADED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_53

    invoke-interface {p2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->i(Ljava/lang/String;I)V

    :cond_53
    :goto_53
    return-void
.end method

.method private static a(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->k(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_8

    return v0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Z
    .registers 12

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/am;->a(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "ExSplashUtil"

    if-eqz v1, :cond_12

    const-string p0, "enable screen read, isAvailable call false"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_12
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v1

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->c(I)V

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->d(I)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v6

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;

    move-object v7, p0

    move-object v5, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/kl;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/handlers/m;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)V

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "isAvailable "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aa(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v0, 0x0

    :goto_18
    if-ge v0, p1, :cond_27

    aget-object v2, p0, v0

    invoke-virtual {p2, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24

    const/4 p0, 0x1

    return p0

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_27
    return v1
.end method

.method public static synthetic b(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/am;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const/4 v2, 0x1

    aput-object p2, v0, v2

    const-string v3, "ExSplashUtil"

    const-string v4, "needBlock appPkgName %s, sourcePkg %s"

    invoke-static {v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aA(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_26

    return v1

    :cond_26
    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    if-lez p1, :cond_39

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    :cond_39
    return v1
.end method

.method private static c(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ho;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ho;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/hq;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/hq;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/hp;->a(Lcom/huawei/openalliance/ad/ppskit/hp;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ho;->a(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static d(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->ab()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cache exsplash mode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ExSplashUtil"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_34

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2a

    const/4 v1, 0x3

    if-eq v0, v1, :cond_29

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/al;->d(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_29
    return v2

    :cond_2a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->E(Ljava/lang/String;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    :cond_34
    const/4 p0, 0x0

    return p0
.end method

.method private static e(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;
    .registers 14

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->R(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    const-string v5, "ExSplashUtil"

    if-eqz v3, :cond_28

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "there is no adid for "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v4

    :cond_28
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;-><init>()V

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    invoke-direct {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v7

    invoke-interface {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ah(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    invoke-interface {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->an(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-interface {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->az(Ljava/lang/String;)Z

    move-result v9

    const/4 v10, -0x1

    if-eq v10, v8, :cond_6e

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/constant/au;->b:Lcom/huawei/openalliance/ad/ppskit/constant/au;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/constant/au;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sget-object v10, Lcom/huawei/openalliance/ad/ppskit/constant/au;->a:Lcom/huawei/openalliance/ad/ppskit/constant/au;

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/constant/au;->a()I

    move-result v11

    if-ne v11, v8, :cond_6e

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/constant/au;->a()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_6e
    invoke-virtual {v6, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->c(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    const/4 v4, 0x0

    if-eqz v9, :cond_78

    invoke-virtual {v6, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->b(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    goto :goto_7f

    :cond_78
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->b(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;

    :goto_7f
    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    invoke-direct {v8, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->h(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    const/4 v9, 0x4

    invoke-virtual {v3, v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->b(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    invoke-virtual {v3, v8}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v3, v8}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->c(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v3, v8}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->d(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions$Builder;->a()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(Z)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->c(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/jw;->Q()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-interface {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ae(Ljava/lang/String;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v3, v11, v4

    aput-object v10, v11, v0

    const-string v3, "linkedSupport %s, linkedEnable %s"

    invoke-static {v5, v3, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-ne v6, v0, :cond_de

    if-eqz v8, :cond_de

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->e(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    :cond_de
    invoke-interface {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ai(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v9, :cond_f0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aj(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    goto :goto_f3

    :cond_f0
    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->a(I)Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;

    :goto_f3
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam$Builder;->n()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object p0

    return-object p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.am.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.am$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/am$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/kl;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/handlers/m;

.field final synthetic d:Landroid/content/Context;

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/kl;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/handlers/m;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->a:Lcom/huawei/openalliance/ad/ppskit/kl;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->d:Landroid/content/Context;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->a:Lcom/huawei/openalliance/ad/ppskit/kl;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->b:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ad(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->a:Lcom/huawei/openalliance/ad/ppskit/kl;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->b:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->L(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "isAvailable mode: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " sloganShowTime: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ExSplashUtil"

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    if-ne v3, v0, :cond_7a

    const-wide/16 v5, 0x0

    cmp-long v0, v5, v1

    if-nez v0, :cond_7a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/am;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_72

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->c:Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->a:Lcom/huawei/openalliance/ad/ppskit/kl;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->b:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->v(Ljava/lang/String;)J

    move-result-wide v9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v11

    invoke-virtual/range {v5 .. v11}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Ljava/lang/String;Ljava/lang/String;IJI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-nez v0, :cond_7a

    :cond_72
    const-string v0, "isAvailable call false"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0

    :cond_7a
    const-string v0, "isAvailable call true"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/am$1;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

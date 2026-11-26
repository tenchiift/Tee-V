###### Class com.huawei.openalliance.ad.download.app.PPSAppDownloadManager (com.huawei.openalliance.ad.download.app.PPSAppDownloadManager)
.class public Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;


# instance fields
.field private final B:Lcom/huawei/hms/ads/dn;

.field private C:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field Code:Lcom/huawei/openalliance/ad/download/app/g;

.field private F:Ljava/lang/Integer;

.field private L:Ljava/lang/String;

.field private S:I

.field private a:Z


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/dm;

    invoke-direct {v0}, Lcom/huawei/hms/ads/dm;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->B:Lcom/huawei/hms/ads/dn;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    const/4 v0, 0x2

    iput v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->S:I

    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->F:Ljava/lang/Integer;

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/d;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 5

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code(Z)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_52

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->n()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Z(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    if-eqz p1, :cond_52

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->v()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->B(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->D(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(I)V

    :cond_52
    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->F:Ljava/lang/Integer;

    return-object p0
.end method

.method private Code(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_26

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_19

    return-object v1

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_26
    :goto_26
    return-object v1
.end method

.method private Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Ljava/lang/String;)V
    .registers 12

    if-eqz p2, :cond_18

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result p3

    if-eqz p3, :cond_c

    const-string p3, "appminimarket"

    :goto_a
    move-object v4, p3

    goto :goto_f

    :cond_c
    const-string p3, "download"

    goto :goto_a

    :goto_f
    const/4 v3, 0x0

    const/4 v5, 0x6

    const/4 v2, 0x0

    move-object v0, p1

    move-object v1, p2

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILjava/lang/String;)V

    :cond_18
    return-void
.end method

.method private Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 11

    if-eqz p2, :cond_d

    const-string v4, "app"

    const/4 v5, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p1

    move-object v1, p2

    move-object v6, p3

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILjava/lang/String;)V

    :cond_d
    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    if-nez p1, :cond_a

    const-string p0, "PPSAppDownloadManager"

    const-string p1, "appInfo is empty."

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$2;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$2;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    new-instance p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$3;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$3;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 6

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->J()Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    move-result-object v0

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getData()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->S(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->f()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    if-eqz v1, :cond_28

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getData()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->q(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r(Ljava/lang/String;)V

    :cond_28
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    if-eqz v0, :cond_61

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_43

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Z(Ljava/lang/String;)V

    :cond_43
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_54

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->a(Ljava/lang/String;)V

    :cond_54
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v1

    if-ltz v1, :cond_61

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(I)V

    :cond_61
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->F:Ljava/lang/Integer;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Code(Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->F:Ljava/lang/Integer;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->V(Ljava/lang/Integer;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->S:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/Integer;)V

    return-void
.end method

.method private Code(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_37

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_37

    :cond_d
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string v1, "PPSAppDownloadManager"

    const-string v2, "update uniqueIdMap, pkg: %s, uniqueId: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Landroid/util/Pair;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v0, p2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$5;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$5;-><init>(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_37
    :goto_37
    return-void
.end method

.method private Code()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->F:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xe

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->u()Z

    move-result p1

    return p1
.end method

.method private D(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->F:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xe

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    return v2

    :cond_c
    if-eqz p1, :cond_40

    if-nez p2, :cond_11

    goto :goto_40

    :cond_11
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    if-nez v0, :cond_18

    return v2

    :cond_18
    const-string v1, "21"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Q()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    instance-of v0, p2, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_30

    move-object v0, p2

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ak()Ljava/util/Map;

    move-result-object v0

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    new-instance v1, Lcom/huawei/openalliance/ad/uriaction/j;

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    const/4 v2, 0x1

    invoke-direct {v1, p1, p2, v2, v0}, Lcom/huawei/openalliance/ad/uriaction/j;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/util/Map;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/uriaction/j;->Code()Z

    move-result p1

    return p1

    :cond_40
    :goto_40
    return v2
.end method

.method private I(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z
    .registers 8

    const/4 v0, 0x0

    const-string v1, "PPSAppDownloadManager"

    if-nez p1, :cond_b

    const-string p1, " download app info is empty"

    :goto_7
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    const-string p1, "app packageName is empty"

    goto :goto_7

    :cond_18
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v2

    if-nez v2, :cond_41

    invoke-static {p1}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v2

    if-nez v2, :cond_41

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Z()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3e

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Z(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v2

    if-nez v2, :cond_3e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-gtz p1, :cond_41

    :cond_3e
    const-string p1, " download app info is invalid"

    goto :goto_7

    :cond_41
    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    if-nez p1, :cond_48

    const-string p1, " download manager is not init"

    goto :goto_7

    :cond_48
    const/4 p1, 0x1

    return p1
.end method

.method private I(Lcom/huawei/openalliance/ad/inter/data/d;)Z
    .registers 3

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_b

    instance-of p1, p1, Lcom/huawei/openalliance/ad/inter/data/t;

    if-eqz p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x0

    return p1

    :cond_b
    :goto_b
    const/4 p1, 0x1

    return p1
.end method

.method private L(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I
    .registers 8

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "PPSAppDownloadManager"

    if-eqz v0, :cond_f

    const-string p1, "do app click action."

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_f
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v3

    if-nez v3, :cond_53

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/d;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v3

    if-nez v3, :cond_28

    const-string p1, "failed when create task"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_28
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v2, v4}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    invoke-direct {p0, p2, v3}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code()Z

    move-result v2

    if-nez v2, :cond_4d

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/d;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1, p2, v0, v2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Ljava/lang/String;)V

    :cond_4d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    goto :goto_5e

    :cond_53
    invoke-direct {p0, p2, v3}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-direct {p0, p2, v3}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/download/app/g;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    :goto_5e
    return v1
.end method

.method private V()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_62

    :cond_9
    const-string v0, "clean invalid uniqueId"

    const-string v1, "PPSAppDownloadManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_19

    goto :goto_62

    :cond_19
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1d
    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_62

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_1d

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1d

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v3, :cond_3c

    goto :goto_1d

    :cond_3c
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Pair;

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x5265c00

    cmp-long v7, v3, v5

    if-lez v7, :cond_1d

    iget-object v3, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->C:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5f
    .catchall {:try_start_10 .. :try_end_5f} :catchall_60

    goto :goto_1d

    :catchall_60
    move-exception v0

    goto :goto_63

    :cond_62
    :goto_62
    return-void

    :goto_63
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "clear uniqueIdMap ex: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private V(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/d;)V
    .registers 8

    const/4 v0, 0x6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz p2, :cond_12

    instance-of v1, p2, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz v1, :cond_12

    check-cast p2, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    const/4 p1, 0x1

    invoke-virtual {p2, v0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/lang/Integer;Z)V

    return-void

    :cond_12
    if-eqz p3, :cond_71

    instance-of p2, p3, Lcom/huawei/openalliance/ad/inter/data/t;

    if-eqz p2, :cond_24

    move-object p2, p3

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/t;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/t;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object p2

    goto :goto_25

    :cond_24
    const/4 p2, 0x0

    :goto_25
    if-eqz p2, :cond_30

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->L:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_71

    :cond_30
    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->L:Ljava/lang/String;

    new-instance p2, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {p2}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object v1

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/inter/data/d;->s()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object v1

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/inter/data/d;->t()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p3

    invoke-virtual {p2}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p2

    invoke-static {p1, p3, p2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;)V

    :cond_71
    :goto_71
    return-void
.end method

.method public static V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    if-nez p1, :cond_a

    const-string p0, "PPSAppDownloadManager"

    const-string p1, "appInfo is empty."

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$4;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$4;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V()V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->x()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_22

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_22

    const-string p1, "6"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    return p1

    :cond_22
    return v0
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/d;)Z
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->I(Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->I(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method private Z(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z
    .registers 4

    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->S()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->C()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v0

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z
    .registers 12

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "PPSAppDownloadManager"

    if-eqz p2, :cond_b1

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v4

    if-nez v4, :cond_12

    goto/16 :goto_b1

    :cond_12
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2c

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/f;->Code()Z

    move-result v5

    if-eqz v5, :cond_2c

    const-string p1, "app not installed, need download"

    :goto_28
    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_2c
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3d

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->V(Ljava/lang/String;)V

    :cond_3d
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->D()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v5, v6}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_90

    const-string v5, "handleClick, openAppIntent failed"

    invoke-static {v3, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v5

    const-string v7, "intentFail"

    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {p1, v5, v7, v1, v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-static {p1, v4}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Integer;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code()Z

    move-result v1

    if-nez v1, :cond_8c

    invoke-direct {p0, p1, v6, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/d;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, p2, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    :cond_8c
    return v0

    :cond_8d
    const-string p1, "handleClick, openAppMainPage failed"

    goto :goto_28

    :cond_90
    invoke-static {p1, v4}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    const-string v3, "intentSuccess"

    invoke-static {p1, v2, v3, v1, v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code()Z

    move-result v1

    if-nez v1, :cond_b0

    invoke-direct {p0, p1, v6, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/d;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1, p2, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    :cond_b0
    return v0

    :cond_b1
    :goto_b1
    const-string p1, "param is empty"

    goto/16 :goto_28
.end method

.method private b(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z
    .registers 7

    instance-of v0, p2, Lcom/huawei/openalliance/ad/inter/data/t;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->a:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_46

    if-nez v0, :cond_a

    goto :goto_46

    :cond_a
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->z()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_46

    :cond_1b
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->z()Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v1, v3, v0}, Lcom/huawei/openalliance/ad/uriaction/d;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;Ljava/util/List;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v0

    if-eqz v0, :cond_46

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/d;)V

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_46
    :goto_46
    return v2
.end method


# virtual methods
.method public B(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->D(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    const-string v1, "PPSAppDownloadManager"

    if-eqz v0, :cond_f

    const-string p1, "open landing page action"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x4

    return p1

    :cond_f
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1c

    const-string p1, "ad is invalid ad when pause"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->B:Lcom/huawei/hms/ads/dn;

    const/4 v2, 0x0

    invoke-interface {v0, p1, p2, v2}, Lcom/huawei/hms/ads/dn;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;Z)Z

    move-result p1

    if-nez p1, :cond_2c

    const-string p1, "pauseDownload has not permission, please add white list"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_2c
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    if-eqz p1, :cond_43

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    :cond_43
    const/4 p1, 0x1

    return p1
.end method

.method public C(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)V
    .registers 6

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "PPSAppDownloadManager"

    if-eqz v0, :cond_e

    const-string p1, "ad is invalid ad when cancel"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->B:Lcom/huawei/hms/ads/dn;

    const/4 v2, 0x0

    invoke-interface {v0, p1, p2, v2}, Lcom/huawei/hms/ads/dn;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;Z)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string p1, "cancelDownload has not permission, please add white list"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v1

    if-eqz v1, :cond_39

    invoke-direct {p0, p2, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-direct {p0, p2, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;-><init>(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-virtual {p2, v0, v1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/g$a;)V

    :cond_39
    return-void
.end method

.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I
    .registers 6

    const/4 v0, -0x1

    const-string v1, "PPSAppDownloadManager"

    if-nez p2, :cond_b

    const-string p1, "ad is empty"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->I(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v2

    if-nez v2, :cond_16

    return v0

    :cond_16
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    if-eqz v0, :cond_23

    const-string p1, "app is installed, open it."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_23
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->D(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string p1, "open landing page action"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x4

    return p1

    :cond_30
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_3b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->B:Lcom/huawei/hms/ads/dn;

    const/4 v2, 0x1

    invoke-interface {v0, p1, p2, v2}, Lcom/huawei/hms/ads/dn;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;Z)Z

    move-result v0

    if-nez v0, :cond_4b

    const-string p1, "download has not permission, please add white list"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_4b
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->L(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    move-result p1

    return p1
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_85

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_11

    move-object v3, v2

    goto :goto_15

    :cond_11
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->a()Ljava/lang/String;

    move-result-object v3

    :goto_15
    const-string v4, "appId"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v1, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->L()Ljava/lang/String;

    move-result-object v2

    :goto_21
    const-string v1, "thirdId"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v1

    if-nez v1, :cond_2d

    goto :goto_85

    :cond_2d
    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/u;-><init>(Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;)V

    const-string v2, "linked_custom_show_id"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->L()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "buildLinkedAdConfig, set progress from native view "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PPSAppDownloadManager"

    invoke-static {v4, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->H()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "linked_custom_linked_video_mode"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->G()Z

    move-result p1

    if-eqz p1, :cond_6c

    const-string p1, "true"

    goto :goto_6e

    :cond_6c
    const-string p1, "false"

    :goto_6e
    const-string v3, "linked_custom_return_ad_direct"

    invoke-virtual {v0, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "linked_custom_mute_state"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "linked_custom_video_progress"

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_85
    :goto_85
    return-object v0
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->F:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->a:Z

    return-void
.end method

.method public F(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I
    .registers 5

    const/4 p1, 0x0

    const-string v0, "PPSAppDownloadManager"

    if-nez p2, :cond_b

    const-string p2, "ad is empty"

    :goto_7
    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    :cond_b
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string p2, "ad is not native ad"

    goto :goto_7

    :cond_14
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p2

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p2

    if-nez p2, :cond_23

    const-string p2, "task is not exist."

    goto :goto_7

    :cond_23
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result p1

    return p1
.end method

.method public I(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Ljava/lang/Integer;
    .registers 3

    if-eqz p1, :cond_7

    if-nez p2, :cond_5

    goto :goto_7

    :cond_5
    const/4 p1, 0x0

    return-object p1

    :cond_7
    :goto_7
    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public S(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Lcom/huawei/openalliance/ad/download/app/k;
    .registers 6

    if-nez p2, :cond_5

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :cond_5
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    const-string v1, "PPSAppDownloadManager"

    if-nez v0, :cond_15

    const-string p1, "this ad is not a native ad"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :cond_15
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2b

    const-string p1, "app installed"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :cond_2b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    if-nez p1, :cond_36

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :cond_36
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object p1

    return-object p1
.end method

.method public V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Ljava/lang/Integer;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->I(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_7

    return-object p1

    :cond_7
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result p1

    if-nez p1, :cond_13

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_13
    const/4 p1, 0x0

    return-object p1
.end method

.method public Z(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->D(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    const-string v1, "PPSAppDownloadManager"

    if-eqz v0, :cond_f

    const-string p1, "open landing page action"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x4

    return p1

    :cond_f
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->B:Lcom/huawei/hms/ads/dn;

    const/4 v2, 0x1

    invoke-interface {v0, p1, p2, v2}, Lcom/huawei/hms/ads/dn;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;Z)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string p1, "resumeDownload has not permission, please add white list"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x2

    return p1

    :cond_2a
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_37

    const-string p1, "app is installed, open it."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_37
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    move-result p1

    if-eqz p1, :cond_43

    const-string p1, "do app click action."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_43
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    if-eqz p1, :cond_5b

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/inter/data/d;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code:Lcom/huawei/openalliance/ad/download/app/g;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/g;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return v2

    :cond_5b
    const-string p1, "app download info is empty, must first invoke startDownload method"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

###### Class com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.AnonymousClass1 (com.huawei.openalliance.ad.download.app.PPSAppDownloadManager$1)
.class Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/download/app/g$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic I:Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;->I:Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Z)V
    .registers 3

    if-nez p1, :cond_3

    goto :goto_20

    :cond_3
    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;->I:Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_20

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;->I:Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v0, 0xe

    if-ne p1, v0, :cond_20

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;->Code:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_20
    :goto_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.AnonymousClass2 (com.huawei.openalliance.ad.download.app.PPSAppDownloadManager$2)
.class final Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.AnonymousClass3 (com.huawei.openalliance.ad.download.app.PPSAppDownloadManager$3)
.class final Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$3;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$3;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_b
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.AnonymousClass4 (com.huawei.openalliance.ad.download.app.PPSAppDownloadManager$4)
.class final Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$4;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$4;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_b
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.PPSAppDownloadManager.AnonymousClass5 (com.huawei.openalliance.ad.download.app.PPSAppDownloadManager$5)
.class Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$5;->Code:Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager$5;->Code:Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;)V

    return-void
.end method

###### Class com.huawei.hms.ads.dm (com.huawei.hms.ads.dm)
.class public Lcom/huawei/hms/ads/dm;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/dn;


# static fields
.field private static V:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/util/Map;
    .registers 5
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

    if-eqz p1, :cond_29

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v1

    if-nez v1, :cond_e

    goto :goto_29

    :cond_e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->L()Ljava/lang/String;

    move-result-object p1

    if-eqz v1, :cond_29

    if-nez p1, :cond_1f

    goto :goto_29

    :cond_1f
    const-string v2, "appId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "thirdId"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_29
    :goto_29
    return-object v0
.end method

.method private Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)V
    .registers 11

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    sget-wide v2, Lcom/huawei/hms/ads/dm;->V:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object v3, v4, v2

    const-string v2, "DownloadChecker"

    const-string v3, "trigger action list lastTime:%s curTime:%s"

    invoke-static {v2, v3, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-wide v3, Lcom/huawei/hms/ads/dm;->V:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x1f4

    cmp-long v7, v3, v5

    if-gez v7, :cond_2e

    const-string p1, "trigger action list too frequently"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2e
    sput-wide v0, Lcom/huawei/hms/ads/dm;->V:J

    new-instance v0, Lcom/huawei/hms/ads/dm$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/hms/ads/dm$1;-><init>(Lcom/huawei/hms/ads/dm;Lcom/huawei/openalliance/ad/inter/data/d;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/dm;Lcom/huawei/openalliance/ad/inter/data/d;Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/dm;->Code(Lcom/huawei/openalliance/ad/inter/data/d;Landroid/content/Context;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/d;Landroid/content/Context;)V
    .registers 7

    if-eqz p1, :cond_49

    if-nez p2, :cond_5

    goto :goto_49

    :cond_5
    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "DownloadChecker"

    if-eqz v0, :cond_22

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/m;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Landroid/content/Context;Landroid/os/Bundle;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "native trigger action list result:%s"

    invoke-static {v3, p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_22
    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/c;

    if-nez v0, :cond_2c

    const-string p1, "not baseAd no need trigger action list"

    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2c
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/dm;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p2, p1, v0}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "trigger action list result:%s"

    invoke-static {v3, p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_49
    :goto_49
    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;Z)Z
    .registers 10

    const/4 v0, 0x0

    if-eqz p1, :cond_33

    if-nez p2, :cond_6

    goto :goto_33

    :cond_6
    instance-of v1, p2, Lcom/huawei/openalliance/ad/inter/data/t;

    const/4 v2, 0x1

    if-eqz v1, :cond_c

    return v2

    :cond_c
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->z()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v3, v4, v0

    const-string v3, "DownloadChecker"

    const-string v5, "api control flag:%s"

    invoke-static {v3, v5, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_32

    if-eq v1, v2, :cond_2c

    const/4 p1, 0x2

    if-eq v1, p1, :cond_2b

    const-string p1, "invalid apiDownloadFlag value!"

    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2b
    return v0

    :cond_2c
    if-eqz p3, :cond_31

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/dm;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)V

    :cond_31
    return v0

    :cond_32
    return v2

    :cond_33
    :goto_33
    return v0
.end method

###### Class com.huawei.hms.ads.dm.AnonymousClass1 (com.huawei.hms.ads.dm$1)
.class Lcom/huawei/hms/ads/dm$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/d;

.field final synthetic I:Lcom/huawei/hms/ads/dm;

.field final synthetic V:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/dm;Lcom/huawei/openalliance/ad/inter/data/d;Landroid/content/Context;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/dm$1;->I:Lcom/huawei/hms/ads/dm;

    iput-object p2, p0, Lcom/huawei/hms/ads/dm$1;->Code:Lcom/huawei/openalliance/ad/inter/data/d;

    iput-object p3, p0, Lcom/huawei/hms/ads/dm$1;->V:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dm$1;->I:Lcom/huawei/hms/ads/dm;

    iget-object v1, p0, Lcom/huawei/hms/ads/dm$1;->Code:Lcom/huawei/openalliance/ad/inter/data/d;

    iget-object v2, p0, Lcom/huawei/hms/ads/dm$1;->V:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/dm;->Code(Lcom/huawei/hms/ads/dm;Lcom/huawei/openalliance/ad/inter/data/d;Landroid/content/Context;)V

    return-void
.end method

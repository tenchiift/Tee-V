###### Class com.huawei.openalliance.ad.ppskit.utils.cr (com.huawei.openalliance.ad.ppskit.utils.cr)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/cr;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "RecommendEngineUtil"

.field private static final b:[B

.field private static c:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->b:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Ljava/lang/ref/SoftReference;)Ljava/lang/ref/SoftReference;
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->c:Ljava/lang/ref/SoftReference;

    return-object p0
.end method

.method public static a()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->c:Ljava/lang/ref/SoftReference;

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_59

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_59

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    if-nez v0, :cond_20

    goto :goto_11

    :cond_20
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "RecommendEngineUtil"

    if-eqz v2, :cond_32

    const-string v0, "empty slot id"

    :goto_2e
    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_11

    :cond_32
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->g()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3f

    const-string v0, "empty config map"

    goto :goto_2e

    :cond_3f
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/util/Map;

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_51

    goto :goto_11

    :cond_51
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ae;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kk;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/kk;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_11

    :cond_59
    :goto_59
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/ads/adsrec/EngineUtil;->setUtilCallback(Lcom/huawei/ads/adsrec/IUtilCallback;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/huawei/ads/adsrec/EngineUtil;->setDsRelationCallback(Lcom/huawei/ads/adsrec/IDsRelationCallback;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;IILjava/util/List;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/4 v0, 0x2

    if-ne p3, v0, :cond_c

    return v1

    :cond_c
    const/4 p3, 0x3

    if-eq p3, p2, :cond_14

    const/16 p3, 0x9

    if-eq p3, p2, :cond_14

    return v1

    :cond_14
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ax(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ku;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kt;

    move-result-object p3

    invoke-virtual {p3, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/kt;->a(J)Z

    move-result p3

    const-string v0, "RecommendEngineUtil"

    if-eqz p3, :cond_2e

    const-string p0, "child mode, do not req from rec"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_2e
    invoke-static {p0, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->a(Landroid/content/Context;Ljava/util/List;)Z

    move-result p3

    if-eqz p3, :cond_3a

    const-string p0, "rec disabled"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_3a
    invoke-static {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->p(Landroid/content/Context;J)Z

    move-result p3

    if-eqz p3, :cond_45

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ch(Ljava/lang/String;)Z

    move-result p2

    goto :goto_46

    :cond_45
    const/4 p2, 0x1

    :goto_46
    if-nez p2, :cond_4e

    const-string p0, "hw user disabled"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_4e
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static a(Landroid/content/Context;Ljava/util/List;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ae;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kk;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/kk;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_1c
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic a(Landroid/content/Context;)[B
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->b(Landroid/content/Context;)[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b()[B
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->b:[B

    return-object v0
.end method

.method private static b(Landroid/content/Context;)[B
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->h()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    const-string p0, "RecommendEngineUtil"

    const-string v1, "dpch is blank"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-array p0, v0, [B

    return-object p0

    :cond_19
    const/4 v1, 0x2

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_1f

    return-object p0

    :catchall_1f
    new-array p0, v0, [B

    return-object p0
.end method

.method public static synthetic c()Ljava/lang/ref/SoftReference;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->c:Ljava/lang/ref/SoftReference;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cr.a (com.huawei.openalliance.ad.ppskit.utils.cr$a)
.class Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/ads/adsrec/IDsRelationCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getRelationCoL(Ljava/lang/String;)F
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_b

    return v1

    :cond_b
    const-string v0, "ecpm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    const-string v0, "relaCoA"

    :goto_1b
    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->v(Ljava/lang/String;)F

    move-result p1

    return p1

    :cond_20
    const-string v0, "ds"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    const-string v0, "relaCoB"

    goto :goto_1b

    :cond_31
    return v1
.end method

.method public getRelationScore(Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/ads/adsrec/bean/RelationScore;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ku;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kt;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$a;->a:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kt;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cr.b (com.huawei.openalliance.ad.ppskit.utils.cr$b)
.class Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/ads/adsrec/IUtilCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAllowCachedTradeModeList()[Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;->b:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ci(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0

    :cond_16
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceAiParamKey()[B
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0

    :cond_c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->b()[B

    move-result-object v0

    monitor-enter v0

    :try_start_11
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->c()Ljava/lang/ref/SoftReference;

    move-result-object v1

    if-eqz v1, :cond_24

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->c()Ljava/lang/ref/SoftReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_25

    :catchall_22
    move-exception v1

    goto :goto_37

    :cond_24
    const/4 v1, 0x0

    :goto_25
    if-nez v1, :cond_35

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cr$b;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->a(Landroid/content/Context;)[B

    move-result-object v1

    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->a(Ljava/lang/ref/SoftReference;)Ljava/lang/ref/SoftReference;

    :cond_35
    monitor-exit v0

    return-object v1

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_11 .. :try_end_38} :catchall_22

    throw v1
.end method

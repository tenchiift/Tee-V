###### Class com.huawei.openalliance.ad.ppskit.ub (com.huawei.openalliance.ad.ppskit.ub)
.class public Lcom/huawei/openalliance/ad/ppskit/ub;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "VastAdapter"

.field private static b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "mute"

    const-string v2, "soundClickOff"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "complete"

    const-string v2, "vastPlayComplete"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "start"

    const-string v2, "vastPlayStart"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "unmute"

    const-string v2, "soundClickOn"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "skip"

    const-string v2, "userclose"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "firstQuartile"

    const-string v2, "vastFirstQuart"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "midpoint"

    const-string v2, "vastMidPoint"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    const-string v1, "thirdQuartile"

    const-string v2, "vastThirdQuart"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;
    .registers 3

    if-eqz p0, :cond_32

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_32

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c(Ljava/lang/String;)V

    const-string v1, "image/gif"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;->a()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    const-string p0, "gif"

    goto :goto_2a

    :cond_28
    const-string p0, "img"

    :goto_2a
    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->d(I)V

    return-object v0

    :cond_32
    :goto_32
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Ljava/util/List;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_32

    if-nez p1, :cond_9

    goto :goto_32

    :cond_9
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a(Ljava/lang/String;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_2e
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a(Ljava/util/List;)V

    return-object v0

    :cond_32
    :goto_32
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    if-nez v0, :cond_10

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;-><init>()V

    goto :goto_14

    :cond_10
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p1

    :goto_14
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->e()I

    move-result v0

    if-eqz v0, :cond_33

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->d()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->e()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a(Ljava/lang/Float;)V

    :cond_33
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->e(I)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->b(I)V

    return-object p1
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;II)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->H()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    :cond_f
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    const-string v2, "VastAdapter"

    if-eqz v1, :cond_1c

    const-string v1, "parse vastInfo."

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    const/4 v1, 0x0

    const/4 v3, 0x1

    :try_start_1e
    new-instance v4, Ljava/io/ByteArrayInputStream;

    const-string v5, "UTF-8"

    invoke-virtual {p0, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-direct {v4, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/io/InputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/vy;->a(Lcom/huawei/openalliance/ad/ppskit/constant/fy;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/vy;->b()Lcom/huawei/openalliance/ad/ppskit/vs;

    move-result-object v4

    invoke-virtual {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/vs;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_4a

    const-string p0, "parse vast info but vast content is empty"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :catchall_48
    move-exception p0

    goto :goto_b8

    :cond_4a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v3, :cond_56

    const-string p0, "multi vast content, skip parse vastInfo."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_56
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->h()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    if-eqz v5, :cond_6c

    const-string p0, "vast creatives empty, skip parse vastInfo."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_6c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v3, :cond_78

    const-string p0, "multi vast creative, skip parse vastInfo."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_78
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    if-nez v4, :cond_86

    const-string p0, "creative null, skip parse vastInfo."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_86
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object v5

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    move-result-object v4

    invoke-static {p1, p2, v5}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(IILcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Z

    move-result p1

    if-eqz p1, :cond_ab

    if-eqz v5, :cond_a5

    if-nez v4, :cond_99

    goto :goto_a5

    :cond_99
    invoke-static {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Z

    move-result p1

    if-nez p1, :cond_b7

    const-string p0, "check ads with linear and nonlinear failed, skip parse vastInfo."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_a5
    :goto_a5
    const-string p0, "need both linear and nonlinear ad, skip parse vastInfo."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_ab
    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Z

    move-result p1

    if-nez p1, :cond_b7

    const-string p0, "not valid linear creative, skip parse vastInfo."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b6
    .catchall {:try_start_1e .. :try_end_b6} :catchall_48

    return-object v0

    :cond_b7
    return-object p0

    :goto_b8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v1

    const-string p0, "parseVastInfo error: %s"

    invoke-static {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method private static a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;

    if-nez v0, :cond_1b

    goto :goto_c

    :cond_1b
    const-string v2, "video/mp4"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_29

    :cond_28
    move-object v0, v1

    :goto_29
    if-eqz v0, :cond_43

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->f()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_43

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->e()I

    move-result p0

    if-eqz p0, :cond_43

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->d()I

    move-result p0

    if-nez p0, :cond_42

    goto :goto_43

    :cond_42
    return-object v0

    :cond_43
    :goto_43
    const-string p0, "VastAdapter"

    const-string v0, "vast mediaFile missing required attribute."

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/constant/fy;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v1, "version"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "VastAdapter"

    const-string v1, "Required version attribute in VAST tag"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->h()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_f8

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_17

    goto/16 :goto_f8

    :cond_17
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    if-nez v1, :cond_21

    return-object v0

    :cond_21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->g()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_5d

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;-><init>()V

    const-string v3, "imp"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a(Ljava/lang/String;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_43
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Impression;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Impression;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_43

    :cond_57
    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a(Ljava/util/List;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5d
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object p0

    if-eqz p0, :cond_88

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

    move-result-object p0

    if-eqz p0, :cond_88

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;->b()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_88

    const-string v2, "click"

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/util/List;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_88
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object v2

    if-eqz v2, :cond_ac

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->c()Ljava/util/Map;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_ac

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->c()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_ac
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    move-result-object v2

    if-eqz v2, :cond_cb

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;->b()Ljava/util/Map;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_cb

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;->b()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_cb
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_d2

    goto :goto_f8

    :cond_d2
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ub;->b:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_dc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, p0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_dc

    :cond_f8
    :goto_f8
    return-object v0
.end method

.method private static a(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/util/Map;Ljava/util/List;)V

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/util/Map;Ljava/util/List;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result p0

    if-eqz p0, :cond_14

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    :cond_14
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static a(Ljava/io/InputStream;)Lorg/xmlpull/v1/XmlPullParser;
    .registers 4

    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    const-string v1, "utf-8"

    invoke-interface {v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v1, "VAST"

    const/4 v2, 0x2

    invoke-interface {v0, v2, p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;ILcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)V
    .registers 7

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->b()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;

    move-result-object v0

    const/16 v1, 0x3c

    if-eqz v0, :cond_25

    if-ne v1, p1, :cond_25

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v2

    if-eqz v2, :cond_25

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a()I

    move-result v2

    if-lez v2, :cond_25

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b(J)V

    :cond_25
    if-eqz v0, :cond_47

    if-eq v1, p1, :cond_47

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p1

    if-eqz p1, :cond_47

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a()I

    move-result v0

    if-lez v0, :cond_47

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a()I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b(J)V

    :cond_47
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ub;->c(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_54

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->d(Ljava/lang/String;)V

    :cond_54
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ub;->b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_61

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->a(Ljava/util/List;)V

    :cond_61
    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ub;->c(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_22

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->d(I)V

    goto :goto_e

    :cond_1f
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b(Ljava/util/List;)V

    :cond_22
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ub;->b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->d(Ljava/lang/String;)V

    :cond_2f
    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;I)V
    .registers 4

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;IZ)V

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;IZ)V
    .registers 8

    if-eqz p0, :cond_73

    if-nez p1, :cond_5

    goto :goto_73

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->h()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_14

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->q(Ljava/lang/String;)V

    return-void

    :cond_14
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    const-string v1, "VastAdapter"

    if-nez v0, :cond_28

    const-string p1, "vast creative empty, skip merge."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->q(Ljava/lang/String;)V

    return-void

    :cond_28
    const-string v3, "merge metadata."

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->d()Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;ILcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->f()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->c(Ljava/lang/String;)V

    :cond_4c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->i()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_5d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->i()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->e(Ljava/lang/String;)V

    :cond_5d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->e()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_6e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->e()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b(Ljava/lang/String;)V

    :cond_6e
    if-eqz p3, :cond_73

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->q(Ljava/lang/String;)V

    :cond_73
    :goto_73
    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    if-eqz p0, :cond_94

    if-nez p1, :cond_6

    goto/16 :goto_94

    :cond_6
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(Z)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->j(Ljava/lang/String;)V

    :cond_17
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)Ljava/util/List;

    move-result-object p0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_35

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v3

    const-string v2, "VastAdapter"

    const-string v4, "monitors from vast: %s"

    invoke-static {v2, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_35
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ub;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_49

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    :cond_49
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Ljava/util/List;)V

    :cond_4c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p0

    if-eqz p0, :cond_6c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->n()Ljava/lang/Float;

    move-result-object p0

    if-eqz p0, :cond_94

    const/16 v0, 0x2d0

    int-to-float v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v1, v1, v2

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    div-float/2addr v1, p0

    float-to-int p0, v1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(I)V

    :goto_68
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(I)V

    return-void

    :cond_6c
    if-nez v1, :cond_6f

    goto :goto_94

    :cond_6f
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_94

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_94

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->e()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->f()I

    move-result p0

    goto :goto_68

    :cond_94
    :goto_94
    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;II)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    move-result-object v2

    if-eqz v2, :cond_26

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "VastAdapter"

    const-string v5, "content:%s is vast ad."

    invoke-static {v3, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_26
    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Ljava/lang/String;)V

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method private static a(Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_2a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2a

    if-nez p3, :cond_11

    goto :goto_2a

    :cond_11
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_2a

    invoke-static {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Ljava/util/List;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2a
    :goto_2a
    return-void
.end method

.method private static a(Ljava/util/Map;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_4c

    if-nez p0, :cond_9

    goto :goto_4c

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    if-nez v0, :cond_1c

    goto :goto_d

    :cond_1c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    if-eqz v2, :cond_44

    new-instance v3, Ljava/util/HashSet;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->b()Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->b()Ljava/util/List;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a(Ljava/util/List;)V

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_44
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;->a()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_4c
    :goto_4c
    return-void
.end method

.method private static a(IILcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Z
    .registers 6

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p0, v0, :cond_20

    const/16 p0, 0x9

    if-eq p0, p1, :cond_1f

    const/16 p0, 0xc

    if-eq p0, p1, :cond_1f

    const/16 p0, 0x6a

    if-eq p0, p1, :cond_1f

    const/4 p0, 0x6

    if-ne p0, p1, :cond_15

    goto :goto_1f

    :cond_15
    if-eqz p2, :cond_1e

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Z

    move-result p0

    if-eqz p0, :cond_1e

    return v2

    :cond_1e
    return v1

    :cond_1f
    :goto_1f
    return v2

    :cond_20
    const/4 p2, 0x7

    if-ne p0, p2, :cond_2a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->e(I)Z

    move-result p0

    if-eqz p0, :cond_2a

    return v2

    :cond_2a
    return v1
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->b()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_13

    const-string p0, "VastAdapter"

    const-string v0, "no media file in linear creative, skip parse vastInfo."

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_13
    const/4 p0, 0x1

    return p0
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    :cond_8
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Z

    move-result p0

    if-nez p0, :cond_f

    return v0

    :cond_f
    const/4 p0, 0x1

    return p0
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;->c()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_13

    const-string p0, "VastAdapter"

    const-string v0, "no nonlinear ads in nonlinear creative, skip parse vastInfo."

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_13
    const/4 p0, 0x1

    return p0
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v0

    if-nez v0, :cond_10

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;-><init>()V

    goto :goto_14

    :cond_10
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object p1

    :goto_14
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->e()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->b(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->d()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->a(I)V

    const/4 p0, 0x2

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e(I)V

    return-object p1
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;->c()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    :cond_f
    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    if-nez p0, :cond_19

    return-object v0

    :cond_19
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->g()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->d()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-object v0

    :cond_f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->f()Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    if-nez v2, :cond_2f

    goto :goto_18

    :cond_2f
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->b()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->b(I)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->c()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->a(I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_41
    return-object v0
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->G()Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    move-result-object p0

    if-nez p0, :cond_b

    return-object v0

    :cond_b
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/i;->a()Lcom/huawei/openalliance/ad/ppskit/i;

    move-result-object v1

    if-nez v1, :cond_13

    move-object v1, v0

    goto :goto_17

    :cond_13
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/i;->b()Landroid/content/Context;

    move-result-object v1

    :goto_17
    if-nez v1, :cond_1a

    return-object v0

    :cond_1a
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private static c(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->e()Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

    move-result-object p0

    if-nez p0, :cond_b

    return-object v0

    :cond_b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;->a()Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;

    move-result-object p0

    if-nez p0, :cond_12

    return-object v0

    :cond_12
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;->b()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static c(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;->c()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_b

    return-object v0

    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_14
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    if-nez v1, :cond_23

    goto :goto_14

    :cond_23
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->b()Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v1

    if-nez v1, :cond_2e

    goto :goto_14

    :cond_2e
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_32
    return-object v0
.end method

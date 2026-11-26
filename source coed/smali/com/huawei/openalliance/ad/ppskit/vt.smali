###### Class com.huawei.openalliance.ad.ppskit.vt (com.huawei.openalliance.ad.ppskit.vt)
.class public Lcom/huawei/openalliance/ad/ppskit/vt;
.super Lcom/huawei/openalliance/ad/ppskit/vq;


# instance fields
.field private a:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 15

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/vq;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    const-string v12, "skip"

    const-string v13, "progress"

    const-string v1, "creativeView"

    const-string v2, "start"

    const-string v3, "firstQuartile"

    const-string v4, "midpoint"

    const-string v5, "thirdQuartile"

    const-string v6, "complete"

    const-string v7, "mute"

    const-string v8, "unmute"

    const-string v9, "pause"

    const-string v10, "resume"

    const-string v11, "closeLinear"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vt;->a:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public a()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vt;->a:Ljava/util/Set;

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/vx$a;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

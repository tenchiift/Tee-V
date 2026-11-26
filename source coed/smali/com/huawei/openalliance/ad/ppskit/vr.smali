###### Class com.huawei.openalliance.ad.ppskit.vr (com.huawei.openalliance.ad.ppskit.vr)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/vr;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "BaseNonLinearParser"

.field private static final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "HTMLResource"

    const-string v1, "NonLinearClickThrough"

    const-string v2, "IFrameResource"

    const-string v3, "StaticResource"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/vr;->b:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/vr;Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/vr;->a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    move-result-object p0

    return-object p0
.end method

.method private a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;
    .registers 8

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "NonLinear"

    const/4 v3, 0x2

    invoke-interface {p1, v3, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "readNonLinear"

    const-string v3, "BaseNonLinearParser"

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;-><init>()V

    const-string v4, "id"

    invoke-interface {p1, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->a(Ljava/lang/String;)V

    const-string v4, "height"

    invoke-interface {p1, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "width"

    invoke-interface {p1, v1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7e

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3a

    goto :goto_7e

    :cond_3a
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->a(I)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->b(I)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-direct {p0, v0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/vr;->a(Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;Lorg/xmlpull/v1/XmlPullParser;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/vr;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/List;Ljava/util/Map;)V

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {p1, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->b(Ljava/util/List;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_7d

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "readNonlinear finish, nonLinear: %s"

    invoke-static {v3, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7d
    return-object v2

    :cond_7e
    :goto_7e
    const-string p1, "missing required attribute."

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private a(Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/vx$a;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;",
            "Lorg/xmlpull/v1/XmlPullParser;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_1e

    :cond_3
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/vr;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/wd;

    invoke-direct {v2, v1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/wd;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;Lorg/xmlpull/v1/XmlPullParser;)V

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_1e
    :goto_1e
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/vr;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/vr;->b(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private b(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;>;"
        }
    .end annotation

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "start read tracking events"

    const-string v1, "BaseNonLinearParser"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "TrackingEvents"

    const/4 v3, 0x2

    invoke-interface {p1, v3, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vr$3;

    invoke-direct {v3, p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/vr$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/vr;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V

    const-string v4, "Tracking"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_3d

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, p1, v2

    const-string v2, "read tracking events finish, trackingEvents: %s"

    invoke-static {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3d
    return-object v0
.end method


# virtual methods
.method public abstract a()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 9

    if-eqz p1, :cond_43

    if-nez p2, :cond_5

    goto :goto_43

    :cond_5
    const-string v0, "read nonlinearAds start"

    const-string v1, "BaseNonLinearParser"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vr$1;

    invoke-direct {v3, p0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/vr$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/vr;Ljava/util/List;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v4, "NonLinear"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vr$2;

    invoke-direct {v3, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vr$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/vr;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v5, "TrackingEvents"

    invoke-virtual {v2, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const-string p2, "nonLinearAds setNonLinears: %s"

    invoke-static {v1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;->a(Ljava/util/List;)V

    :cond_43
    :goto_43
    return-void
.end method

.method public abstract a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/List;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/vx$a;",
            ">;)V"
        }
    .end annotation
.end method

###### Class com.huawei.openalliance.ad.ppskit.vr.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.vr$1)
.class Lcom/huawei/openalliance/ad/ppskit/vr$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lorg/xmlpull/v1/XmlPullParser;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/vr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/vr;Ljava/util/List;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vr$1;->c:Lcom/huawei/openalliance/ad/ppskit/vr;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$1;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/vr$1;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vr$1;->a:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vr$1;->c:Lcom/huawei/openalliance/ad/ppskit/vr;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$1;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/vr;->a(Lcom/huawei/openalliance/ad/ppskit/vr;Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vr.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.vr$2)
.class Lcom/huawei/openalliance/ad/ppskit/vr$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

.field final synthetic b:Lorg/xmlpull/v1/XmlPullParser;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/vr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/vr;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vr$2;->c:Lcom/huawei/openalliance/ad/ppskit/vr;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/vr$2;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vr$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vr$2;->c:Lcom/huawei/openalliance/ad/ppskit/vr;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$2;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/vr;->b(Lcom/huawei/openalliance/ad/ppskit/vr;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;->a(Ljava/util/Map;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vr.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.vr$3)
.class Lcom/huawei/openalliance/ad/ppskit/vr$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/xmlpull/v1/XmlPullParser;

.field final synthetic b:Ljava/util/Map;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/vr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/vr;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->c:Lcom/huawei/openalliance/ad/ppskit/vr;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->b:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->a:Lorg/xmlpull/v1/XmlPullParser;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "event"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->c:Lcom/huawei/openalliance/ad/ppskit/vr;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/vr;->a()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->b:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->b:Ljava/util/Map;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2e
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vr$3;->b:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;

    invoke-direct {v3, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3e
    return-void
.end method

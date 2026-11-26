###### Class com.huawei.openalliance.ad.ppskit.wb (com.huawei.openalliance.ad.ppskit.wb)
.class public Lcom/huawei/openalliance/ad/ppskit/wb;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# static fields
.field private static final a:Ljava/lang/String; = "CreativeTagHandle"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

.field private c:Lorg/xmlpull/v1/XmlPullParser;

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wb;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wb;->c:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/wb;->d:Ljava/util/List;

    return-void
.end method

.method private a(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_69

    if-nez p2, :cond_6

    goto :goto_69

    :cond_6
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->b()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "CreativeTagHandle"

    const-string v3, "start read creative, ad id: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "Creative"

    const/4 v3, 0x2

    invoke-interface {p1, v3, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "AdID"

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-interface {p1, v1, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_33

    const/16 v3, 0x8

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cq;->b(I)Ljava/lang/String;

    move-result-object v3

    :cond_33
    const-string v4, "sequence"

    invoke-interface {p1, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    :cond_3f
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    invoke-direct {v1, v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/wb$a;

    invoke-direct {v2, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/wb$a;-><init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;)V

    const-string p2, "Linear"

    invoke-virtual {v0, p2, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/wb$b;

    invoke-direct {v2, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/wb$b;-><init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;)V

    const-string v3, "NonLinearAds"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    filled-new-array {p2, v3}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    return-object v1

    :cond_69
    :goto_69
    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wb;->d:Ljava/util/List;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wb;->c:Lorg/xmlpull/v1/XmlPullParser;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wb;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    invoke-direct {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/wb;->a(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.wb.a (com.huawei.openalliance.ad.ppskit.wb$a)
.class Lcom/huawei/openalliance/ad/ppskit/wb$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Lorg/xmlpull/v1/XmlPullParser;

.field private final b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

.field private final c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wb$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wb$a;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/wb$a;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wb$a;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/vy;->d()Lcom/huawei/openalliance/ad/ppskit/vq;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wb$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/wb$a;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    invoke-virtual {v1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wb$a;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.wb.b (com.huawei.openalliance.ad.ppskit.wb$b)
.class Lcom/huawei/openalliance/ad/ppskit/wb$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Lorg/xmlpull/v1/XmlPullParser;

.field private final b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wb$b;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wb$b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wb$b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/vy;->c()Lcom/huawei/openalliance/ad/ppskit/vr;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wb$b;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-virtual {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/vr;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;Lorg/xmlpull/v1/XmlPullParser;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wb$b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Creative;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinearAds;)V

    return-void
.end method

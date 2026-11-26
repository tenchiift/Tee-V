###### Class com.huawei.openalliance.ad.ppskit.vq (com.huawei.openalliance.ad.ppskit.vq)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/vq;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "BaseLinearParser"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V
    .registers 6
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

    if-nez p3, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/vq$a;

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vq$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v1, "Duration"

    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/vq$d;

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vq$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v1, "MediaFiles"

    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/vq$f;

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vq$f;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v1, "VideoClicks"

    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/vq$c;

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vq$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v1, "TrackingEvents"

    invoke-interface {p3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/vq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V

    return-void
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

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V
    .registers 8

    if-eqz p1, :cond_40

    if-eqz p2, :cond_40

    if-nez p3, :cond_7

    goto :goto_40

    :cond_7
    const-string v0, "start read linear creative"

    const-string v1, "BaseLinearParser"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "Linear"

    const/4 v3, 0x2

    invoke-interface {p2, v3, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/vq;->b(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->j()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2e

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_2a
    invoke-static {p2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    goto :goto_3b

    :cond_2e
    const-string p1, "Duration"

    const-string p3, "MediaFiles"

    filled-new-array {p1, p3}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_2a

    :goto_3b
    const-string p1, "read linear creative finish"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_40
    :goto_40
    return-void
.end method

.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V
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
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.a (com.huawei.openalliance.ad.ppskit.vq$a)
.class Lcom/huawei/openalliance/ad/ppskit/vq$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

.field private final b:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$a;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$a;->b:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$a;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$a;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a(I)V

    :cond_16
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.b (com.huawei.openalliance.ad.ppskit.vq$b)
.class Lcom/huawei/openalliance/ad/ppskit/vq$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public constructor <init>(Ljava/util/List;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;",
            ">;",
            "Lorg/xmlpull/v1/XmlPullParser;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$b;->a:Ljava/util/List;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$b;->b:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method

.method private a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    const-string v1, "start read media file"

    const-string v2, "BaseLinearParser"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v3, "MediaFile"

    const/4 v4, 0x2

    invoke-interface {p1, v4, v1, v3}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;-><init>()V

    const-string v4, "delivery"

    invoke-interface {p1, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->b(Ljava/lang/String;)V

    const-string v4, "height"

    invoke-interface {p1, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "width"

    invoke-interface {p1, v1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_85

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3a

    goto :goto_85

    :cond_3a
    const/4 v6, 0x0

    invoke-static {v4, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;I)I

    move-result v5

    if-eqz v4, :cond_7f

    if-nez v5, :cond_48

    goto :goto_7f

    :cond_48
    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->b(I)V

    invoke-virtual {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->a(I)V

    const-string v4, "id"

    invoke-interface {p1, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->a(Ljava/lang/String;)V

    const-string v1, "type"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->c(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_79

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_75

    goto :goto_79

    :cond_75
    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;->d(Ljava/lang/String;)V

    return-object v3

    :cond_79
    :goto_79
    const-string p1, "media file url not be empty"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_7f
    :goto_7f
    const-string p1, "media file height or width is invalid."

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_85
    :goto_85
    const-string p1, "media file missing required attribute"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$b;->a:Ljava/util/List;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$b;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/vq$b;->a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastMediaFile;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.c (com.huawei.openalliance.ad.ppskit.vq$c)
.class Lcom/huawei/openalliance/ad/ppskit/vq$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/vq$c$a;
    }
.end annotation


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

.field private final b:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c;->b:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method

.method private a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;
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

    const-string v1, "BaseLinearParser"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "TrackingEvents"

    const/4 v3, 0x2

    invoke-interface {p1, v3, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;

    invoke-direct {v3, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V

    const-string v4, "Tracking"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, p1, v2

    const-string v2, "read tracking events finish, tracking events: %s"

    invoke-static {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/vq$c;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a(Ljava/util/Map;)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.c.a (com.huawei.openalliance.ad.ppskit.vq$c$a)
.class Lcom/huawei/openalliance/ad/ppskit/vq$c$a;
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

.field private final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->b:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_47

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->b:Ljava/util/Map;

    if-nez v1, :cond_9

    goto :goto_47

    :cond_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "event"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/vy;->d()Lcom/huawei/openalliance/ad/ppskit/vq;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/vq;->a()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->b:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_37

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->b:Ljava/util/Map;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_37
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$c$a;->b:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;

    invoke-direct {v3, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_47
    :goto_47
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.d (com.huawei.openalliance.ad.ppskit.vq$d)
.class Lcom/huawei/openalliance/ad/ppskit/vq$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field private final a:Lorg/xmlpull/v1/XmlPullParser;

.field private final b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$d;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$d;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$d;->a:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_35

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$d;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    if-nez v1, :cond_9

    goto :goto_35

    :cond_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "MediaFiles"

    const/4 v3, 0x2

    invoke-interface {v0, v3, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/vq$b;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vq$d;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/vq$b;-><init>(Ljava/util/List;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v3, "MediaFile"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$d;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$d;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a(Ljava/util/List;)V

    :cond_35
    :goto_35
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.e (com.huawei.openalliance.ad.ppskit.vq$e)
.class Lcom/huawei/openalliance/ad/ppskit/vq$e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

.field private final b:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$e;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$e;->b:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method

.method private a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;
    .registers 6

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "start read click through"

    const-string v1, "BaseLinearParser"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "ClickThrough"

    const/4 v3, 0x2

    invoke-interface {p1, v3, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;-><init>()V

    const-string v3, "id"

    invoke-interface {p1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;->a(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;->b(Ljava/lang/String;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object v2, p1, v0

    const-string v0, "finish read click trough: %s"

    invoke-static {v1, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$e;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$e;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/vq$e;->a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/ClickThrough;)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.f (com.huawei.openalliance.ad.ppskit.vq$f)
.class Lcom/huawei/openalliance/ad/ppskit/vq$f;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/vq$f$a;
    }
.end annotation


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

.field private final b:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f;->b:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method

.method private a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;
    .registers 8

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "start read video clicks"

    const-string v1, "BaseLinearParser"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "VideoClicks"

    const/4 v3, 0x2

    invoke-interface {p1, v3, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/vq$e;

    invoke-direct {v4, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/vq$e;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v5, "ClickThrough"

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;

    invoke-direct {v4, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;-><init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/List;)V

    const-string v5, "ClickTracking"

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {p1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;->b(Ljava/util/List;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, p1, v2

    const-string v2, "finish read video clicks, video clicks: %s"

    invoke-static {v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f;->a:Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/vq$f;->a(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/LinearCreative;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/VideoClicks;)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vq.f.a (com.huawei.openalliance.ad.ppskit.vq$f$a)
.class Lcom/huawei/openalliance/ad/ppskit/vq$f$a;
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

.field private final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_21

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;->b:Ljava/util/List;

    if-nez v1, :cond_9

    goto :goto_21

    :cond_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "id"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vq$f$a;->b:Ljava/util/List;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;

    invoke-direct {v3, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Tracking;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_21
    :goto_21
    return-void
.end method

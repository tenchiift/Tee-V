###### Class com.huawei.openalliance.ad.ppskit.vs (com.huawei.openalliance.ad.ppskit.vs)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/vs;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "BaseVastParser"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/Vast;
    .registers 5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/vs$1;

    invoke-direct {v2, v1, p0}, Lcom/huawei/openalliance/ad/ppskit/vs$1;-><init>(Ljava/util/List;Lorg/xmlpull/v1/XmlPullParser;)V

    const-string v3, "Ad"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Vast;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Vast;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public static c(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v1, "Ad"

    const/4 v2, 0x2

    invoke-interface {p0, v2, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->require(ILjava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;-><init>()V

    const-string v2, "id"

    invoke-interface {p0, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/vy;->b()Lcom/huawei/openalliance/ad/ppskit/vs;

    move-result-object v0

    invoke-virtual {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/vs;->a(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/vs$a;

    invoke-direct {v2, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/vs$a;-><init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V

    const-string v3, "InLine"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/vs$b;

    invoke-direct {v2, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/vs$b;-><init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V

    const-string v3, "Wrapper"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_36
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/Map;Ljava/util/List;)V
    :try_end_3b
    .catchall {:try_start_36 .. :try_end_3b} :catchall_3c

    return-object v1

    :catchall_3c
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v0, v2

    const-string p0, "BaseVastParser"

    const-string v2, "attribute format error: %s"

    invoke-static {p0, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method


# virtual methods
.method public abstract a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/xmlpull/v1/XmlPullParser;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;",
            ">;"
        }
    .end annotation
.end method

.method public abstract a(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.vs.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.vs$1)
.class final Lcom/huawei/openalliance/ad/ppskit/vs$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public constructor <init>(Ljava/util/List;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$1;->a:Ljava/util/List;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vs$1;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vs$1;->a:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$1;->b:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vs;->c(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vs.a (com.huawei.openalliance.ad.ppskit.vs$a)
.class Lcom/huawei/openalliance/ad/ppskit/vs$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lorg/xmlpull/v1/XmlPullParser;

.field private b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vs$a;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vs$a;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    if-eqz v0, :cond_21

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    if-nez v1, :cond_9

    goto :goto_21

    :cond_9
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->b()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "BaseVastParser"

    const-string v2, "read inline, %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vs$a;->a:Lorg/xmlpull/v1/XmlPullParser;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$a;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->b(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V

    :cond_21
    :goto_21
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vs.b (com.huawei.openalliance.ad.ppskit.vs$b)
.class Lcom/huawei/openalliance/ad/ppskit/vs$b;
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

.field private final b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;


# direct methods
.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$b;->a:Lorg/xmlpull/v1/XmlPullParser;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vs$b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vs$b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    if-eqz v0, :cond_21

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$b;->a:Lorg/xmlpull/v1/XmlPullParser;

    if-nez v1, :cond_9

    goto :goto_21

    :cond_9
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->b()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "BaseVastParser"

    const-string v2, "read warpper, %s."

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vs$b;->a:Lorg/xmlpull/v1/XmlPullParser;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vs$b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)V

    :cond_21
    :goto_21
    return-void
.end method

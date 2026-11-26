###### Class com.huawei.openalliance.ad.ppskit.sy (com.huawei.openalliance.ad.ppskit.sy)
.class public Lcom/huawei/openalliance/ad/ppskit/sy;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/tl;


# static fields
.field private static final a:Ljava/lang/String; = "ApiProcessor"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/sy$a;

.field private c:Ljava/lang/String;

.field private d:Landroid/content/Context;

.field private e:Z

.field private f:Z

.field private g:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sy$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->e:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->f:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->g:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->d:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->b:Lcom/huawei/openalliance/ad/ppskit/sy$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->c:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->b:Lcom/huawei/openalliance/ad/ppskit/sy$a;

    return-object p0
.end method

.method private a(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 5

    const-string v0, "ApiProcessor"

    const-string v1, "parsePlacementAds"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->d:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sy$1;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V

    const/4 p1, 0x0

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;Z)Lcom/huawei/openalliance/ad/ppskit/tb;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->c:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void
.end method

.method private a(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;J)V
    .registers 6

    const/4 v0, 0x3

    if-eq p1, v0, :cond_23

    const/4 v0, 0x7

    if-eq p1, v0, :cond_1f

    const/16 v0, 0x9

    if-eq p1, v0, :cond_23

    const/16 v0, 0x3c

    if-eq p1, v0, :cond_1b

    const/16 v0, 0xc

    if-eq p1, v0, :cond_17

    const/16 v0, 0xd

    if-eq p1, v0, :cond_23

    return-void

    :cond_17
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sy;->b(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void

    :cond_1b
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void

    :cond_1f
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sy;->c(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void

    :cond_23
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/sy;->b(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;J)V

    return-void
.end method

.method private b(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 6

    const-string v0, "ApiProcessor"

    const-string v1, "parseInterstitialAds"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tm;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->d:Landroid/content/Context;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sy$2;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/tm;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/tm$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->c:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tm;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void
.end method

.method private b(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;J)V
    .registers 8

    const-string v0, "ApiProcessor"

    const-string v1, "parseNativeAds"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tq;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->d:Landroid/content/Context;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sy$4;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/tq;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->e:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Z)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->f:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tq;->c(Z)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->g:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tq;->b(Z)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(I)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tq;->e(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->c:Ljava/lang/String;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;J)V

    return-void
.end method

.method private c(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 6

    const-string v0, "ApiProcessor"

    const-string v1, "parseRewardAds"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ta;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->d:Landroid/content/Context;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sy$3;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ta;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ta$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->c:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/Map;J)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;J)V"
        }
    .end annotation

    const-string v0, "api parser"

    const-string v1, "ApiProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_41

    :cond_e
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "adType: %d"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-direct {p0, v3, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(ILcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;J)V

    goto :goto_16

    :cond_41
    :goto_41
    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->e:Z

    return-void
.end method

.method public a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->e:Z

    return v0
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->f:Z

    return-void
.end method

.method public b()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->f:Z

    return v0
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy;->g:Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sy.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.sy$1)
.class Lcom/huawei/openalliance/ad/ppskit/sy$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sy;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$1;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/sy$1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$1;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$1;->a:I

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(II)V

    return-void
.end method

.method public a(Ljava/util/Map;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$1;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(Ljava/util/Map;Ljava/util/Map;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sy.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.sy$2)
.class Lcom/huawei/openalliance/ad/ppskit/sy$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/tm$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sy;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$2;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/sy$2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$2;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$2;->a:I

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(II)V

    return-void
.end method

.method public a(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$2;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$2;->a:I

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(ILjava/util/Map;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sy.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.sy$3)
.class Lcom/huawei/openalliance/ad/ppskit/sy$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ta$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sy;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->a:I

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(II)V

    return-void
.end method

.method public a(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_15

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_15

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->a:I

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(ILjava/util/Map;)V

    return-void

    :cond_15
    :goto_15
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object p1

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$3;->a:I

    const/16 v1, 0xcc

    invoke-interface {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(II)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sy.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.sy$4)
.class Lcom/huawei/openalliance/ad/ppskit/sy$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/tq$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sy;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sy;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$4;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/sy$4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(IZ)V
    .registers 4

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sy$4;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object p2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$4;->a:I

    invoke-interface {p2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(II)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public a(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sy$4;->b:Lcom/huawei/openalliance/ad/ppskit/sy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sy;->a(Lcom/huawei/openalliance/ad/ppskit/sy;)Lcom/huawei/openalliance/ad/ppskit/sy$a;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sy$4;->a:I

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(ILjava/util/Map;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sy.a (com.huawei.openalliance.ad.ppskit.sy$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/sy$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(II)V
.end method

.method public abstract a(IIZ)V
.end method

.method public abstract a(ILjava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation
.end method

.method public abstract a(Ljava/util/Map;Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation
.end method

###### Class com.huawei.openalliance.ad.ppskit.lk (com.huawei.openalliance.ad.ppskit.lk)
.class public Lcom/huawei/openalliance/ad/ppskit/lk;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "LinkedLandVideoViewAdapter"

.field private static c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

.field private e:Lcom/huawei/openalliance/ad/ppskit/lm;

.field private f:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

.field private g:Lcom/huawei/openalliance/ad/ppskit/nz;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/lk$1;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/lk$1;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/lk;->c:Ljava/util/ArrayList;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/lk$2;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/lk$2;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/lk;->d:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/lm;Lcom/huawei/openalliance/ad/ppskit/nz;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->e:Lcom/huawei/openalliance/ad/ppskit/lm;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->g:Lcom/huawei/openalliance/ad/ppskit/nz;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    return-void
.end method

.method private e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->g:Lcom/huawei/openalliance/ad/ppskit/nz;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    if-eqz v1, :cond_d

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->setPlayModeChangeListener(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;)V

    :cond_d
    return-void
.end method


# virtual methods
.method public a()Landroid/view/View;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->e:Lcom/huawei/openalliance/ad/ppskit/lm;

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    return-object v0

    :cond_7
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/lm;->T()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    return-object v0

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->e:Lcom/huawei/openalliance/ad/ppskit/lm;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/ll;

    if-eqz v1, :cond_2e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->g:Lcom/huawei/openalliance/ad/ppskit/nz;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    if-eqz v2, :cond_2e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v2, :cond_2e

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a(Lcom/huawei/openalliance/ad/ppskit/lm;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/lk;->e()V

    return-object v1

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

    return-void
.end method

.method public b()V
    .registers 3

    const-string v0, "LinkedLandVideoViewAdapter"

    const-string v1, "destroy adapter"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->g:Lcom/huawei/openalliance/ad/ppskit/nz;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    if-eqz v1, :cond_12

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a()V

    :cond_12
    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->g:Lcom/huawei/openalliance/ad/ppskit/nz;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b()V

    :cond_b
    return-void
.end method

.method public d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lk;->g:Lcom/huawei/openalliance/ad/ppskit/nz;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c()V

    :cond_b
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.lk.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.lk$1)
.class final Lcom/huawei/openalliance/ad/ppskit/lk$1;
.super Ljava/util/ArrayList;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.lk.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.lk$2)
.class final Lcom/huawei/openalliance/ad/ppskit/lk$2;
.super Ljava/util/ArrayList;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    return-void
.end method

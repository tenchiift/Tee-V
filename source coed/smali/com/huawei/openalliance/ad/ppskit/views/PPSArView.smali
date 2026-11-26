###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView (com.huawei.openalliance.ad.ppskit.views.PPSArView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModelListener;
.implements Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;


# static fields
.field private static final a:Ljava/lang/String; = "PPSArView"

.field private static final b:Ljava/lang/String; = "file:///android_asset/ar/sceneBackground.png"

.field private static final v:J = 0x1f4L


# instance fields
.field private A:Landroid/os/Handler;

.field private B:Ljava/lang/Runnable;

.field private C:Lcom/huawei/openalliance/ad/ppskit/ay;

.field private c:Landroid/widget/RadioGroup;

.field private d:Landroid/widget/RadioButton;

.field private e:Landroid/widget/RadioButton;

.field private f:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

.field private g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

.field private h:Lcom/huawei/openalliance/ad/ppskit/hr;

.field private i:Landroid/widget/ImageView;

.field private j:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

.field private k:I

.field private l:Z

.field private m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private n:Landroid/content/Context;

.field private o:Landroid/widget/RelativeLayout;

.field private p:Landroid/view/View;

.field private q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;",
            ">;"
        }
    .end annotation
.end field

.field private final u:Ljava/lang/String;

.field private w:I

.field private x:I

.field private y:I

.field private z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AR_LOAD_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->u:Ljava/lang/String;

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->z:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->A:Landroid/os/Handler;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->B:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AR_LOAD_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->u:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->z:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->A:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->B:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l:Z

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "AR_LOAD_"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->u:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->z:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->A:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->B:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l:Z

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "AR_LOAD_"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->u:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->z:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->A:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->B:Ljava/lang/Runnable;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->x:I

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->r:Ljava/lang/String;

    return-object p1
.end method

.method private a()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSArView"

    const-string v1, "init radio listener"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c:Landroid/widget/RadioGroup;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    invoke-virtual {v0, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    return-void
.end method

.method private a(I)V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k:I

    if-eq v0, p1, :cond_9

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b()V

    :cond_9
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    const v0, 0x7f0d00ab

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->n:Landroid/content/Context;

    const p1, 0x7f0a0194

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->o:Landroid/widget/RelativeLayout;

    const p1, 0x7f0a0192

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioGroup;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c:Landroid/widget/RadioGroup;

    const p1, 0x7f0a0196

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d:Landroid/widget/RadioButton;

    const p1, 0x7f0a0197

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->e:Landroid/widget/RadioButton;

    const p1, 0x7f0a0195

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i:Landroid/widget/ImageView;

    const p1, 0x7f0a0fcd

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i:Landroid/widget/ImageView;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->n:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->C:Lcom/huawei/openalliance/ad/ppskit/ay;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c()V

    return-void
.end method

.method private a(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;Ljava/util/List;Ljava/util/Map;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    invoke-interface {p1, p0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setModelListener(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModelListener;)V

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setPlaneVisible(Z)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_9
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_29

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->h()Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->z:I

    goto :goto_29

    :cond_26
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_29
    :goto_29
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    if-nez v1, :cond_2f

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->z:I

    :cond_2f
    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->y:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_40

    const-string v1, ""

    goto :goto_4e

    :cond_40
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->a()Ljava/lang/String;

    move-result-object v1

    :goto_4e
    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->r:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "file:///android_asset/ar/sceneBackground.png"

    if-nez v1, :cond_5c

    move-object v1, v2

    goto :goto_6a

    :cond_5c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->g()Ljava/lang/String;

    move-result-object v1

    :goto_6a
    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->s:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7c

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->s:Ljava/lang/String;

    :cond_7c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->r:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->loadModel(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->s:Ljava/lang/String;

    invoke-interface {p1, v1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setBackground(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->getView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->p:Landroid/view/View;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    if-eqz p4, :cond_97

    iget-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l:Z

    invoke-interface {p1, p4}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setArMode(Z)V

    goto :goto_9a

    :cond_97
    invoke-interface {p1, v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setArMode(Z)V

    :goto_9a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->o:Landroid/widget/RelativeLayout;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->p:Landroid/view/View;

    invoke-virtual {p1, p4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Ljava/util/List;Ljava/util/Map;)V

    return-void
.end method

.method private a(Ljava/util/List;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0, v1, p1, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x17

    if-lt p1, p2, :cond_1b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    invoke-virtual {p1, p2}, Landroid/widget/HorizontalScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    :cond_1b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$7;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->setClickItemKListener(Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->A:Landroid/os/Handler;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->B:Ljava/lang/Runnable;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l:Z

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->s:Ljava/lang/String;

    return-object p1
.end method

.method private b()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->u:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->u:Ljava/lang/String;

    const-wide/16 v2, 0x1f4

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->e()Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->y:I

    return p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    return-object p0
.end method

.method private c()V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/hr;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->n:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/huawei/openalliance/ad/ppskit/hr;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->h:Lcom/huawei/openalliance/ad/ppskit/hr;

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    return-object p0
.end method

.method private d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    if-eqz v0, :cond_10

    const-string v0, "PPSArView"

    const-string v1, "handleCloseAd"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;->g()V

    :cond_10
    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(I)V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k:I

    return p1
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d()V

    return-void
.end method

.method private e()Z
    .registers 3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    return v1

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Landroid/widget/RadioButton;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d:Landroid/widget/RadioButton;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Landroid/widget/RadioButton;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->e:Landroid/widget/RadioButton;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    return-object p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->r:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b()V

    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l:Z

    return p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;

    return-object p0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k:I

    return p0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->s:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->x:I

    return p0
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->y:I

    return p0
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;Ljava/util/List;ILjava/util/Map;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;",
            ">;I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->h:Lcom/huawei/openalliance/ad/ppskit/hr;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/hr;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->t:Ljava/util/List;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    invoke-direct {p0, p2, p3, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;Ljava/util/List;Ljava/util/Map;Z)V

    return-void
.end method

.method public b(Z)V
    .registers 3

    if-nez p1, :cond_9

    const-string p1, "PPSArView"

    const-string v0, "WIFI NOT CONNECTED"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public getmCurrentIndex()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    return v0
.end method

.method public l()V
    .registers 1

    return-void
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "PPSArView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSArView"

    const-string v1, "onDetechedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onModelError(ILjava/lang/String;)V
    .registers 5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "model error, msg:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSArView"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->C:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {p1, v0, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public onModelLoaded(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;

    return-void
.end method

.method public onModelPlacedOnArPlane(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;)V
    .registers 3

    const-string p1, "PPSArView"

    const-string v0, "onModelPlaced() called."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onModelSelected(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;)V
    .registers 3

    const-string p1, "PPSArView"

    const-string v0, "model is selected"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    return-void
.end method

.method public setOnArViewLitener(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "arViewLitener:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSArView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->j:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    return-void
.end method

.method public setmCurrentIndex(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->w:I

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSArView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSArView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Z

    move-result v1

    if-eqz v1, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    :cond_21
    const/4 v1, 0x0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Landroid/view/View;->scrollTo(II)V

    return-void

    :cond_2e
    if-lez v0, :cond_6c

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_6c

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmChildViewWidth()I

    move-result v3

    mul-int v3, v3, v0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmScreenWitdh()I

    move-result v0

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmChildViewWidth()I

    move-result v4

    sub-int/2addr v0, v4

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v3, v0

    invoke-virtual {v2, v3, v1}, Landroid/view/View;->scrollTo(II)V

    return-void

    :cond_6c
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmChildViewWidth()I

    move-result v3

    add-int/lit8 v0, v0, 0x1

    mul-int v0, v0, v3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmScreenWitdh()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {v2, v0, v1}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.PPSArView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.PPSArView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .registers 7

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_1d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Landroid/widget/RadioButton;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Landroid/widget/RadioButton;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Landroid/widget/RadioButton;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v2, "mArViewLitener:"

    const-string v3, "PPSArView"

    if-ne p2, p1, :cond_9c

    const-string p1, "3D selected"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    move-result-object p2

    if-nez p2, :cond_40

    goto :goto_41

    :cond_40
    const/4 v1, 0x0

    :goto_41
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    move-result-object p1

    const-string p2, "1"

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object p1

    if-eqz p1, :cond_105

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setArMode(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_105

    const-string p1, "model 3d"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    return-void

    :cond_9c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Landroid/widget/RadioButton;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne p2, p1, :cond_106

    const-string p1, "AR selected"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;

    move-result-object p1

    const-string p2, "2"

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object p1

    if-eqz p1, :cond_105

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->l(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Z

    move-result p1

    if-nez p1, :cond_105

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object p1

    invoke-interface {p1, v1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setArMode(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_105

    const-string p1, "model ar"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    :cond_105
    return-void

    :cond_106
    const-string p1, "wrong button clicked"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.views.PPSArView$5)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->m(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->removeModel(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IModel;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSArView"

    const-string v3, "load model, position:%s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->g()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_79

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    const-string v2, "file:///android_asset/ar/sceneBackground.png"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;Ljava/lang/String;)Ljava/lang/String;

    :cond_79
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->loadModel(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->o(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->setBackground(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.views.PPSArView$6)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Z

    move-result p1

    if-nez p1, :cond_4d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object p3

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmScreenWitdh()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    add-int/2addr p3, p2

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmChildViewWidth()I

    move-result p2

    div-int/2addr p3, p2

    invoke-static {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->q(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p2

    if-eq p1, p2, :cond_8d

    :goto_3a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)V

    return-void

    :cond_4d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object p3

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmScreenWitdh()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    add-int/2addr p3, p2

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->getmChildViewWidth()I

    move-result p2

    div-int/2addr p3, p2

    invoke-static {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->p(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p3

    sub-int/2addr p2, p3

    add-int/lit8 p2, p2, -0x1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->q(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result p2

    if-eq p1, p2, :cond_8d

    goto :goto_3a

    :cond_8d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSArView.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.views.PPSArView$7)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->n(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)I

    move-result v0

    if-eq v0, p1, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;)V

    :cond_12
    return-void
.end method

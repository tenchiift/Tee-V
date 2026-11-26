###### Class com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView (com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;
.super Landroid/widget/LinearLayout;


# static fields
.field public static final i:F = 0.8f

.field public static final j:F = 6.0f

.field private static final p:Ljava/lang/String; = "PPSBaseDialogContentView"

.field private static final q:F = 0.86f

.field private static final r:F = 0.6f

.field private static final s:F = 0.6f


# instance fields
.field protected a:Landroid/view/View;

.field protected b:Landroid/view/View;

.field protected c:Landroid/view/View;

.field protected d:F

.field protected e:[I

.field protected f:[I

.field protected g:I

.field protected h:I

.field protected k:I

.field protected l:I

.field protected m:Ljava/lang/Boolean;

.field protected n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;

.field protected o:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->g:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->o:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->e(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result p2

    int-to-float p2, p2

    const v0, 0x3f4ccccd    # 0.8f

    mul-float p2, p2, v0

    float-to-int p2, p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->g:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->o:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->e(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result p2

    int-to-float p2, p2

    const p3, 0x3f4ccccd    # 0.8f

    mul-float p2, p2, p3

    float-to-int p2, p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->g:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->o:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->e(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result p2

    int-to-float p2, p2

    const p3, 0x3f4ccccd    # 0.8f

    mul-float p2, p2, p3

    float-to-int p2, p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->g:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->o:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->e(Landroid/content/Context;)V

    return-void
.end method

.method private a(Landroid/view/View;I)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;Landroid/view/View;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a(Landroid/view/View;I)V

    return-void
.end method

.method private e(Landroid/content/Context;)V
    .registers 4

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-void

    :catchall_10
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "PPSBaseDialogContentView"

    const-string v1, "init ex: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public a(I)V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->k:I

    if-le v0, p1, :cond_7

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->k:I

    :cond_7
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->l:I

    if-le v0, p1, :cond_e

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->l:I

    :cond_e
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a()V

    return-void
.end method

.method public abstract a(Landroid/content/Context;)V
.end method

.method public a([I[I)V
    .registers 4

    if-eqz p1, :cond_13

    if-nez p2, :cond_5

    goto :goto_13

    :cond_5
    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->e:[I

    array-length p1, p2

    invoke-static {p2, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->f:[I

    :cond_13
    :goto_13
    return-void
.end method

.method public abstract b(Landroid/content/Context;)V
.end method

.method public b()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->f:[I

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->e:[I

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public c()V
    .registers 1

    return-void
.end method

.method public c(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    const v1, 0x3f19999a    # 0.6f

    if-eqz v0, :cond_c

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    return-void

    :cond_c
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1b

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    return-void

    :cond_1b
    const p1, 0x3f5c28f6    # 0.86f

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    return-void
.end method

.method public d(Landroid/content/Context;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    if-eqz v0, :cond_7a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->p(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result v1

    instance-of v2, p1, Landroid/app/Activity;

    if-eqz v2, :cond_55

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_3d

    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_39
    move v4, v1

    move v1, v0

    move v0, v4

    goto :goto_55

    :cond_3d
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    goto :goto_39

    :cond_55
    :goto_55
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result p1

    const/4 v3, 0x1

    if-ne p1, v3, :cond_6b

    int-to-float p1, v0

    :goto_63
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->h:I

    goto :goto_71

    :cond_6b
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    goto :goto_63

    :goto_71
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->h:I

    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7a
    return-void
.end method

.method public getViewWidthPercent()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->d:F

    return v0
.end method

.method public getViewWith()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->h:I

    return v0
.end method

.method public setAdContentData(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 2

    return-void
.end method

.method public setContentInfo(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    return-void
.end method

.method public setPaddingStart(I)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->k:I

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->l:I

    goto :goto_10

    :cond_c
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->k:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->l:I

    :goto_10
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a()V

    return-void
.end method

.method public setShowWhyThisAd(Z)V
    .registers 2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->m:Ljava/lang/Boolean;

    return-void
.end method

.method public setViewClickListener(Lcom/huawei/openalliance/ad/ppskit/yt;)V
    .registers 2

    return-void
.end method

.method public setWhyThisAdClickListener(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->b:Landroid/view/View;

    iget v3, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->g:I

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;Landroid/view/View;I)V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_24

    return-void

    :catchall_24
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSBaseDialogContentView"

    const-string v2, "onGlobalLayout error: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView.a (com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method

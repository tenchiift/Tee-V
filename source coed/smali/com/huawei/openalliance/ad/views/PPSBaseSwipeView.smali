###### Class com.huawei.openalliance.ad.views.PPSBaseSwipeView (com.huawei.openalliance.ad.views.PPSBaseSwipeView)
.class public Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;


# instance fields
.field protected F:Lcom/huawei/openalliance/ad/views/ScanningView;

.field protected S:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private Code(Landroid/view/View;)Landroid/graphics/Bitmap;
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    invoke-virtual {p1}, Landroid/view/View;->buildDrawingCache()V

    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    if-lez v2, :cond_27

    if-lez v3, :cond_27

    if-nez v1, :cond_1e

    goto :goto_27

    :cond_1e
    const/4 v0, 0x0

    invoke-static {v1, v0, v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->destroyDrawingCache()V

    return-object v0

    :cond_27
    :goto_27
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->getViewTag()Ljava/lang/String;

    move-result-object p1

    const-string v1, "captureWidget NULL"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;Landroid/view/View;)Landroid/graphics/Bitmap;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->Code(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->F:Lcom/huawei/openalliance/ad/views/ScanningView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ScanningView;->V()V

    :cond_7
    return-void
.end method

.method public getViewTag()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSSplashSwipeClickView"

    return-object v0
.end method

.method public onSizeChanged(IIII)V
    .registers 8

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->getViewTag()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    const/4 p1, 0x3

    aput-object p4, v1, p1

    const-string p1, "w=%s, h=%s, oldw=%s, oldh=%s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->S:Landroid/widget/ImageView;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBaseSwipeView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSBaseSwipeView$1)
.class Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->getViewTag()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->S:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->S:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "POST %s %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->F:Lcom/huawei/openalliance/ad/views/ScanningView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ScanningView;->getSrcBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->F:Lcom/huawei/openalliance/ad/views/ScanningView;

    iget-object v2, v0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->S:Landroid/widget/ImageView;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/ScanningView;->setSrcBitmap(Landroid/graphics/Bitmap;)V

    :cond_43
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->F:Lcom/huawei/openalliance/ad/views/ScanningView;

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/ScanningView;->Code()V

    :cond_4c
    return-void
.end method

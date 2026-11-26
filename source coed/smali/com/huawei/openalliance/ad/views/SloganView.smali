###### Class com.huawei.openalliance.ad.views.SloganView (com.huawei.openalliance.ad.views.SloganView)
.class public Lcom/huawei/openalliance/ad/views/SloganView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/kj;


# instance fields
.field private B:I

.field private C:I

.field private D:F

.field private F:Landroid/view/View;

.field private I:Lcom/huawei/hms/ads/ja;

.field private S:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->C:I

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->S:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/SloganView;->B:I

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/views/SloganView;->V(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;III)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->C:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/SloganView;->S:I

    iput p3, p0, Lcom/huawei/openalliance/ad/views/SloganView;->B:I

    invoke-direct {p0, p4}, Lcom/huawei/openalliance/ad/views/SloganView;->V(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/SloganView;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/SloganView;->F:Landroid/view/View;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/SloganView;Landroid/view/View;)Landroid/view/View;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->F:Landroid/view/View;

    return-object p1
.end method

.method private Code(II)V
    .registers 7

    if-lez p1, :cond_4e

    if-lez p2, :cond_4e

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    int-to-float p2, p2

    div-float/2addr p1, p2

    iget p2, p0, Lcom/huawei/openalliance/ad/views/SloganView;->D:F

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "SloganView"

    const-string v1, "ratio: %s diff: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const v1, 0x3c23d70a    # 0.01f

    cmpl-float p2, p2, v1

    if-lez p2, :cond_4e

    iput p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->D:F

    const p2, 0x3f666666    # 0.9f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_44

    iget p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->C:I

    if-lez p1, :cond_44

    const-string p2, "pick wideSloganResId"

    :goto_40
    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    :cond_44
    iget p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->B:I

    const-string p2, "pick defaultSloganResId"

    goto :goto_40

    :goto_49
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/SloganView;->I:Lcom/huawei/hms/ads/ja;

    invoke-interface {p2, p1, v3}, Lcom/huawei/hms/ads/ja;->Code(IZ)V

    :cond_4e
    return-void
.end method

.method private V(I)V
    .registers 3

    new-instance p1, Lcom/huawei/hms/ads/in;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lcom/huawei/hms/ads/in;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/kj;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->I:Lcom/huawei/hms/ads/ja;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SloganView;->F:Landroid/view/View;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SloganView;->I:Lcom/huawei/hms/ads/ja;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->B:I

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/ja;->Code(IZ)V

    :cond_c
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public Code(I)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/views/SloganView$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/views/SloganView$1;-><init>(Lcom/huawei/openalliance/ad/views/SloganView;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V()V
    .registers 2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public getOrientation()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/SloganView;->S:I

    return v0
.end method

.method public onSizeChanged(IIII)V
    .registers 9

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object p3, v2, v0

    const/4 p3, 0x3

    aput-object p4, v2, p3

    const-string p3, "SloganView"

    const-string p4, "onSizeChanged w: %d h: %d oldw: %d oldh: %d"

    invoke-static {p3, p4, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/SloganView;->Code(II)V

    return-void
.end method

.method public setSloganShowListener(Lcom/huawei/hms/ads/ko;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SloganView;->I:Lcom/huawei/hms/ads/ja;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/ja;->Code(Lcom/huawei/hms/ads/ko;)V

    return-void
.end method

.method public setWideSloganResId(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/SloganView;->C:I

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.SloganView.AnonymousClass1 (com.huawei.openalliance.ad.views.SloganView$1)
.class Lcom/huawei/openalliance/ad/views/SloganView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/views/SloganView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/SloganView;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->V:Lcom/huawei/openalliance/ad/views/SloganView;

    iput p2, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->V:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/SloganView;->Code(Lcom/huawei/openalliance/ad/views/SloganView;)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->V:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/SloganView;->Code(Lcom/huawei/openalliance/ad/views/SloganView;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_3d

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->V:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->V:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->V:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/views/SloganView;->Code(Lcom/huawei/openalliance/ad/views/SloganView;Landroid/view/View;)Landroid/view/View;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->V:Lcom/huawei/openalliance/ad/views/SloganView;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3d
    iget v1, p0, Lcom/huawei/openalliance/ad/views/SloganView$1;->Code:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

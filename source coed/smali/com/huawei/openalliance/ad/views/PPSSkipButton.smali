###### Class com.huawei.openalliance.ad.views.PPSSkipButton (com.huawei.openalliance.ad.views.PPSSkipButton)
.class public Lcom/huawei/openalliance/ad/views/PPSSkipButton;
.super Landroid/widget/FrameLayout;


# static fields
.field private static B:I = 0x4

.field private static C:I = 0x10

.field private static final Code:Ljava/lang/String; = "PPSSkipButton"

.field private static D:I = 0x18

.field private static F:I = 0x18

.field private static I:I = 0x10

.field private static S:I = 0x10

.field private static V:I = 0x10


# instance fields
.field private b:Landroid/content/Context;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:I

.field private f:I

.field private g:I

.field private final h:Ljava/lang/String;

.field private i:Lcom/huawei/hms/ads/fs;

.field private j:Z

.field private k:Landroid/content/res/Resources;

.field private l:Landroid/widget/TextView;

.field private m:Z

.field private n:I

.field private o:F

.field private p:I

.field private q:Z

.field private r:Z

.field private s:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;IIILjava/lang/String;ZIFIZ)V
    .registers 14

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->m:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->q:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->s:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->V()V

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->e:I

    iput p4, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->f:I

    iput p5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    if-eqz p6, :cond_23

    goto :goto_25

    :cond_23
    const-string p6, "tr"

    :goto_25
    iput-object p6, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    sget p3, Lcom/huawei/hms/ads/splash/R$string;->hiad_default_skip_text:I

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->c:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->d:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->j:Z

    iput p8, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->n:I

    iput p9, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->o:F

    iput p10, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->p:I

    iput-boolean p11, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->q:Z

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->r:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->I()V

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->s:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Z()V

    return-void
.end method

.method private Code(Z)I
    .registers 5

    if-eqz p1, :cond_5

    sget v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->F:I

    goto :goto_7

    :cond_5
    sget v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->I:I

    :goto_7
    const/4 v1, 0x5

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->f:I

    if-ne v1, v2, :cond_14

    if-eqz p1, :cond_11

    sget p1, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->D:I

    return p1

    :cond_11
    sget p1, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->S:I

    return p1

    :cond_14
    return v0
.end method

.method public static synthetic Code()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code:Ljava/lang/String;

    return-object v0
.end method

.method private Code(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    sget v0, Lcom/huawei/hms/ads/splash/R$string;->hiad_default_skip_text_time:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_12
    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSSkipButton;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->s:Z

    return p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSSkipButton;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->s:Z

    return p1
.end method

.method private I()V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/splash/R$layout;->hiad_view_skip_button:I

    invoke-static {v0, v1, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->hiad_skip_text:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->o:F

    const/4 v1, 0x0

    const/4 v2, 0x1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_59

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->d(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    const/4 v1, 0x2

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->o:F

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->p:I

    if-lez v0, :cond_59

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    int-to-float v0, v0

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setHeight(I)V

    goto :goto_59

    :cond_41
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->p:I

    if-lez v0, :cond_59

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHeight(I)V

    :cond_59
    :goto_59
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdPaddingPx()I

    move-result v1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdPaddingPx()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdLeftPaddingPx()I

    move-result v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdTopPaddingPx()I

    move-result v1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdRightPaddingPx()I

    move-result v3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdBottomPaddingPx()I

    move-result v4

    invoke-virtual {p0, v0, v1, v3, v4}, Landroid/view/View;->setPaddingRelative(IIII)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setClickable(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdLayoutParams()Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSSkipButton;)Lcom/huawei/hms/ads/fs;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->i:Lcom/huawei/hms/ads/fs;

    return-object p0
.end method

.method private V()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    if-eqz v0, :cond_75

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    if-nez v1, :cond_9

    goto :goto_75

    :cond_9
    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_skip_phone_margin:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->V:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_skip_phone_margin_top:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->I:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_skip_third_margin:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->B:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_skip_tablet_margin:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->C:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_skip_tablet_margin_top:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->S:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_skip_phone_margin_bottom:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->F:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v2, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_skip_tablet_margin_bottom:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v0

    sput v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->D:I

    :cond_75
    :goto_75
    return-void
.end method

.method private Z()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSSkipButton;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private getHorizontalSideGapDpSize()I
    .registers 4

    sget v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->V:I

    const/4 v1, 0x5

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->f:I

    if-ne v1, v2, :cond_9

    sget v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->C:I

    :cond_9
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->r:Z

    if-nez v1, :cond_f

    sget v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->B:I

    :cond_f
    return v0
.end method

.method private getHorizontalSideMarginDp()I
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getHorizontalSideGapDpSize()I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    sub-int/2addr v0, v1

    return v0
.end method

.method private getHorizontalSidePaddingDp()I
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getHorizontalSideGapDpSize()I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method private getSkipAdBottomMarginPx()I
    .registers 6

    const-string v0, "lr"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_57

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->j:Z

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    goto :goto_17

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;)I

    move-result v0

    :goto_17
    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->e:I

    if-nez v2, :cond_31

    const/4 v2, 0x5

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->f:I

    if-eq v2, v3, :cond_31

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/m;->S(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_31

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_31

    const/4 v0, 0x0

    :cond_31
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->j:Z

    if-nez v2, :cond_4b

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    if-eqz v2, :cond_4b

    sget-object v2, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v1, "navigation bar h: %d"

    invoke-static {v2, v1, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getVerticalSideBottomMarginDp()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v1, v0

    :cond_57
    return v1
.end method

.method private getSkipAdBottomPaddingPx()I
    .registers 3

    const-string v0, "lr"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getVerticalSidePaddingDp()I

    move-result v1

    :goto_10
    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;F)I

    move-result v0

    return v0

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    goto :goto_10
.end method

.method private getSkipAdLayoutParams()Landroid/widget/RelativeLayout$LayoutParams;
    .registers 9

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const-string v1, "lr"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/16 v1, 0xc

    :goto_12
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_19

    :cond_16
    const/16 v1, 0xa

    goto :goto_12

    :goto_19
    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdLeftMarginPx()I

    move-result v1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdTopMarginPx()I

    move-result v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdRightMarginPx()I

    move-result v3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getSkipAdBottomMarginPx()I

    move-result v4

    const/4 v5, 0x1

    iget v6, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->e:I

    const-string v7, "tr"

    if-ne v5, v6, :cond_41

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6c

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->n:I

    add-int/2addr v2, v5

    goto :goto_6c

    :cond_41
    iget-boolean v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->q:Z

    if-nez v5, :cond_48

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->n:I

    add-int/2addr v3, v5

    :cond_48
    iget-boolean v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->r:Z

    if-eqz v5, :cond_55

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v5

    add-int/2addr v5, v3

    move v3, v5

    goto :goto_5b

    :cond_55
    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v3

    :goto_5b
    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6c

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr v2, v5

    :cond_6c
    :goto_6c
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    return-object v0
.end method

.method private getSkipAdLeftMarginPx()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method private getSkipAdLeftPaddingPx()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v1, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_margin_m:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    return v0
.end method

.method private getSkipAdPaddingPx()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->k:Landroid/content/res/Resources;

    sget v1, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_margin_l:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    return v0
.end method

.method private getSkipAdRightMarginPx()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getHorizontalSideMarginDp()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method private getSkipAdRightPaddingPx()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getHorizontalSidePaddingDp()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method private getSkipAdTopMarginPx()I
    .registers 3

    const-string v0, "lr"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getVerticalSideMarginDp()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;F)I

    move-result v0

    return v0
.end method

.method private getSkipAdTopPaddingPx()I
    .registers 3

    const-string v0, "lr"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    :goto_e
    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;F)I

    move-result v0

    return v0

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->getTopPaddingDp()I

    move-result v1

    goto :goto_e
.end method

.method private getTopPaddingDp()I
    .registers 3

    const/4 v0, 0x5

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->f:I

    if-ne v0, v1, :cond_8

    sget v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->S:I

    goto :goto_a

    :cond_8
    sget v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->I:I

    :goto_a
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method private getVerticalSideBottomMarginDp()I
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(Z)I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    if-ge v0, v1, :cond_b

    const/4 v0, 0x0

    return v0

    :cond_b
    sub-int/2addr v0, v1

    return v0
.end method

.method private getVerticalSideMarginDp()I
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(Z)I

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    if-ge v1, v2, :cond_a

    return v0

    :cond_a
    sub-int/2addr v1, v2

    return v1
.end method

.method private getVerticalSidePaddingDp()I
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(Z)I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->g:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method


# virtual methods
.method public Code(I)V
    .registers 7

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->m:Z

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_38

    :try_start_c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->d:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v0, v1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code:Ljava/lang/String;

    const-string v1, "updateLeftTime : %s"

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v4

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_30
    .catch Ljava/util/IllegalFormatException; {:try_start_c .. :try_end_30} :catch_31

    return-void

    :catch_31
    sget-object p1, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code:Ljava/lang/String;

    const-string v0, "updateLeftTime IllegalFormatException"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->l:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setAdMediator(Lcom/huawei/hms/ads/fs;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->i:Lcom/huawei/hms/ads/fs;

    return-void
.end method

.method public setLinkedOnTouchListener(Landroid/view/View$OnTouchListener;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public setShowLeftTime(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->m:Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSkipButton.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSSkipButton$1)
.class Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSSkipButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSkipButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 9

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v1, 0x1

    if-nez p2, :cond_4e

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p2

    if-eqz p2, :cond_2e

    invoke-static {}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    aput-object v3, v4, v1

    const-string v2, "touch down skipAdButton x=%f, y=%f"

    invoke-static {p2, v2, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(Lcom/huawei/openalliance/ad/views/PPSSkipButton;)Z

    move-result p2

    if-nez p2, :cond_4e

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->V(Lcom/huawei/openalliance/ad/views/PPSSkipButton;)Lcom/huawei/hms/ads/fs;

    move-result-object p2

    if-eqz p2, :cond_4e

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-static {p2, v1}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(Lcom/huawei/openalliance/ad/views/PPSSkipButton;Z)Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSkipButton$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->V(Lcom/huawei/openalliance/ad/views/PPSSkipButton;)Lcom/huawei/hms/ads/fs;

    move-result-object p2

    float-to-int p1, p1

    float-to-int v0, v0

    invoke-interface {p2, p1, v0}, Lcom/huawei/hms/ads/fs;->Code(II)V

    :cond_4e
    return v1
.end method

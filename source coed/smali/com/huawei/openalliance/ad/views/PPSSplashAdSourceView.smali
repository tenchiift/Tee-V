###### Class com.huawei.openalliance.ad.views.PPSSplashAdSourceView (com.huawei.openalliance.ad.views.PPSSplashAdSourceView)
.class public Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private B:Lcom/huawei/hms/ads/fs;

.field private C:Ljava/lang/Integer;

.field private D:Z

.field private F:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/gb;",
            ">;"
        }
    .end annotation
.end field

.field private I:Landroid/widget/TextView;

.field private L:Z

.field private S:Ljava/lang/Integer;

.field private V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

.field private a:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    return-void
.end method

.method private Code(IIZIILandroid/widget/RelativeLayout$LayoutParams;)V
    .registers 8

    const/16 v0, 0xa

    invoke-virtual {p6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v0, 0x15

    invoke-virtual {p6, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iput p4, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p6, p4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iput p5, p6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-nez p2, :cond_6b

    if-nez p3, :cond_20

    iget p2, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    add-int/2addr p2, p1

    invoke-virtual {p6, p2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget p2, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    add-int/2addr p2, p1

    iput p2, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :cond_20
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_46

    iget p1, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {p6, p2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget p1, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    goto :goto_5b

    :cond_46
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {p6, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p1

    iput p1, p6, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :goto_5b
    iget p1, p6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 p3, 0x41400000    # 12.0f

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-void

    :cond_6b
    add-int/2addr p5, p1

    iput p5, p6, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->getRootLayoutId()I

    move-result v0

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_ad_label:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_ad_source:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->I:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->q()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->k()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_1a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->k()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/metadata/AdSource;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, v2

    :goto_1b
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4e

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    new-instance v4, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;

    iget-boolean v7, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    iget-object v8, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->C:Ljava/lang/Integer;

    iget-object v9, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->B:Lcom/huawei/hms/ads/fs;

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v4 .. v9}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/lang/Integer;Lcom/huawei/hms/ads/fs;)V

    iget-object p1, v5, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->F:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/huawei/hms/ads/gb;

    :cond_3b
    iget-boolean p1, v5, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    invoke-virtual {v3, v4, v2, v6, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$a;Lcom/huawei/hms/ads/gb;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    iget-object p1, v5, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    iget-boolean v2, v5, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    invoke-virtual {p1, v1, v0, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/AdSource;Ljava/lang/String;Z)V

    iget-object p1, v5, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    const/4 v0, 0x0

    :goto_4a
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4e
    move-object v5, p0

    iget-object p1, v5, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    const/16 v0, 0x8

    goto :goto_4a
.end method

.method private Code(ZIIZIILandroid/widget/RelativeLayout$LayoutParams;)V
    .registers 9

    const/16 v0, 0xc

    invoke-virtual {p7, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v0, 0x14

    invoke-virtual {p7, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iput p5, p7, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p7, p5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iput p6, p7, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    if-nez p3, :cond_83

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_2b

    if-eqz p4, :cond_2b

    iget p3, p7, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    add-int/2addr p3, p2

    invoke-virtual {p7, p3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget p3, p7, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    add-int/2addr p3, p2

    iput p3, p7, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    goto :goto_5f

    :cond_2b
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_4a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_5f

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_5f

    :cond_4a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p7, p2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p2

    iput p2, p7, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    :cond_5f
    :goto_5f
    if-nez p1, :cond_90

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_75

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->S(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_90

    :cond_75
    iget p1, p7, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p7, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    return-void

    :cond_83
    if-nez p1, :cond_90

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p1

    add-int/2addr p1, p6

    iput p1, p7, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    :cond_90
    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)Z
    .registers 8

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_c

    return v0

    :cond_c
    if-eqz p1, :cond_49

    if-nez p2, :cond_11

    goto :goto_49

    :cond_11
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq p0, v3, :cond_21

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v4, 0x4

    if-ne p0, v4, :cond_2e

    :cond_21
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v1, :cond_48

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v2, :cond_2e

    goto :goto_48

    :cond_2e
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v1, :cond_3a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v2, :cond_47

    :cond_3a
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v3, :cond_48

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v2, :cond_47

    goto :goto_48

    :cond_47
    return v0

    :cond_48
    :goto_48
    return v3

    :cond_49
    :goto_49
    return v0
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object p1

    if-eqz p1, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->I:Landroid/widget/TextView;

    if-eqz v0, :cond_29

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->D()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->I:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->I:Landroid/widget/TextView;

    const/4 v0, 0x0

    :goto_20
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_24
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->I:Landroid/widget/TextView;

    const/16 v0, 0x8

    goto :goto_20

    :cond_29
    return-void
.end method

.method private V()Z
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v1, "PPSSplashAdSourceView"

    const-string v4, "isSplashClickable: %s, isShowTransparency: %s"

    invoke-static {v1, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    if-nez v1, :cond_26

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    if-eqz v1, :cond_25

    goto :goto_26

    :cond_25
    return v3

    :cond_26
    :goto_26
    return v0
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->a:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;->Code(Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;)V

    :cond_7
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/gb;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 8

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 v2, 0x1

    aput-object p3, v1, v2

    const/4 v2, 0x2

    aput-object v0, v1, v2

    const-string v0, "PPSSplashAdSourceView"

    const-string v2, "setAdLabelConfig %s %s %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->F:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->C:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->S:Ljava/lang/Integer;

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->D:Z

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZIIZ)V
    .registers 14

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_10

    const-string v1, "ll"

    goto :goto_14

    :cond_10
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r()Ljava/lang/String;

    move-result-object v1

    :goto_14
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_label_side_margin:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    instance-of v3, v2, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v3, :cond_4b

    move-object v7, v2

    check-cast v7, Landroid/widget/RelativeLayout$LayoutParams;

    const-string v2, "tr"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    move-object v0, p0

    if-eqz v1, :cond_40

    move v1, p3

    move v2, p4

    move v3, p5

    move v4, v5

    move v5, v6

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(IIZIILandroid/widget/RelativeLayout$LayoutParams;)V

    goto :goto_48

    :cond_40
    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(ZIIZIILandroid/widget/RelativeLayout$LayoutParams;)V

    move-object v6, v7

    :goto_48
    invoke-virtual {p0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4b
    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public getRootLayoutId()I
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->C:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->S:Ljava/lang/Integer;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->L:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->V()Z

    move-result v0

    if-eqz v0, :cond_17

    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_splash_ad_source_with_click:I

    return v0

    :cond_17
    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_splash_ad_source:I

    return v0
.end method

.method public setAdMediator(Lcom/huawei/hms/ads/fs;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->B:Lcom/huawei/hms/ads/fs;

    return-void
.end method

.method public setTransparencyDialogCallback(Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->a:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashAdSourceView.a (com.huawei.openalliance.ad.views.PPSSplashAdSourceView$a)
.class Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/PPSLabelView$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private B:Lcom/huawei/hms/ads/fs;

.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;",
            ">;"
        }
    .end annotation
.end field

.field private I:Z

.field private V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private Z:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/lang/Integer;Lcom/huawei/hms/ads/fs;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->Code:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->I:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->Z:Ljava/lang/Integer;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->B:Lcom/huawei/hms/ads/fs;

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;ZLjava/lang/Integer;Landroid/widget/RelativeLayout$LayoutParams;Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)Z
    .registers 8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->h()Lcom/huawei/openalliance/ad/views/SplashLinkedVideoView;

    move-result-object p1

    if-nez p1, :cond_f

    const-string p1, "PPSSplashAdSourceView"

    const-string p2, "linked splash container is null"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_f
    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->B:Lcom/huawei/hms/ads/fs;

    invoke-direct {v0, p3, v1}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;-><init>(Ljava/lang/Integer;Lcom/huawei/hms/ads/fs;)V

    new-instance p3, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->B:Lcom/huawei/hms/ads/fs;

    invoke-direct {p3, v1}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$b;-><init>(Lcom/huawei/hms/ads/fs;)V

    invoke-virtual {p5, p2, v0, p3}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->Code(ZLcom/huawei/openalliance/ad/views/PPSLabelView$d;Lcom/huawei/openalliance/ad/views/dsa/a;)V

    invoke-virtual {p1, p5, p4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p5, p2}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenHeight(I)V

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p5, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenWidth(I)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public Code(Lcom/huawei/hms/ads/gb;[I[I)V
    .registers 15

    if-eqz p1, :cond_a

    instance-of v0, p1, Lcom/huawei/openalliance/ad/views/PPSSplashView;

    if-nez v0, :cond_d

    instance-of v1, p1, Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    if-nez v1, :cond_d

    :cond_a
    move-object v5, p0

    goto/16 :goto_c1

    :cond_d
    const/4 v1, 0x2

    invoke-static {p2, v1}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v2

    const-string v3, "PPSSplashAdSourceView"

    if-eqz v2, :cond_1c

    invoke-static {p3, v1}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v2

    if-nez v2, :cond_1f

    :cond_1c
    move-object v5, p0

    goto/16 :goto_bc

    :cond_1f
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_55

    const/4 v2, 0x0

    aget v5, p2, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget v6, p2, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v7, v1, [Ljava/lang/Object;

    aput-object v5, v7, v2

    aput-object v6, v7, v4

    const-string v5, "addTransparencyDialog, loc: %s, %s"

    invoke-static {v3, v5, v7}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    aget v5, p3, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget v6, p3, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v5, v1, v2

    aput-object v6, v1, v4

    const-string v2, "addTransparencyDialog, size: %s, %s"

    invoke-static {v3, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_55
    move-object v1, p1

    check-cast v1, Landroid/widget/RelativeLayout;

    new-instance v9, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v9, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v10, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v10, v2, p2, p3, v4}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;-><init>(Landroid/content/Context;[I[II)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    if-eqz p2, :cond_79

    new-instance p3, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;

    invoke-direct {p3, v10}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;-><init>(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)V

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->setTransparencyDialogCallback(Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;)V

    :cond_79
    if-eqz v0, :cond_a3

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->I:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->Z:Ljava/lang/Integer;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->B:Lcom/huawei/hms/ads/fs;

    invoke-direct {p2, p3, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;-><init>(Ljava/lang/Integer;Lcom/huawei/hms/ads/fs;)V

    new-instance p3, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->B:Lcom/huawei/hms/ads/fs;

    invoke-direct {p3, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$b;-><init>(Lcom/huawei/hms/ads/fs;)V

    invoke-virtual {v10, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->Code(ZLcom/huawei/openalliance/ad/views/PPSLabelView$d;Lcom/huawei/openalliance/ad/views/dsa/a;)V

    invoke-virtual {v1, v10, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {v10, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenHeight(I)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {v10, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenWidth(I)V

    :cond_a1
    move-object v5, p0

    goto :goto_b6

    :cond_a3
    instance-of p2, p1, Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    if-eqz p2, :cond_a1

    move-object v6, p1

    check-cast v6, Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    iget-boolean v7, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->I:Z

    iget-object v8, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->Z:Ljava/lang/Integer;

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->Code(Lcom/huawei/openalliance/ad/views/PPSLinkedView;ZLjava/lang/Integer;Landroid/widget/RelativeLayout$LayoutParams;Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)Z

    move-result p1

    if-nez p1, :cond_b6

    goto :goto_c1

    :cond_b6
    :goto_b6
    iget-object p1, v5, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$a;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v10, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setAdContent(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void

    :goto_bc
    const-string p1, "anchor is invalid."

    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_c1
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashAdSourceView.b (com.huawei.openalliance.ad.views.PPSSplashAdSourceView$b)
.class Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/dsa/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private Code:Lcom/huawei/hms/ads/fs;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fs;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$b;->Code:Lcom/huawei/hms/ads/fs;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$b;->Code:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->B()V

    :cond_7
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashAdSourceView.c (com.huawei.openalliance.ad.views.PPSSplashAdSourceView$c)
.class Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/PPSLabelView$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private Code:Ljava/lang/Integer;

.field private V:Lcom/huawei/hms/ads/fs;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Lcom/huawei/hms/ads/fs;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;->Code:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;->V:Lcom/huawei/hms/ads/fs;

    return-void
.end method

.method private Code(Landroid/content/Context;I)I
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->a(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->I()Z

    move-result v0

    if-nez v0, :cond_30

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v0, 0x1d0b154

    if-lt p1, v0, :cond_16

    goto :goto_30

    :cond_16
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "PPSSplashAdSourceView"

    const-string v2, "HMS version is low, interactMode is %s"

    invoke-static {p1, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x4

    if-ne p2, p1, :cond_2b

    const/4 p2, 0x1

    :cond_2b
    const/4 p1, 0x3

    if-ne p2, p1, :cond_30

    const/4 p1, 0x2

    return p1

    :cond_30
    :goto_30
    return p2
.end method


# virtual methods
.method public Code(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/dj;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/dj;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dj;->Code()V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.huawei.hms.pps.action.PPS_SPLASH_FEEDBACK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;->Code:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;->Code(Landroid/content/Context;I)I

    move-result v1

    const-string v2, "splash_clickable_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Landroid/app/Activity;

    if-nez v1, :cond_47

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_47
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/content/Context;Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$c;->V:Lcom/huawei/hms/ads/fs;

    if-eqz p1, :cond_55

    invoke-interface {p1}, Lcom/huawei/hms/ads/fs;->C()V

    :cond_55
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashAdSourceView.d (com.huawei.openalliance.ad.views.PPSSplashAdSourceView$d)
.class Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;->Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;

    return-void
.end method

.method private Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;->Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->S()V

    :cond_7
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView$d;->Code()V

    return-void
.end method

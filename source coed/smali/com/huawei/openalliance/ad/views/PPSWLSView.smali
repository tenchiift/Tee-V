###### Class com.huawei.openalliance.ad.views.PPSWLSView (com.huawei.openalliance.ad.views.PPSWLSView)
.class public Lcom/huawei/openalliance/ad/views/PPSWLSView;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private B:Lcom/huawei/hms/ads/splash/ChoicesView;

.field private C:Lcom/huawei/hms/ads/fs;

.field private D:Ljava/lang/Integer;

.field private F:Ljava/lang/Integer;

.field private I:Landroid/widget/TextView;

.field private L:Landroid/view/View$OnClickListener;

.field private S:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSLinkedView;",
            ">;"
        }
    .end annotation
.end field

.field private V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Landroid/view/View$OnClickListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->L:Landroid/view/View$OnClickListener;

    return-object p0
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

    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_wls_view:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->splash_why_this_ad:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/splash/ChoicesView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_ad_label_wls:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_ad_source_wls:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->D()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I(Ljava/lang/String;)V

    return-void

    :cond_27
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2e
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->q()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_1a

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    const/4 v1, 0x0

    invoke-virtual {p2, v1, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/AdSource;Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    invoke-virtual {p2, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private Code(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    const-string v2, "tr"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 p1, 0x15

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    sget p1, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_8_dp:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    goto :goto_3b

    :cond_28
    const/16 p1, 0xc

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 p1, 0x14

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    sget p1, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_8_dp:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    :goto_3b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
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

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Lcom/huawei/openalliance/ad/views/PPSLinkedView;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->getPpsLinkedView()Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    move-result-object p0

    return-object p0
.end method

.method private I(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    sget v1, Lcom/huawei/hms/ads/splash/R$id;->hiad_ad_label_wls:I

    const/4 v2, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v2, 0x8

    invoke-virtual {v0, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const-string v2, "tr"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    const/16 p1, 0x10

    :goto_1d
    invoke-virtual {v0, p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_24

    :cond_21
    const/16 p1, 0x11

    goto :goto_1d

    :goto_24
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Lcom/huawei/hms/ads/fs;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->C:Lcom/huawei/hms/ads/fs;

    return-object p0
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ac()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ad()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2a

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_25

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/splash/ChoicesView;->I()V

    goto :goto_2a

    :cond_25
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    invoke-virtual {p2, v0}, Lcom/huawei/hms/ads/splash/ChoicesView;->setAdChoiceIcon(Ljava/lang/String;)V

    :cond_2a
    :goto_2a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSWLSView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private V(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const-string v1, "tr"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    const/16 p1, 0x10

    :goto_17
    sget v1, Lcom/huawei/hms/ads/splash/R$id;->splash_why_this_ad:I

    invoke-virtual {v0, p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_20

    :cond_1d
    const/16 p1, 0x11

    goto :goto_17

    :goto_20
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V:Lcom/huawei/openalliance/ad/views/PPSSplashLabelView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private getPpsLinkedView()Lcom/huawei/openalliance/ad/views/PPSLinkedView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->S:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZIIZ)V
    .registers 15

    const-string v1, "PPSWLSView"

    const-string v2, "positionAndSet. "

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_11

    const-string v1, "ll"

    :goto_f
    move-object v8, v1

    goto :goto_16

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r()Ljava/lang/String;

    move-result-object v1

    goto :goto_f

    :goto_16
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_wls_side_margin:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    sget v3, Lcom/huawei/hms/ads/splash/R$dimen;->hiad_splash_wls_vertical_margin:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    instance-of v2, v1, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v2, :cond_55

    move-object v6, v1

    check-cast v6, Landroid/widget/RelativeLayout$LayoutParams;

    const-string v1, "tr"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    move-object v0, p0

    if-eqz v1, :cond_47

    move v1, p3

    move v2, p4

    move v3, p5

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(IIZIILandroid/widget/RelativeLayout$LayoutParams;)V

    goto :goto_52

    :cond_47
    move v1, p2

    move v2, p3

    move v3, p4

    move-object v7, v6

    move v6, v5

    move v5, v4

    move v4, p5

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(ZIIZIILandroid/widget/RelativeLayout$LayoutParams;)V

    move-object v6, v7

    :goto_52
    invoke-virtual {p0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_55
    invoke-direct {p0, p1, v8}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    invoke-direct {p0, p1, v8}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public Code(Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->F:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->D:Ljava/lang/Integer;

    return-void
.end method

.method public getChoiceViewLoc()[I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Z(Landroid/view/View;)[I

    move-result-object v0

    return-object v0
.end method

.method public getChoiceViewSize()[I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->B:Lcom/huawei/hms/ads/splash/ChoicesView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->B(Landroid/view/View;)[I

    move-result-object v0

    return-object v0
.end method

.method public setAdMediator(Lcom/huawei/hms/ads/fs;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->C:Lcom/huawei/hms/ads/fs;

    return-void
.end method

.method public setChoiceViewOnClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->L:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setPpsLinkedView(Lcom/huawei/openalliance/ad/views/PPSLinkedView;)V
    .registers 3

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView;->S:Ljava/lang/ref/WeakReference;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSWLSView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSWLSView$1)
.class Lcom/huawei/openalliance/ad/views/PPSWLSView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PPSWLSView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSWLSView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSWLSView"

    const-string v1, "choiceView onclick"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Landroid/view/View$OnClickListener;

    move-result-object v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Landroid/view/View$OnClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void

    :cond_1f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p1

    if-eqz p1, :cond_56

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Lcom/huawei/hms/ads/fs;

    move-result-object p1

    if-eqz p1, :cond_3e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->V(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Lcom/huawei/hms/ads/fs;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/fs;->B()V

    :cond_3e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    move-result-object p1

    if-eqz p1, :cond_56

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSWLSView$1;->V:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->I(Lcom/huawei/openalliance/ad/views/PPSWLSView;)Lcom/huawei/openalliance/ad/views/PPSLinkedView;

    move-result-object p1

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLinkedView;->Code(Ljava/lang/Integer;Z)V

    :cond_56
    return-void
.end method

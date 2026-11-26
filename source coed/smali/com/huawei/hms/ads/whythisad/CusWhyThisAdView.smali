###### Class com.huawei.hms.ads.whythisad.CusWhyThisAdView (com.huawei.hms.ads.whythisad.CusWhyThisAdView)
.class public Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private B:Landroid/widget/HorizontalScrollView;

.field private C:Landroid/widget/ScrollView;

.field private D:Lcom/huawei/hms/ads/whythisad/c;

.field private F:Landroid/widget/LinearLayout;

.field private I:Landroid/widget/RelativeLayout;

.field private L:Landroid/widget/RelativeLayout;

.field private S:Landroid/widget/LinearLayout;

.field private V:Landroid/widget/RelativeLayout;

.field private a:Landroid/widget/HorizontalScrollView;

.field private b:Landroid/widget/ScrollView;

.field private c:Landroid/widget/LinearLayout;

.field private d:Landroid/widget/LinearLayout;

.field private e:Lcom/huawei/hms/ads/whythisad/c;

.field private f:Landroid/widget/TextView;

.field private g:Lcom/huawei/hms/ads/whythisad/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/widget/RelativeLayout;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->V:Landroid/widget/RelativeLayout;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Code(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private Code(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    sget p2, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_choices_whythisad_root:I

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_whythisad_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->I:Landroid/widget/RelativeLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_whythisad_horizontal_List:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/HorizontalScrollView;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->a:Landroid/widget/HorizontalScrollView;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_whythisad_horizional_ll_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->c:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->a:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_whythisad_vertical_feedback_List:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->b:Landroid/widget/ScrollView;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_whythisad_vertical_ll_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->d:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->b:Landroid/widget/ScrollView;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_feedback_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->L:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_feedback_horizontal_List:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/HorizontalScrollView;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B:Landroid/widget/HorizontalScrollView;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_feedback_horizional_ll_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->S:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_feedback_vertical_feedback_List:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->C:Landroid/widget/ScrollView;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_feedback_vertical_ll_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->F:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->C:Landroid/widget/ScrollView;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_closed_hint:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->f:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public B()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Z()V

    return-void
.end method

.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->I:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->a:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->b:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->C:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->L:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->f:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B:Landroid/widget/HorizontalScrollView;

    const/16 v1, 0x8

    if-eqz v0, :cond_9

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->C:Landroid/widget/ScrollView;

    if-eqz v0, :cond_10

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->a:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_17

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_17
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->b:Landroid/widget/ScrollView;

    if-eqz v0, :cond_1e

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1e
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->L:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_26
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->f:Landroid/widget/TextView;

    if-eqz v0, :cond_2d

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2d
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->g:Lcom/huawei/hms/ads/whythisad/b;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/whythisad/b;->Code(Ljava/lang/String;)V

    const-string p1, "CusWhyView"

    const-string v0, "SDK processCloseEvent"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->g:Lcom/huawei/hms/ads/whythisad/b;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/whythisad/b;->V()V

    :cond_7
    return-void
.end method

.method public V()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->L:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_9

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->I:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    sget v4, Lcom/huawei/hms/ads/nativead/R$string;->hiad_choices_hide:I

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/huawei/hms/ads/whythisad/a;->Code:Lcom/huawei/hms/ads/whythisad/a;

    invoke-direct {v0, v3, v4}, Lcom/huawei/hms/ads/whythisad/d;-><init>(Ljava/lang/String;Lcom/huawei/hms/ads/whythisad/a;)V

    new-instance v3, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/huawei/hms/ads/nativead/R$string;->hiad_choices_whythisad:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/huawei/hms/ads/whythisad/a;->V:Lcom/huawei/hms/ads/whythisad/a;

    invoke-direct {v3, v4, v5}, Lcom/huawei/hms/ads/whythisad/d;-><init>(Ljava/lang/String;Lcom/huawei/hms/ads/whythisad/a;)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->V:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v3, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->V:Landroid/widget/RelativeLayout;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    if-le v0, v3, :cond_63

    new-instance v0, Lcom/huawei/hms/ads/whythisad/c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->c:Landroid/widget/LinearLayout;

    invoke-direct {v0, v3, p0, v5}, Lcom/huawei/hms/ads/whythisad/c;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;Landroid/widget/LinearLayout;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->e:Lcom/huawei/hms/ads/whythisad/c;

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->a:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->b:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x1

    goto :goto_7a

    :cond_63
    new-instance v0, Lcom/huawei/hms/ads/whythisad/c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->d:Landroid/widget/LinearLayout;

    invoke-direct {v0, v3, p0, v5}, Lcom/huawei/hms/ads/whythisad/c;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;Landroid/widget/LinearLayout;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->e:Lcom/huawei/hms/ads/whythisad/c;

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->a:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->b:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_7a
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->e:Lcom/huawei/hms/ads/whythisad/c;

    invoke-virtual {v0, v4, v2}, Lcom/huawei/hms/ads/whythisad/c;->Code(Ljava/util/List;Z)V

    const-string v0, "CusWhyView"

    const-string v1, "SDK showWhyThisAd end"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Z()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->g:Lcom/huawei/hms/ads/whythisad/b;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/whythisad/b;->Code()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->f:Landroid/widget/TextView;

    const/16 v1, 0x8

    if-eqz v0, :cond_10

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->I:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_17

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_17
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->L:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    if-eqz v0, :cond_1f

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1f
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_26

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->g:Lcom/huawei/hms/ads/whythisad/b;

    if-eqz v3, :cond_33

    invoke-interface {v3}, Lcom/huawei/hms/ads/whythisad/b;->I()Ljava/util/List;

    move-result-object v0

    :cond_33
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_b8

    new-instance v4, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v6, Lcom/huawei/hms/ads/nativead/R$string;->hiad_choices_ad_no_interest:I

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/huawei/hms/ads/whythisad/a;->I:Lcom/huawei/hms/ads/whythisad/a;

    invoke-direct {v4, v5, v6}, Lcom/huawei/hms/ads/whythisad/d;-><init>(Ljava/lang/String;Lcom/huawei/hms/ads/whythisad/a;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v5, Lcom/huawei/hms/ads/whythisad/d;

    sget-object v6, Lcom/huawei/hms/ads/whythisad/a;->Z:Lcom/huawei/hms/ads/whythisad/a;

    invoke-direct {v5, v4, v6}, Lcom/huawei/hms/ads/whythisad/d;-><init>(Ljava/lang/String;Lcom/huawei/hms/ads/whythisad/a;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_56

    :cond_6d
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->V:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v4, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->V:Landroid/widget/RelativeLayout;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v4

    if-le v0, v4, :cond_94

    new-instance v0, Lcom/huawei/hms/ads/whythisad/c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->S:Landroid/widget/LinearLayout;

    invoke-direct {v0, v4, p0, v5}, Lcom/huawei/hms/ads/whythisad/c;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;Landroid/widget/LinearLayout;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->D:Lcom/huawei/hms/ads/whythisad/c;

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->C:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x1

    goto :goto_ab

    :cond_94
    new-instance v0, Lcom/huawei/hms/ads/whythisad/c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->F:Landroid/widget/LinearLayout;

    invoke-direct {v0, v4, p0, v5}, Lcom/huawei/hms/ads/whythisad/c;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;Landroid/widget/LinearLayout;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->D:Lcom/huawei/hms/ads/whythisad/c;

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->C:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_ab
    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->D:Lcom/huawei/hms/ads/whythisad/c;

    invoke-virtual {v0, v3, v2}, Lcom/huawei/hms/ads/whythisad/c;->Code(Ljava/util/List;Z)V

    const-string v0, "CusWhyView"

    const-string v1, "SDK showFeedBackList end"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_b8
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public setOnCloseCallBack(Lcom/huawei/hms/ads/whythisad/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->g:Lcom/huawei/hms/ads/whythisad/b;

    return-void
.end method

###### Class com.huawei.hms.ads.whythisad.CusWhyThisAdView.a (com.huawei.hms.ads.whythisad.CusWhyThisAdView$a)
.class public final enum Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic B:[Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

.field public static final enum Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

.field public static final enum I:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

.field public static final enum V:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

.field public static final enum Z:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    new-instance v1, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    const-string v3, "INIT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->V:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    new-instance v3, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    const-string v5, "SHOWN"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->I:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    new-instance v5, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    const-string v7, "DISLIKED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Z:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->B:[Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;
    .registers 2

    const-class v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->B:[Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    invoke-virtual {v0}, [Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    return-object v0
.end method

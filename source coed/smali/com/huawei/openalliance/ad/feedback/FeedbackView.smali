###### Class com.huawei.openalliance.ad.feedback.FeedbackView (com.huawei.openalliance.ad.feedback.FeedbackView)
.class public Lcom/huawei/openalliance/ad/feedback/FeedbackView;
.super Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

# interfaces
.implements Lcom/huawei/openalliance/ad/feedback/d;


# instance fields
.field private h:Landroid/widget/LinearLayout;

.field private i:Landroid/widget/LinearLayout;

.field private j:Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

.field private k:Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

.field private l:Landroid/view/ViewStub;

.field private m:Lcom/huawei/openalliance/ad/compliance/a;

.field private n:Z

.field private o:Z

.field private p:Lcom/huawei/openalliance/ad/feedback/b;

.field private q:Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;

.field private r:Lcom/huawei/openalliance/ad/feedback/FeedbackView$c;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->o:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->o:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->o:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->o:Z

    return-void
.end method

.method private Code(ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->m:Lcom/huawei/openalliance/ad/compliance/a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/compliance/a;->Code(ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V

    :cond_7
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/feedback/FeedbackView;ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;Ljava/util/List;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;I)V"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    const-string v1, "FeedbackView"

    if-eqz v0, :cond_11

    const-string p1, "feedbackInfoList is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v2, "initFlowLayout, feedType: %s, feedbackList.size: %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2f
    :goto_2f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_48

    goto :goto_2f

    :cond_48
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v5, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_feedback_unlike_label_item:I

    invoke-virtual {v3, v5, p1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    instance-of v5, v3, Landroid/widget/TextView;

    if-eqz v5, :cond_2f

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;

    invoke-direct {v2, p0, p3, v1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;-><init>(Lcom/huawei/openalliance/ad/feedback/FeedbackView;ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2f

    :cond_6f
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result p2

    if-eqz p2, :cond_76

    const/4 v0, -0x1

    :cond_76
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;->setDefaultDisplayMode(I)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v1, Lcom/huawei/hms/ads/nativead/R$id;->complain_extra_area:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v2, Lcom/huawei/hms/ads/nativead/R$id;->dsa_extra_area:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->o:Z

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_53

    if-eqz v0, :cond_3e

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Z()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v5, Lcom/huawei/hms/ads/nativead/R$id;->complain_tv:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->q:Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3e

    :cond_3b
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_3e
    :goto_3e
    if-eqz v1, :cond_5b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->I()Z

    move-result p1

    if-eqz p1, :cond_4f

    :goto_46
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->r:Lcom/huawei/openalliance/ad/feedback/FeedbackView$c;

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_4f
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_53
    if-eqz v0, :cond_58

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_58
    if-eqz v1, :cond_5b

    goto :goto_46

    :cond_5b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/feedback/FeedbackView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->n:Z

    return p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/feedback/FeedbackView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->n:Z

    return p1
.end method

.method private I()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/feedback/b;->B()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/feedback/b;->C()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    return v1
.end method

.method private setArrowBitMap(Landroid/widget/ImageView;)V
    .registers 4

    if-eqz p1, :cond_19

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_feedback_right_arrow:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_19
    return-void
.end method


# virtual methods
.method public Code()V
    .registers 9

    const-string v0, "FeedbackView"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v3

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->o:Z

    const-string v3, "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s"

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->c:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v4, v7, v2

    aput-object v5, v7, v1

    invoke-static {v0, v3, v7}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V()Z

    move-result v3

    if-nez v3, :cond_31

    goto :goto_35

    :cond_31
    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    if-nez v3, :cond_36

    :goto_35
    return-void

    :cond_36
    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->b:I

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->c:I

    invoke-virtual {v3, v4, v2, v5, v2}, Landroid/view/View;->setPadding(IIII)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    if-eqz v3, :cond_82

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/feedback/b;->Code()Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/feedback/b;->V()Ljava/util/List;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/feedback/b;->I()Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    move-result-object v5

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/p;->Code(Ljava/util/List;)Z

    move-result v7

    if-eqz v7, :cond_64

    iget-object v7, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->h:Landroid/widget/LinearLayout;

    invoke-static {v7, v1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;Z)Z

    iget-object v7, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->j:Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

    invoke-direct {p0, v7, v3, v6}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;Ljava/util/List;I)V

    goto :goto_69

    :catchall_62
    move-exception v3

    goto :goto_93

    :cond_64
    iget-object v3, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->h:Landroid/widget/LinearLayout;

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;Z)Z

    :goto_69
    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/p;->Code(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_7a

    iget-object v3, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->i:Landroid/widget/LinearLayout;

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;Z)Z

    iget-object v3, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->k:Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

    invoke-direct {p0, v3, v4, v1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;Ljava/util/List;I)V

    goto :goto_7f

    :cond_7a
    iget-object v3, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->i:Landroid/widget/LinearLayout;

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;Z)Z

    :goto_7f
    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V

    :cond_82
    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->e:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v3, v4}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_92
    .catchall {:try_start_4 .. :try_end_92} :catchall_62

    return-void

    :goto_93
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    const-string v2, "adapterView error, %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(Landroid/content/Context;)V
    .registers 4

    :try_start_0
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_feedback_view:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_positive_ll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->h:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_negative_ll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->i:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_view_root:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->I:Landroid/view/View;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_scrollview:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->B:Landroid/view/View;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_positive_flv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->j:Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_negative_flv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->k:Lcom/huawei/openalliance/ad/feedback/FlowLayoutView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_viewstub:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewStub;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->l:Landroid/view/ViewStub;

    new-instance p1, Lcom/huawei/openalliance/ad/feedback/b;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/feedback/b;-><init>(Lcom/huawei/openalliance/ad/feedback/FeedbackView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    new-instance p1, Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->q:Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;

    new-instance p1, Lcom/huawei/openalliance/ad/feedback/FeedbackView$c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$c;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->r:Lcom/huawei/openalliance/ad/feedback/FeedbackView$c;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->q:Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->Code(Lcom/huawei/openalliance/ad/feedback/b;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->r:Lcom/huawei/openalliance/ad/feedback/FeedbackView$c;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->Code(Lcom/huawei/openalliance/ad/feedback/b;)V
    :try_end_85
    .catchall {:try_start_0 .. :try_end_85} :catchall_86

    return-void

    :catchall_86
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "FeedbackView"

    const-string v1, "initView error, %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public V(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->o:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "FeedbackView"

    const-string v1, "isChinaRom = %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->l:Landroid/view/ViewStub;

    if-nez p1, :cond_20

    return-void

    :cond_20
    sget v0, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_feedback_viewstub:I

    invoke-virtual {p1, v0}, Landroid/view/ViewStub;->setLayoutResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->l:Landroid/view/ViewStub;

    invoke-virtual {p1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    sget p1, Lcom/huawei/hms/ads/nativead/R$id;->right_arrow:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->V:Landroid/view/View;

    sget v1, Lcom/huawei/hms/ads/nativead/R$id;->dsa_right_arrow:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->setArrowBitMap(Landroid/widget/ImageView;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->setArrowBitMap(Landroid/widget/ImageView;)V

    return-void
.end method

.method public setAdContentData(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->p:Lcom/huawei/openalliance/ad/feedback/b;

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/feedback/b;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_b
    return-void
.end method

.method public setFeedbackListener(Lcom/huawei/openalliance/ad/compliance/a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->m:Lcom/huawei/openalliance/ad/compliance/a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->q:Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;->Code(Lcom/huawei/openalliance/ad/compliance/a;)V

    :cond_9
    return-void
.end method

###### Class com.huawei.openalliance.ad.feedback.FeedbackView.AnonymousClass1 (com.huawei.openalliance.ad.feedback.FeedbackView$1)
.class Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic I:Lcom/huawei/openalliance/ad/feedback/FeedbackView;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/feedback/FeedbackView;ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->I:Lcom/huawei/openalliance/ad/feedback/FeedbackView;

    iput p2, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->Code:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->V:Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->I:Lcom/huawei/openalliance/ad/feedback/FeedbackView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(Lcom/huawei/openalliance/ad/feedback/FeedbackView;)Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    :cond_b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->I:Lcom/huawei/openalliance/ad/feedback/FeedbackView;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(Lcom/huawei/openalliance/ad/feedback/FeedbackView;Z)Z

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result v2

    xor-int/2addr v2, v0

    invoke-virtual {p1, v2}, Landroid/view/View;->setSelected(Z)V

    new-instance v2, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1$1;-><init>(Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;)V

    const-wide/16 v3, 0xc8

    invoke-virtual {p1, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_22
    .catchall {:try_start_2 .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "FeedbackView"

    const-string v1, "onClick error, %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.feedback.FeedbackView.AnonymousClass1.RunnableC01421 (com.huawei.openalliance.ad.feedback.FeedbackView$1$1)
.class Lcom/huawei/openalliance/ad/feedback/FeedbackView$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1$1;->Code:Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1$1;->Code:Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->I:Lcom/huawei/openalliance/ad/feedback/FeedbackView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(Lcom/huawei/openalliance/ad/feedback/FeedbackView;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1$1;->Code:Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->I:Lcom/huawei/openalliance/ad/feedback/FeedbackView;

    iget v2, v0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->Code:I

    iget-object v0, v0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$1;->V:Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/feedback/FeedbackView;->Code(Lcom/huawei/openalliance/ad/feedback/FeedbackView;ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.feedback.FeedbackView.a (com.huawei.openalliance.ad.feedback.FeedbackView$a)
.class public Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;
.super Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private I:Lcom/huawei/openalliance/ad/compliance/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/compliance/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;->I:Lcom/huawei/openalliance/ad/compliance/a;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->Code:Lcom/huawei/openalliance/ad/feedback/b;

    if-nez p1, :cond_5

    goto :goto_2a

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/feedback/b;->Z()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "FeedbackView"

    const-string v2, "click to complain:%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$a;->I:Lcom/huawei/openalliance/ad/compliance/a;

    if-eqz p1, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->Code:Lcom/huawei/openalliance/ad/feedback/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/feedback/b;->I()Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    move-result-object v0

    const/4 v1, 0x3

    invoke-interface {p1, v1, v0}, Lcom/huawei/openalliance/ad/compliance/a;->Code(ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V

    :cond_2a
    :goto_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.feedback.FeedbackView.b (com.huawei.openalliance.ad.feedback.FeedbackView$b)
.class abstract Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation


# instance fields
.field protected Code:Lcom/huawei/openalliance/ad/feedback/b;

.field protected final V:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->V:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/feedback/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->Code:Lcom/huawei/openalliance/ad/feedback/b;

    return-void
.end method

###### Class com.huawei.openalliance.ad.feedback.FeedbackView.c (com.huawei.openalliance.ad.feedback.FeedbackView$c)
.class public Lcom/huawei/openalliance/ad/feedback/FeedbackView$c;
.super Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->Code:Lcom/huawei/openalliance/ad/feedback/b;

    if-nez p1, :cond_5

    goto :goto_29

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->V:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/feedback/b;->Code(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "FeedbackView"

    const-string v2, "click to why this ad:%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcom/huawei/openalliance/ad/feedback/FeedbackView$b;->V:Landroid/content/Context;

    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_29

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_29
    :goto_29
    return-void
.end method

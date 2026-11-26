###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView (com.huawei.openalliance.ad.ppskit.views.PPSLabelView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;
.super Landroid/widget/TextView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;,
        Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;,
        Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;,
        Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;
    }
.end annotation


# static fields
.field public static final a:Ljava/lang/String; = " "

.field public static final b:I = 0x4

.field private static final g:Ljava/lang/String; = "PPSLabelView"


# instance fields
.field protected c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/nz;",
            ">;"
        }
    .end annotation
.end field

.field protected d:Z

.field protected e:Z

.field protected f:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;

.field private h:Z

.field private i:Z

.field private j:I

.field private k:I

.field private l:I

.field private m:Landroid/widget/RelativeLayout$LayoutParams;

.field private n:Landroid/graphics/drawable/Drawable;

.field private o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private p:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;

.field private q:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->h:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->i:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->d:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->e:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->q:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->h:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->i:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->d:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->e:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->q:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->h:Z

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->i:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->d:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->e:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->q:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Landroid/content/Context;)V

    return-void
.end method

.method private a(Landroid/text/SpannableString;)Landroid/text/SpannableStringBuilder;
    .registers 6

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->getClickImageSpan()Landroid/text/style/ImageSpan;

    move-result-object v1

    if-eqz v1, :cond_1a

    invoke-virtual {p1}, Landroid/text/SpannableString;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1}, Landroid/text/SpannableString;->length()I

    move-result p1

    const/16 v3, 0x21

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_1a
    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private a(IIZ)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->l:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    if-nez p2, :cond_84

    if-nez p3, :cond_37

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result p2

    if-eqz p2, :cond_30

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    add-int/2addr v0, p1

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_37

    :cond_30
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    add-int/2addr v0, p1

    iput v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :cond_37
    :goto_37
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_47

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->j:I

    iput v0, p2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    :cond_47
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_83

    if-eqz p3, :cond_6d

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p2}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result p2

    if-eqz p2, :cond_65

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    add-int/2addr p3, p1

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    return-void

    :cond_65
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    add-int/2addr p3, p1

    iput p3, p2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    return-void

    :cond_6d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p1}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result p1

    if-eqz p1, :cond_7d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    return-void

    :cond_7d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :cond_83
    return-void

    :cond_84
    add-int/2addr v1, p1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->j:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0801a7

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->n:Landroid/graphics/drawable/Drawable;
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    return-void

    :catchall_18
    const-string p1, "PPSLabelView"

    const-string v0, "init error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/widget/RelativeLayout;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[I[I)V
    .registers 12

    if-eqz p1, :cond_a9

    if-nez p2, :cond_6

    goto/16 :goto_a9

    :cond_6
    const/4 v0, 0x2

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a([II)Z

    move-result v1

    const-string v2, "PPSLabelView"

    if-eqz v1, :cond_a4

    invoke-static {p4, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a([II)Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_a4

    :cond_17
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_4d

    aget v1, p3, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aget v5, p3, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v0, [Ljava/lang/Object;

    aput-object v1, v6, v4

    aput-object v5, v6, v3

    const-string v1, "addTransparencyDialog, loc: %s, %s"

    invoke-static {v2, v1, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    aget v1, p4, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aget v5, p4, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v0, [Ljava/lang/Object;

    aput-object v1, v6, v4

    aput-object v5, v6, v3

    const-string v1, "addTransparencyDialog, size: %s, %s"

    invoke-static {v2, v1, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4d
    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Landroid/widget/RelativeLayout;[I)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v1, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;-><init>(Landroid/content/Context;[I[I)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;

    const/4 p4, 0x0

    invoke-direct {p3, v5, p4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, v4

    aput-object p4, v0, v3

    const-string p3, "addTransparencyDialog, adview: %s, %s"

    invoke-static {v2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    invoke-virtual {v5, p3}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->setScreenHeight(I)V

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {v5, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->setScreenWidth(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->S(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_a0

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b()V

    :cond_a0
    invoke-virtual {v5, p2}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->setAdContent(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_a4
    :goto_a4
    const-string p1, "anchor is invalid."

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a9
    :goto_a9
    return-void
.end method

.method private a(Landroid/widget/RelativeLayout;[I)V
    .registers 8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "PPSLabelView"

    const/4 v3, 0x1

    if-eqz v0, :cond_29

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->L(Landroid/content/Context;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "drag H: %s"

    invoke-static {v2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    aget v0, p2, v3

    sub-int/2addr v0, p1

    aput v0, p2, v3

    return-void

    :cond_29
    instance-of p1, p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    if-eqz p1, :cond_5b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/view/View;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "notch H: %s"

    invoke-static {v2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_56

    aget v0, p2, v3

    sub-int/2addr v0, p1

    aput v0, p2, v3

    return-void

    :cond_56
    aget v0, p2, v1

    sub-int/2addr v0, p1

    aput v0, p2, v1

    :cond_5b
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;Landroid/widget/RelativeLayout;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[I[I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Landroid/widget/RelativeLayout;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[I[I)V

    return-void
.end method

.method private a(ZIIZ)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->l:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    if-nez p3, :cond_99

    if-eqz p4, :cond_37

    invoke-virtual {v0}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result p3

    if-eqz p3, :cond_30

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    add-int/2addr v0, p2

    invoke-virtual {p3, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    goto :goto_37

    :cond_30
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget v0, p3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    add-int/2addr v0, p2

    iput v0, p3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    :cond_37
    :goto_37
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result p3

    const/4 v0, 0x1

    if-ne p3, v0, :cond_73

    if-eqz p4, :cond_5b

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p2}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result p2

    if-eqz p2, :cond_54

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    goto :goto_73

    :cond_54
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    iput p3, p2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    goto :goto_73

    :cond_5b
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p3}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result p3

    if-eqz p3, :cond_6c

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    add-int/2addr p4, p2

    invoke-virtual {p3, p4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    goto :goto_73

    :cond_6c
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    add-int/2addr p4, p2

    iput p4, p3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    :cond_73
    :goto_73
    if-nez p1, :cond_a6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_89

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_a6

    :cond_89
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    iget p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->q(Landroid/content/Context;)I

    move-result p3

    add-int/2addr p3, p2

    iput p3, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    return-void

    :cond_99
    if-nez p1, :cond_a6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->q(Landroid/content/Context;)I

    move-result p1

    add-int/2addr p1, v1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    :cond_a6
    return-void
.end method

.method private getClickImageSpan()Landroid/text/style/ImageSpan;
    .registers 11

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080196

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    if-eqz v1, :cond_37

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v6

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/views/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x0

    const/4 v7, 0x2

    invoke-direct/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/views/b;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;III)V

    return-object v4

    :cond_37
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, 0x2

    invoke-direct {v1, v0, v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/b;-><init>(Landroid/graphics/drawable/Drawable;III)V
    :try_end_45
    .catchall {:try_start_0 .. :try_end_45} :catchall_46

    return-object v1

    :catchall_46
    const/4 v0, 0x0

    return-object v0
.end method

.method private getDefaultAdSign()Ljava/lang/String;
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->h:Z

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f130205

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_10
    const-string v0, ""

    return-object v0
.end method


# virtual methods
.method public a(Landroid/graphics/drawable/Drawable;Z)Landroid/text/style/ImageSpan;
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_f

    const-string p1, "PPSLabelView"

    const-string p2, "originImage bitmap is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_f
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {p1, v1, v0, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    invoke-virtual {v0, v2, v2, p1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    if-eqz p2, :cond_41

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result p1

    goto :goto_42

    :cond_41
    const/4 p1, 0x0

    :goto_42
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/b;

    const/4 v1, 0x2

    invoke-direct {p2, v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/b;-><init>(Landroid/graphics/drawable/Drawable;III)V

    return-object p2
.end method

.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;

    if-eqz v0, :cond_7

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;)V

    :cond_7
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_d

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;Ljava/lang/String;)V

    return-void

    :cond_d
    :goto_d
    const-string p1, "PPSLabelView"

    const-string p2, "setTextWithDspInfo, use default adSign"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V
    .registers 4

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->e:Z

    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->c:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 6

    :try_start_0
    new-instance v0, Landroid/text/SpannableStringBuilder;

    const-string v1, " "

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->getDefaultAdSign()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_13

    :cond_12
    move-object p1, v1

    :goto_13
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Landroid/graphics/drawable/Drawable;Z)Landroid/text/style/ImageSpan;

    move-result-object p1

    if-eqz p1, :cond_28

    const/4 p2, 0x0

    const/16 v1, 0x21

    invoke-virtual {v0, p1, p2, v2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_28
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    return-void

    :catchall_2c
    const-string p1, "PPSLabelView"

    const-string p2, "setTextWhenImgLoaded error"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    const-string v0, "loadAndSetDspInfo, start"

    const-string v1, "PPSLabelView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "normal"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v0, v4, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->i:Z

    if-eqz v3, :cond_5b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->n:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4e

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p2, v0, v2, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    return-void

    :cond_4e
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;Ljava/lang/String;)V

    invoke-static {p2, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    return-void

    :cond_5b
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_70

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_70

    const-string p2, "displayTextWithDspInfo, use dspNameWithAdSign"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->setTextWhenImgLoadFail(Ljava/lang/String;)V

    return-void

    :cond_70
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->n:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;Ljava/lang/String;)V

    invoke-static {p2, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    return-void
.end method

.method public a(Ljava/lang/String;ZIIZ)V
    .registers 9

    if-nez p1, :cond_4

    const-string p1, "ll"

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07019a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->k:I

    const v2, 0x7f07019b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->l:I

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_3a

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    const-string v0, "tr"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    invoke-direct {p0, p3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(IIZ)V

    goto :goto_35

    :cond_32
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(ZIIZ)V

    :goto_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->m:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3a
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;Ljava/lang/String;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_11

    move-object v0, v1

    goto :goto_19

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_19
    if-nez p2, :cond_1c

    move-object p2, v1

    :cond_1c
    invoke-static {v0, p2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "PPSLabelView"

    if-eqz v1, :cond_44

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_44

    const-string p1, "displayTextWithDspInfo, use default adSign"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V

    return-void

    :cond_44
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_59

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_59

    const-string p1, "displayTextWithDspInfo, use dspNameWithAdSign"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_59
    invoke-virtual {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;)Z

    move-result v0

    return v0
.end method

.method public setAdLabelClickListener(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "PPSLabelView"

    const-string v2, "setAdLabelClickListener %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;

    return-void
.end method

.method public setClick(Landroid/text/SpannableStringBuilder;)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->e:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->d:Z

    if-eqz v0, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_d
    :goto_d
    const-string v0, " "

    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Landroid/text/SpannableString;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->q:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTextForAppDetailView(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p1, "PPSLabelView"

    const-string v0, "setTextWithDspInfo, use default adSign"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->h:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->i:Z

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;Ljava/lang/String;)V

    return-void
.end method

.method public setTextWhenImgLoadFail(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->getDefaultAdSign()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_c

    :cond_b
    move-object p1, v0

    :goto_c
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->h:Z

    if-nez v0, :cond_1b

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v0, "onClick"

    const-string v1, "PPSLabelView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->c:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/nz;

    if-nez v0, :cond_1b

    const-string p1, "adView is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Landroid/view/View;)[I

    move-result-object v1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Landroid/view/View;)[I

    move-result-object p1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a([II)Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a([II)Z

    move-result v2

    if-eqz v2, :cond_38

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;Lcom/huawei/openalliance/ad/ppskit/nz;[I[I)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_38
    return-void

    :cond_39
    const-string p1, "onClick, adview is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.AnonymousClass1.RunnableC01711 (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/nz;

.field final synthetic b:[I

.field final synthetic c:[I

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;Lcom/huawei/openalliance/ad/ppskit/nz;[I[I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/nz;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->b:[I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->c:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSLabelView"

    const-string v2, "adLabelClickListener %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->d:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;

    if-eqz v1, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/nz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->b:[I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->c:[I

    invoke-interface {v1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;->a(Lcom/huawei/openalliance/ad/ppskit/nz;[I[I)V

    return-void

    :cond_25
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/nz;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    if-nez v2, :cond_31

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    if-eqz v2, :cond_30

    goto :goto_31

    :cond_30
    return-void

    :cond_31
    :goto_31
    check-cast v1, Landroid/widget/RelativeLayout;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->b:[I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1$1;->c:[I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;Landroid/widget/RelativeLayout;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[I[I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.a (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/nz;[I[I)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.b (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$b)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->b:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->a:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->b:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "PPSLabelView"

    const-string v1, "start - dspLogo load failed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    const-string p1, "PPSLabelView"

    const-string v0, "start - dspLogo load onSuccess"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_11

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.b.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$b$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/graphics/drawable/Drawable;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-eqz v0, :cond_19

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    :cond_19
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.b.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$b$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$b;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView;->setTextWhenImgLoadFail(Ljava/lang/String;)V

    :cond_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.c (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$c)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(Landroid/view/View;)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSLabelView.d (com.huawei.openalliance.ad.ppskit.views.PPSLabelView$d)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;)V

    return-void
.end method

.method private a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->i()V

    :cond_f
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;->a()V

    return-void
.end method

.method private b()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;->a:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;

    if-nez v0, :cond_f

    return v1

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->j()Z

    move-result v0

    return v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$d;->b()Z

    move-result p0

    return p0
.end method

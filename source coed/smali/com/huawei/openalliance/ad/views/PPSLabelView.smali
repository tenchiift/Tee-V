###### Class com.huawei.openalliance.ad.views.PPSLabelView (com.huawei.openalliance.ad.views.PPSLabelView)
.class public Lcom/huawei/openalliance/ad/views/PPSLabelView;
.super Landroid/widget/TextView;


# static fields
.field public static final Code:Ljava/lang/String; = " "

.field private static final F:Ljava/lang/String; = "PPSLabelView"

.field public static final V:I = 0x4


# instance fields
.field protected B:Z

.field protected C:Z

.field private D:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field protected I:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/gb;",
            ">;"
        }
    .end annotation
.end field

.field private L:Z

.field protected S:Lcom/huawei/openalliance/ad/views/PPSLabelView$a;

.field private a:Landroid/graphics/drawable/Drawable;

.field private b:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->B:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->C:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->L:Z

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->b:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->B:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->C:Z

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->L:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->b:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->B:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->C:Z

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->L:Z

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->b:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/text/SpannableString;)Landroid/text/SpannableStringBuilder;
    .registers 6

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->getClickImageSpanRight()Landroid/text/style/ImageSpan;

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

.method private Code(Landroid/content/Context;)V
    .registers 3

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_default_dsp_logo:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->a:Landroid/graphics/drawable/Drawable;
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return-void

    :catchall_d
    const-string p1, "PPSLabelView"

    const-string v0, "init error"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private getClickImageSpanRight()Landroid/text/style/ImageSpan;
    .registers 11

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/base/R$drawable;->hiad_chevron_right:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    if-eqz v1, :cond_36

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v6

    new-instance v4, Lcom/huawei/openalliance/ad/views/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x0

    const/4 v7, 0x2

    invoke-direct/range {v4 .. v9}, Lcom/huawei/openalliance/ad/views/b;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;III)V

    return-object v4

    :cond_36
    new-instance v1, Lcom/huawei/openalliance/ad/views/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, 0x2

    invoke-direct {v1, v0, v4, v2, v3}, Lcom/huawei/openalliance/ad/views/b;-><init>(Landroid/graphics/drawable/Drawable;III)V
    :try_end_44
    .catchall {:try_start_0 .. :try_end_44} :catchall_45

    return-object v1

    :catchall_45
    const/4 v0, 0x0

    return-object v0
.end method

.method private getDefaultAdSign()Ljava/lang/String;
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->L:Z

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/base/R$string;->hiad_ad_label_new:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_f
    const-string v0, ""

    return-object v0
.end method


# virtual methods
.method public Code(Landroid/graphics/drawable/Drawable;Z)Landroid/text/style/ImageSpan;
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_f

    const-string p1, "PPSLabelView"

    const-string p2, "originImage bitmap is null"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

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

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result p1

    goto :goto_42

    :cond_41
    const/4 p1, 0x0

    :goto_42
    new-instance p2, Lcom/huawei/openalliance/ad/views/b;

    const/4 v1, 0x2

    invoke-direct {p2, v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/views/b;-><init>(Landroid/graphics/drawable/Drawable;III)V

    return-object p2
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/AdSource;Ljava/lang/String;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_11

    move-object v0, v1

    goto :goto_19

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_19
    if-nez p2, :cond_1c

    move-object p2, v1

    :cond_1c
    invoke-static {v0, p2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->V()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "PPSLabelView"

    if-eqz v1, :cond_38

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string p1, "displayTextWithDspInfo, use default adSign"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_38
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4d

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string p1, "displayTextWithDspInfo, use dspNameWithAdSign"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_4d
    invoke-virtual {p0, p2, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$a;Lcom/huawei/hms/ads/gb;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->S:Lcom/huawei/openalliance/ad/views/PPSLabelView$a;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->D:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->C:Z

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->I:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 6

    :try_start_0
    new-instance v0, Landroid/text/SpannableStringBuilder;

    const-string v1, " "

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->getDefaultAdSign()Ljava/lang/String;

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

    invoke-virtual {p0, p2, v1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Landroid/graphics/drawable/Drawable;Z)Landroid/text/style/ImageSpan;

    move-result-object p1

    if-eqz p1, :cond_28

    const/4 p2, 0x0

    const/16 v1, 0x21

    invoke-virtual {v0, p1, p2, v2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_28
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2c

    return-void

    :catchall_2c
    const-string p1, "PPSLabelView"

    const-string p2, "setTextWhenImgLoaded error"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    const-string v0, "loadAndSetDspInfo, start"

    const-string v1, "PPSLabelView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    :try_start_c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "video_download_url"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p2

    const-string v2, "checkCachedVideo"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;

    invoke-direct {v3, p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;Ljava/lang/String;)V

    const-class p1, Ljava/lang/String;

    invoke-virtual {p2, v2, v0, v3, p1}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_2e
    .catchall {:try_start_c .. :try_end_2e} :catchall_2f

    return-void

    :catchall_2f
    const-string p1, "loadAndSetDspInfo error"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "setTextWithDspInfo, use default adSign"

    const-string v2, "PPSLabelView"

    if-eqz v0, :cond_10

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16

    :cond_10
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_16
    const-string p1, "dspInfo all empty or logo2Text is empty"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V

    return-void

    :cond_2b
    const-string v0, ""

    if-nez p1, :cond_30

    move-object p1, v0

    :cond_30
    if-nez p3, :cond_33

    move-object p3, v0

    :cond_33
    invoke-virtual {p1, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_47

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_47

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_47
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_5c

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_5c

    const-string p2, "setTextWithDspInfo, use dspNameWithAdSign"

    invoke-static {v2, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_5c
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/beans/metadata/AdSource;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_d

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/AdSource;Ljava/lang/String;)V

    return-void

    :cond_d
    :goto_d
    const-string p1, "PPSLabelView"

    const-string p2, "setTextWithDspInfo, use default adSign"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V

    return-void
.end method

.method public setAdLabelClickListener(Lcom/huawei/openalliance/ad/views/PPSLabelView$a;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "PPSLabelView"

    const-string v2, "setAdLabelClickListener %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->S:Lcom/huawei/openalliance/ad/views/PPSLabelView$a;

    return-void
.end method

.method public setClick(Landroid/text/SpannableStringBuilder;)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->C:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->B:Z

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

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Landroid/text/SpannableString;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->b:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTextForAppDetailView(Lcom/huawei/openalliance/ad/beans/metadata/AdSource;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p1, "PPSLabelView"

    const-string v0, "setTextWithDspInfo, use default adSign"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->L:Z

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/AdSource;Ljava/lang/String;)V

    return-void
.end method

.method public setTextWhenImgLoadFail(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->getDefaultAdSign()Ljava/lang/String;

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

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->L:Z

    if-nez v0, :cond_1b

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->setClick(Landroid/text/SpannableStringBuilder;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSLabelView$1)
.class Lcom/huawei/openalliance/ad/views/PPSLabelView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->I:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/gb;

    const-string v1, "PPSLabelView"

    if-nez v0, :cond_16

    const-string p1, "adView is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_16
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Z(Landroid/view/View;)[I

    move-result-object v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->B(Landroid/view/View;)[I

    move-result-object p1

    const/4 v3, 0x2

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v3

    if-eqz v3, :cond_44

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    iget-object v3, v3, Lcom/huawei/openalliance/ad/views/PPSLabelView;->S:Lcom/huawei/openalliance/ad/views/PPSLabelView$a;

    if-eqz v3, :cond_44

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "adLabelClickListener %s"

    invoke-static {v1, v3, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;

    invoke-direct {v1, p0, v0, v2, p1}, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$1;Lcom/huawei/hms/ads/gb;[I[I)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_44
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.AnonymousClass1.RunnableC01841 (com.huawei.openalliance.ad.views.PPSLabelView$1$1)
.class Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/gb;

.field final synthetic I:[I

.field final synthetic V:[I

.field final synthetic Z:Lcom/huawei/openalliance/ad/views/PPSLabelView$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$1;Lcom/huawei/hms/ads/gb;[I[I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->Z:Lcom/huawei/openalliance/ad/views/PPSLabelView$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->Code:Lcom/huawei/hms/ads/gb;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->V:[I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->I:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->Z:Lcom/huawei/openalliance/ad/views/PPSLabelView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSLabelView;->S:Lcom/huawei/openalliance/ad/views/PPSLabelView$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->Code:Lcom/huawei/hms/ads/gb;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->V:[I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$1$1;->I:[I

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/views/PPSLabelView$a;->Code(Lcom/huawei/hms/ads/gb;[I[I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.a (com.huawei.openalliance.ad.views.PPSLabelView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSLabelView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code(Lcom/huawei/hms/ads/gb;[I[I)V
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.b (com.huawei.openalliance.ad.views.PPSLabelView$b)
.class Lcom/huawei/openalliance/ad/views/PPSLabelView$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/am;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSLabelView;",
            ">;"
        }
    .end annotation
.end field

.field private V:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->Code:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->V:Ljava/lang/String;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->Code:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->V:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "PPSLabelView"

    const-string v1, "start - dspLogo load failed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    const-string p1, "PPSLabelView"

    const-string v0, "start - dspLogo load onSuccess"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_11

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.b.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSLabelView$b$1)
.class Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/graphics/drawable/Drawable;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSLabelView;

    if-eqz v0, :cond_19

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;->V:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->V(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    :cond_19
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.b.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSLabelView$b$2)
.class Lcom/huawei/openalliance/ad/views/PPSLabelView$b$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSLabelView;

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$b$2;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;->V(Lcom/huawei/openalliance/ad/views/PPSLabelView$b;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->setTextWhenImgLoadFail(Ljava/lang/String;)V

    :cond_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.c (com.huawei.openalliance.ad.views.PPSLabelView$c)
.class Lcom/huawei/openalliance/ad/views/PPSLabelView$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSLabelView;",
            ">;"
        }
    .end annotation
.end field

.field private V:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->Code:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->V:Ljava/lang/String;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$c;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->Code:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSLabelView$c;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->V:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/views/PPSLabelView;

    if-eqz p2, :cond_49

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_41

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_41

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->V:Ljava/lang/String;

    invoke-direct {v1, p2, v2}, Lcom/huawei/openalliance/ad/views/PPSLabelView$b;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView;Ljava/lang/String;)V

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void

    :cond_41
    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSLabelView$c$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$c$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$c;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_49
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.c.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSLabelView$c$1)
.class Lcom/huawei/openalliance/ad/views/PPSLabelView$c$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSLabelView$c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$c;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$c;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSLabelView;

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSLabelView$c$1;->Code:Lcom/huawei/openalliance/ad/views/PPSLabelView$c;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSLabelView$c;->V(Lcom/huawei/openalliance/ad/views/PPSLabelView$c;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->setTextWhenImgLoadFail(Ljava/lang/String;)V

    :cond_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSLabelView.d (com.huawei.openalliance.ad.views.PPSLabelView$d)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSLabelView$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract Code(Landroid/view/View;)V
.end method

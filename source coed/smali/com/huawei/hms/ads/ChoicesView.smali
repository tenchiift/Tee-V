###### Class com.huawei.hms.ads.ChoicesView (com.huawei.hms.ads.ChoicesView)
.class public Lcom/huawei/hms/ads/ChoicesView;
.super Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ChoicesView;->Code()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ChoicesView;->Code()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ChoicesView;->Code()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ChoicesView;->Code()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/base/R$dimen;->hiad_24_dp:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "ChoicesView"

    const-string v4, "adChoiceViewWidth = %s"

    invoke-static {v1, v4, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget v0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_hm_info:I

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public Code(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "ChoicesView"

    const-string v2, "changeChoiceViewSize dp = %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v0, v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public I()V
    .registers 2

    sget v0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_choices_adchoice:I

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public V()V
    .registers 2

    sget v0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_hm_close_btn:I

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setAdChoiceIcon(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const-string v0, "ChoicesView"

    const-string v1, "updateIcon from server."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/ChoicesView$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/ChoicesView$1;-><init>(Lcom/huawei/hms/ads/ChoicesView;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->V(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ChoicesView.AnonymousClass1 (com.huawei.hms.ads.ChoicesView$1)
.class Lcom/huawei/hms/ads/ChoicesView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/hms/ads/ChoicesView;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ChoicesView;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ChoicesView$1;->V:Lcom/huawei/hms/ads/ChoicesView;

    iput-object p2, p0, Lcom/huawei/hms/ads/ChoicesView$1;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    const-string v2, "hiad"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/ChoicesView$1;->Code:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1f
    const-string v2, "content"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/huawei/hms/ads/ChoicesView$1;->V:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v2, "downSourceFetcher"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/huawei/hms/ads/ChoicesView$1$1;

    invoke-direct {v3, p0}, Lcom/huawei/hms/ads/ChoicesView$1$1;-><init>(Lcom/huawei/hms/ads/ChoicesView$1;)V

    const-class v4, Ljava/lang/String;

    invoke-virtual {v0, v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_42
    .catch Lorg/json/JSONException; {:try_start_1f .. :try_end_42} :catch_43

    return-void

    :catch_43
    const-string v0, "ChoicesView"

    const-string v1, "load ad choice icon jsonex"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ChoicesView.AnonymousClass1.C01001 (com.huawei.hms.ads.ChoicesView$1$1)
.class Lcom/huawei/hms/ads/ChoicesView$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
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
.field final synthetic Code:Lcom/huawei/hms/ads/ChoicesView$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ChoicesView$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ChoicesView$1$1;->Code:Lcom/huawei/hms/ads/ChoicesView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 4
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

    new-instance p2, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ChoicesView$1$1;->Code:Lcom/huawei/hms/ads/ChoicesView$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/ChoicesView$1;->V:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lcom/huawei/hms/ads/ChoicesView$1$1$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/ChoicesView$1$1$1;-><init>(Lcom/huawei/hms/ads/ChoicesView$1$1;)V

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ChoicesView.AnonymousClass1.C01001.C01011 (com.huawei.hms.ads.ChoicesView$1$1$1)
.class Lcom/huawei/hms/ads/ChoicesView$1$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/am;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ChoicesView$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ChoicesView$1$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ChoicesView$1$1$1;->Code:Lcom/huawei/hms/ads/ChoicesView$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "ChoicesView"

    const-string v1, "download icon fail, use local icon"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/ChoicesView$1$1$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/ChoicesView$1$1$1$2;-><init>(Lcom/huawei/hms/ads/ChoicesView$1$1$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    if-eqz p2, :cond_a

    new-instance p1, Lcom/huawei/hms/ads/ChoicesView$1$1$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/ChoicesView$1$1$1$1;-><init>(Lcom/huawei/hms/ads/ChoicesView$1$1$1;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_a
    return-void
.end method

###### Class com.huawei.hms.ads.ChoicesView.AnonymousClass1.C01001.C01011.RunnableC01021 (com.huawei.hms.ads.ChoicesView$1$1$1$1)
.class Lcom/huawei/hms/ads/ChoicesView$1$1$1$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/ChoicesView$1$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ChoicesView$1$1$1;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ChoicesView$1$1$1$1;->V:Lcom/huawei/hms/ads/ChoicesView$1$1$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/ChoicesView$1$1$1$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ChoicesView$1$1$1$1;->V:Lcom/huawei/hms/ads/ChoicesView$1$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ChoicesView$1$1$1;->Code:Lcom/huawei/hms/ads/ChoicesView$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ChoicesView$1$1;->Code:Lcom/huawei/hms/ads/ChoicesView$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ChoicesView$1;->V:Lcom/huawei/hms/ads/ChoicesView;

    iget-object v1, p0, Lcom/huawei/hms/ads/ChoicesView$1$1$1$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ChoicesView.AnonymousClass1.C01001.C01011.AnonymousClass2 (com.huawei.hms.ads.ChoicesView$1$1$1$2)
.class Lcom/huawei/hms/ads/ChoicesView$1$1$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ChoicesView$1$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ChoicesView$1$1$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ChoicesView$1$1$1$2;->Code:Lcom/huawei/hms/ads/ChoicesView$1$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ChoicesView$1$1$1$2;->Code:Lcom/huawei/hms/ads/ChoicesView$1$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ChoicesView$1$1$1;->Code:Lcom/huawei/hms/ads/ChoicesView$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ChoicesView$1$1;->Code:Lcom/huawei/hms/ads/ChoicesView$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ChoicesView$1;->V:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ChoicesView;->I()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ChoicesView (com.huawei.openalliance.ad.ppskit.views.ChoicesView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;
.super Landroid/widget/ImageView;


# static fields
.field private static final a:Ljava/lang/String; = "HwChoicesView_KIT"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->b()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->b()V

    return-void
.end method

.method private b()V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070122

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

    const-string v1, "HwChoicesView_KIT"

    const-string v4, "adChoiceViewWidth = %s"

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f080170

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    const v0, 0x7f08016f

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public a(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "HwChoicesView_KIT"

    const-string v2, "changeChoiceViewSize dp = %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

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

.method public setAdChoiceIcon(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const-string v0, "HwChoicesView_KIT"

    const-string v1, "updateIcon from server."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ChoicesView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.ChoicesView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string v1, "icon"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    if-eqz v0, :cond_64

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_64

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "normal"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_64

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;)V

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    :cond_64
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ChoicesView.AnonymousClass1.C01661 (com.huawei.openalliance.ad.ppskit.views.ChoicesView$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "HwChoicesView_KIT"

    const-string v1, "download icon fail, use local icon"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    if-eqz p2, :cond_a

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ChoicesView.AnonymousClass1.C01661.RunnableC01671 (com.huawei.openalliance.ad.ppskit.views.ChoicesView$1$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.ChoicesView.AnonymousClass1.C01661.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.ChoicesView$1$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/ChoicesView;->a()V

    return-void
.end method

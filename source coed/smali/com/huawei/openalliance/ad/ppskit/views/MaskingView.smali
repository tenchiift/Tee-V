###### Class com.huawei.openalliance.ad.ppskit.views.MaskingView (com.huawei.openalliance.ad.ppskit.views.MaskingView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;
.super Landroid/widget/RelativeLayout;


# static fields
.field private static final a:Ljava/lang/String; = "MaskingView"

.field private static final b:J = 0x190L


# instance fields
.field private c:Landroid/view/animation/Animation;

.field private d:Landroid/view/animation/Animation;

.field private e:Landroid/view/animation/Animation;

.field private f:Landroid/view/animation/Animation;

.field private g:Landroid/widget/ImageView;

.field private h:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->g:Landroid/widget/ImageView;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .registers 5

    const-string v0, "MaskingView"

    const-string v1, "init"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0d0193

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a09b6

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->g:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0801a1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0a09b2

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->h:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0801a0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->b(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->g:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->d:Landroid/view/animation/Animation;

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private a(Landroid/view/animation/Animation;)V
    .registers 2

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/view/animation/Animation;->cancel()V

    :cond_5
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->d:Landroid/view/animation/Animation;

    return-object p0
.end method

.method private b(Landroid/content/Context;)V
    .registers 6

    const v0, 0x7f010024

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c:Landroid/view/animation/Animation;

    const v0, 0x7f010025

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->d:Landroid/view/animation/Animation;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c:Landroid/view/animation/Animation;

    const-wide/16 v1, 0x190

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->d:Landroid/view/animation/Animation;

    invoke-virtual {v0, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c:Landroid/view/animation/Animation;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V

    invoke-virtual {v0, v3}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->d:Landroid/view/animation/Animation;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$2;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V

    invoke-virtual {v0, v3}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    const v0, 0x7f01001f

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->e:Landroid/view/animation/Animation;

    const v0, 0x7f010020

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->f:Landroid/view/animation/Animation;

    invoke-virtual {p1, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->e:Landroid/view/animation/Animation;

    invoke-virtual {p1, v1, v2}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->e:Landroid/view/animation/Animation;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->f:Landroid/view/animation/Animation;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->h:Landroid/widget/ImageView;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->e:Landroid/view/animation/Animation;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->f:Landroid/view/animation/Animation;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c:Landroid/view/animation/Animation;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->d:Landroid/view/animation/Animation;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c:Landroid/view/animation/Animation;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->f:Landroid/view/animation/Animation;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Landroid/view/animation/Animation;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->e:Landroid/view/animation/Animation;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Landroid/view/animation/Animation;)V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.MaskingView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.MaskingView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->b(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_17
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.MaskingView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.MaskingView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->d(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_17
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.MaskingView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.MaskingView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->e(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->a(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->f(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_2e
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_12
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.MaskingView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.MaskingView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;->c(Lcom/huawei/openalliance/ad/ppskit/views/MaskingView;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_12
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView (com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;


# static fields
.field private static final a:Ljava/lang/String; = "LinkedMediaView"

.field public static final b:I = 0x64

.field private static final g:I = 0xa


# instance fields
.field protected c:Lcom/huawei/openalliance/ad/ppskit/ll;

.field d:Z

.field e:Z

.field protected f:Lcom/huawei/openalliance/ad/ppskit/nw;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;Landroid/view/View;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f:Lcom/huawei/openalliance/ad/ppskit/nw;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;Landroid/view/View;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f:Lcom/huawei/openalliance/ad/ppskit/nw;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;Landroid/view/View;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f:Lcom/huawei/openalliance/ad/ppskit/nw;

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "visiblePercentage is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->getAutoPlayAreaPercentageThresshold()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt p1, v1, :cond_27

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    if-nez p1, :cond_4b

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f()V

    return-void

    :cond_27
    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->getHiddenAreaPercentageThreshhold()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "HiddenAreaPercentageThreshhold is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    rsub-int/lit8 v0, v1, 0x64

    if-gt p1, v0, :cond_4c

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    if-nez p1, :cond_4b

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->g()V

    :cond_4b
    return-void

    :cond_4c
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    if-eqz p1, :cond_53

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->h()V

    :cond_53
    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    return-void
.end method

.method public f()V
    .registers 1

    return-void
.end method

.method public g()V
    .registers 1

    return-void
.end method

.method public getAutoPlayAreaPercentageThresshold()I
    .registers 2

    const/16 v0, 0x64

    return v0
.end method

.method public getHiddenAreaPercentageThreshhold()I
    .registers 2

    const/16 v0, 0xa

    return v0
.end method

.method public h()V
    .registers 1

    return-void
.end method

.method public k()V
    .registers 1

    return-void
.end method

.method public onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f:Lcom/huawei/openalliance/ad/ppskit/nw;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->e()V

    :cond_a
    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f:Lcom/huawei/openalliance/ad/ppskit/nw;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->f()V

    :cond_a
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f:Lcom/huawei/openalliance/ad/ppskit/nw;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nw;->g()V

    :cond_a
    return-void
.end method

.method public setLinkedNativeAd(Lcom/huawei/openalliance/ad/ppskit/ll;)V
    .registers 2

    if-eqz p1, :cond_5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->c:Lcom/huawei/openalliance/ad/ppskit/ll;

    return-void

    :cond_5
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->c:Lcom/huawei/openalliance/ad/ppskit/ll;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;
.super Lcom/huawei/openalliance/ad/ppskit/nw;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nw;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->k()V

    return-void
.end method

.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->a(I)V

    return-void
.end method

.method public a(JI)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->a(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView (com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView)
.class public Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;
.super Landroid/widget/HorizontalScrollView;

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final a:Ljava/lang/String; = "MyHorizontalScrollView"


# instance fields
.field private b:Landroid/widget/LinearLayout;

.field private c:I

.field private d:I

.field private e:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

.field private f:I

.field private g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;

.field private h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->h:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->b(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->f:I

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "outMetrics.widthPixels"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->f:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "MyHorizontalScrollView"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;

    return-object p0
.end method


# virtual methods
.method public a(I)V
    .registers 8

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->h:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_5f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->e:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    new-instance v2, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->f:I

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->c:I

    sub-int/2addr v1, v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result v3

    float-to-int v3, v3

    add-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->f:I

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->c:I

    sub-int/2addr v3, v5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result v4

    float-to-int v4, v4

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v2, v1, v0, v3, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->h:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_5f
    :goto_5f
    if-ge v0, p1, :cond_82

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->e:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$1;

    invoke-direct {v3, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->h:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    :cond_82
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->e:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->c:I

    if-nez v2, :cond_5f

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->d:I

    if-nez v2, :cond_5f

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->measure(II)V

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->d:I

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->a(Landroid/content/Context;I)F

    move-result v3

    float-to-int v3, v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->c:I

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const-string v0, "MyHorizontalScrollView"

    const-string v1, "%d,%d"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->a()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->a(I)V

    return-void
.end method

.method public getmChildViewWidth()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->c:I

    return v0
.end method

.method public getmScreenWitdh()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->f:I

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onMeasure(II)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->onMeasure(II)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->b:Landroid/widget/LinearLayout;

    return-void
.end method

.method public setClickItemKListener(Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->g:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView$1)
.class Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$1;->b:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$1;->b:Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;->a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;

    move-result-object p1

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$1;->a:I

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;->a(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView.a (com.huawei.openalliance.ad.ppskit.augreality.view.PPSArHorizontalScrollView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/augreality/view/PPSArHorizontalScrollView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method

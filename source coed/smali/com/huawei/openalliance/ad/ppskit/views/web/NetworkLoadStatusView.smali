###### Class com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView (com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;
.super Landroid/widget/RelativeLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;
    }
.end annotation


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x0

.field public static final c:I = -0x1

.field public static final d:I = -0x2

.field private static final g:Ljava/lang/String; = "NetworkLoadStatusView"


# instance fields
.field e:Ljava/lang/String;

.field public f:Landroid/view/View$OnClickListener;

.field private h:I

.field private i:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;

.field private j:Landroid/widget/ImageView;

.field private k:Landroid/widget/TextView;

.field private l:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->h:I

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->h:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    sget-object v0, Lga/d;->c:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_14
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->e:Ljava/lang/String;
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_21

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->a()V

    return-void

    :catchall_21
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;)Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->i:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;

    return-object p0
.end method

.method private a()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_55

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d01df

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0d35

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->j:Landroid/widget/ImageView;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->j:Landroid/widget/ImageView;

    const v2, 0x7f0803ac

    :goto_2c
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_36

    :cond_30
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->j:Landroid/widget/ImageView;

    const v2, 0x7f0803ab

    goto :goto_2c

    :goto_36
    const v1, 0x7f0a0d22

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->k:Landroid/widget/TextView;

    const v1, 0x7f0a0ede

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->l:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_55
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "StatusView can host only one direct child"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private b()V
    .registers 3

    const-string v0, "NetworkLoadStatusView"

    const-string v1, "displayError"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->h:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->j:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->k:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->l:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private c()V
    .registers 3

    const-string v0, "NetworkLoadStatusView"

    const-string v1, "displayNotNetwork"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x2

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->h:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->j:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->l:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->l:Landroid/widget/Button;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->f:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setChildViewVisibility(I)V
    .registers 8

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_25

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    const v5, 0x7f0a1133

    if-ne v4, v5, :cond_1f

    if-nez p1, :cond_1a

    const/16 v4, 0x8

    goto :goto_1b

    :cond_1a
    const/4 v4, 0x0

    :goto_1b
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_22

    :cond_1f
    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    :goto_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_25
    return-void
.end method


# virtual methods
.method public getCurrentState()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->h:I

    return v0
.end method

.method public setErrorText(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->e:Ljava/lang/String;

    return-void
.end method

.method public setOnEmptyClickListener(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->i:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;

    return-void
.end method

.method public setState(I)V
    .registers 6

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "NetworkLoadStatusView"

    const-string v3, "setState:%s"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->h:I

    const/4 v0, -0x2

    const/16 v1, 0x8

    if-eq p1, v0, :cond_29

    const/4 v0, -0x1

    if-eq p1, v0, :cond_22

    if-eqz p1, :cond_1e

    return-void

    :cond_1e
    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->setChildViewVisibility(I)V

    return-void

    :cond_22
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->b()V

    :goto_25
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->setChildViewVisibility(I)V

    return-void

    :cond_29
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->c()V

    goto :goto_25
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;)Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;->a(Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView;)Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;->onClick(Landroid/view/View;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView.a (com.huawei.openalliance.ad.ppskit.views.web.NetworkLoadStatusView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/web/NetworkLoadStatusView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract onClick(Landroid/view/View;)V
.end method

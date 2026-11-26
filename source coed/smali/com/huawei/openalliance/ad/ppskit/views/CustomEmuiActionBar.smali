###### Class com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar (com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar)
.class public Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Landroid/widget/TextView;

.field private b:Landroid/widget/ImageView;

.field private c:Landroid/widget/ImageView;

.field private d:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x97

    const/16 v1, 0xa8

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070153

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v0, v1, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->a(Landroid/content/Context;Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->a()V

    return-void
.end method

.method private a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->c:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->b:Landroid/widget/ImageView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method private a(Landroid/content/Context;Z)V
    .registers 4

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d00b4

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a09ca

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->c:Landroid/widget/ImageView;

    const p1, 0x7f0a09cd

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->a:Landroid/widget/TextView;

    const p1, 0x7f0a09cc

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->b:Landroid/widget/ImageView;

    if-eqz p1, :cond_35

    if-eqz p2, :cond_31

    const/4 p2, 0x0

    goto :goto_32

    :cond_31
    const/4 p2, 0x4

    :goto_32
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_35
    return-void
.end method


# virtual methods
.method public a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->a:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    goto :goto_9

    :cond_8
    const/4 p1, 0x4

    :goto_9
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_c
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->d:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->c:Landroid/widget/ImageView;

    if-ne p1, v1, :cond_c

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;->g()V

    return-void

    :cond_c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->b:Landroid/widget/ImageView;

    if-ne p1, v1, :cond_13

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;->onMenuBtnClick(Landroid/view/View;)V

    :cond_13
    return-void
.end method

.method public setCallBack(Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->d:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->a:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->a:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar.a (com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract g()V
.end method

.method public abstract onMenuBtnClick(Landroid/view/View;)V
.end method

###### Class com.huawei.openalliance.ad.views.dialog.PPSTransparencyDialog (com.huawei.openalliance.ad.views.dialog.PPSTransparencyDialog)
.class public Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;
.super Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;


# instance fields
.field private n:Lcom/huawei/openalliance/ad/views/dsa/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;[I[II)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)Lcom/huawei/openalliance/ad/views/dsa/a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->n:Lcom/huawei/openalliance/ad/views/dsa/a;

    return-object p0
.end method

.method private F()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;-><init>(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$1;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->d:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    if-eqz v2, :cond_11

    check-cast v1, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->setDsaJumpListener(Lcom/huawei/openalliance/ad/views/dsa/a;)V

    :cond_11
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->c:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    if-eqz v2, :cond_1c

    check-cast v1, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->setDsaJumpListener(Lcom/huawei/openalliance/ad/views/dsa/a;)V

    :cond_1c
    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->haid_transparency_dialog_root:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S:Landroid/widget/RelativeLayout;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->margin_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->F:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->anchor_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->D:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->top_dsa_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->c:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->top_dsa_iv:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->f:Landroid/widget/ImageView;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->bottom_dsa_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->d:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->bottom_dsa_iv:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->g:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->F()V

    return-void
.end method

.method public Code(ZLcom/huawei/openalliance/ad/views/PPSLabelView$d;Lcom/huawei/openalliance/ad/views/dsa/a;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/dsa/DomesticDsaView;->Code(ZLcom/huawei/openalliance/ad/views/PPSLabelView$d;)V

    :cond_b
    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->n:Lcom/huawei/openalliance/ad/views/dsa/a;

    return-void
.end method

.method public I()V
    .registers 2

    const/high16 v0, 0x41800000    # 16.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->b:F

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->I()V

    return-void
.end method

.method public S()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void
.end method

.method public Z()V
    .registers 7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    const/high16 v1, 0x42100000    # 36.0f

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->C:I

    iget v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V:I

    sub-int/2addr v2, v1

    sub-int/2addr v2, v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    aget v4, v5, v4

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v3, v0

    if-ge v3, v1, :cond_31

    goto :goto_32

    :cond_31
    move v1, v3

    :goto_32
    if-le v1, v2, :cond_35

    goto :goto_36

    :cond_35
    move v2, v1

    :goto_36
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->h:Landroid/widget/ImageView;

    neg-int v1, v2

    int-to-float v1, v1

    :goto_40
    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void

    :cond_44
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->h:Landroid/widget/ImageView;

    int-to-float v1, v2

    goto :goto_40
.end method

.method public getLayoutId()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->C()Z

    move-result v0

    if-eqz v0, :cond_9

    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_transparency_dialog_splash:I

    return v0

    :cond_9
    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_transparency_dialog:I

    return v0
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSTransparencyDialog"

    const-string v1, "onDetachedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.dialog.PPSTransparencyDialog.AnonymousClass1 (com.huawei.openalliance.ad.views.dialog.PPSTransparencyDialog$1)
.class synthetic Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.views.dialog.PPSTransparencyDialog.a (com.huawei.openalliance.ad.views.dialog.PPSTransparencyDialog$a)
.class Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/dsa/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;->Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;-><init>(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;->Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;->Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->Code(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)Lcom/huawei/openalliance/ad/views/dsa/a;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog$a;->Code:Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;->Code(Lcom/huawei/openalliance/ad/views/dialog/PPSTransparencyDialog;)Lcom/huawei/openalliance/ad/views/dsa/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/dsa/a;->Code()V

    :cond_16
    return-void
.end method

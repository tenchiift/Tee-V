###### Class com.huawei.openalliance.ad.views.dialog.PPSBaseDialog (com.huawei.openalliance.ad.views.dialog.PPSBaseDialog)
.class public abstract Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;
.super Landroid/widget/RelativeLayout;


# instance fields
.field protected B:I

.field protected C:I

.field protected D:Landroid/view/View;

.field protected F:Landroid/view/View;

.field protected I:I

.field protected L:[I

.field protected S:Landroid/widget/RelativeLayout;

.field protected V:I

.field protected a:[I

.field protected b:F

.field protected c:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

.field protected d:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

.field protected e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

.field protected f:Landroid/widget/ImageView;

.field protected g:Landroid/widget/ImageView;

.field protected h:Landroid/widget/ImageView;

.field protected i:Landroid/content/Context;

.field protected j:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->b:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->j:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p2, 0x40c00000    # 6.0f

    iput p2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->b:F

    const/4 p2, -0x1

    iput p2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->j:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p2, 0x40c00000    # 6.0f

    iput p2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->b:F

    const/4 p2, -0x1

    iput p2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->j:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[I)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->b:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->j:I

    const/4 v0, 0x0

    if-nez p2, :cond_f

    move-object p2, v0

    goto :goto_14

    :cond_f
    array-length v1, p2

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    :goto_14
    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    if-nez p3, :cond_19

    goto :goto_1e

    :cond_19
    array-length p2, p3

    invoke-static {p3, p2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    :goto_1e
    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[II)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->b:F

    iput p4, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->j:I

    const/4 p4, 0x0

    if-nez p2, :cond_e

    move-object p2, p4

    goto :goto_13

    :cond_e
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    :goto_13
    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    if-nez p3, :cond_18

    goto :goto_1d

    :cond_18
    array-length p2, p3

    invoke-static {p3, p2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p4

    :goto_1d
    iput-object p4, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->getLayoutId()I

    move-result v1

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->I()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->F()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->D()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S()V

    return-void
.end method

.method private Code(Z)V
    .registers 5

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_8

    const/16 v2, 0x8

    goto :goto_9

    :cond_8
    const/4 v2, 0x0

    :goto_9
    if-eqz p1, :cond_c

    goto :goto_e

    :cond_c
    const/16 v0, 0x8

    :goto_e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->c:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->f:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->g:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->d:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->d:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    goto :goto_29

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->c:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    :goto_29
    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->g:Landroid/widget/ImageView;

    goto :goto_32

    :cond_30
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->f:Landroid/widget/ImageView;

    :goto_32
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->h:Landroid/widget/ImageView;

    return-void
.end method

.method private D()V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_37

    :cond_7
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    iget v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V:I

    const/4 v2, 0x0

    aget v3, v0, v2

    sub-int/2addr v1, v3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    aget v3, v3, v2

    sub-int/2addr v1, v3

    aput v1, v0, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v2

    aput-object v1, v4, v3

    const-string v0, "PPSAdvertiserInfoDialog"

    const-string v1, "rtl mAnchorViewLoc[x,y]= %d, %d"

    invoke-static {v0, v1, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_37
    :goto_37
    return-void
.end method

.method private F()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Code()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setForceDarkAllowed(Z)V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog$a;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog$a;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private L()V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->F:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_27

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    aget v4, v1, v3

    iput v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    aget v1, v1, v2

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->F:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->D:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_42

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    aget v3, v1, v3

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    aget v1, v1, v2

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->D:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_42
    return-void
.end method

.method private S()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->Code([I[I)V

    :cond_1d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Z()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->b()V

    return-void
.end method

.method private V(Z)Landroid/widget/RelativeLayout$LayoutParams;
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/m;->C(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_26

    iget v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B:I

    if-eq v3, v2, :cond_24

    const/16 v5, 0x9

    if-ne v5, v2, :cond_26

    :cond_24
    const/4 v2, 0x1

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    :goto_27
    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/m;->S(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_38

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/m;->F(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_38

    goto :goto_39

    :cond_38
    const/4 v3, 0x0

    :goto_39
    if-nez p1, :cond_63

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->f(Landroid/content/Context;)I

    move-result p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-interface {v1, v2}, Lcom/huawei/hms/ads/cw;->Code(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_5f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S:Landroid/widget/RelativeLayout;

    invoke-interface {v1, v2}, Lcom/huawei/hms/ads/cw;->Code(Landroid/view/View;)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :cond_5f
    invoke-virtual {v0, v4, p1, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    return-object v0

    :cond_63
    if-nez v1, :cond_6b

    if-nez v2, :cond_6b

    if-eqz v3, :cond_6a

    goto :goto_6b

    :cond_6a
    return-object v0

    :cond_6b
    :goto_6b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->S(Landroid/content/Context;)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, v4, v4, v4, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private a()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    aget v2, v2, v1

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->I:I

    div-int/lit8 v0, v0, 0x2

    if-gt v2, v0, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->Code(Z)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V(Z)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    if-eqz v1, :cond_2e

    if-eqz v0, :cond_2e

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2e
    return-void
.end method

.method private b()V
    .registers 8

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void

    :cond_a
    iget v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSAdvertiserInfoDialog"

    const-string v2, "getRealOrientation orientation %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->C()Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->h:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    iget v5, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V:I

    const/16 v6, 0xc

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/views/dialog/a;->Code(Landroid/content/Context;ILandroid/widget/ImageView;Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;II)V

    return-void

    :cond_33
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->h:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    iget v4, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/views/dialog/a;->Code(Landroid/content/Context;ILandroid/widget/ImageView;Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;I)V

    return-void
.end method


# virtual methods
.method public B()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->L:[I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_c

    array-length v0, v0

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->a:[I

    if-eqz v4, :cond_16

    array-length v4, v4

    if-ne v4, v1, :cond_16

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v0, :cond_1c

    if-eqz v1, :cond_1c

    return v3

    :cond_1c
    return v2
.end method

.method public C()Z
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->j:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public abstract Code()V
.end method

.method public I()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/d;->V(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/d;->Code(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->I:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->c(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->B:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->i:Landroid/content/Context;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->C:I

    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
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

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v3

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v4, v0

    if-ge v4, v1, :cond_2a

    goto :goto_2b

    :cond_2a
    move v1, v4

    :goto_2b
    if-le v1, v2, :cond_2e

    goto :goto_2f

    :cond_2e
    move v2, v1

    :goto_2f
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->h:Landroid/widget/ImageView;

    neg-int v1, v2

    int-to-float v1, v1

    :goto_39
    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void

    :cond_3d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->h:Landroid/widget/ImageView;

    int-to-float v1, v2

    goto :goto_39
.end method

.method public getBottomDialogView()Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->d:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    return-object v0
.end method

.method public abstract getLayoutId()I
.end method

.method public bridge synthetic getRootView()Landroid/view/View;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->getRootView()Landroid/widget/RelativeLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRootView()Landroid/widget/RelativeLayout;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method public getTopDialogView()Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->c:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    return-object v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V()V

    return-void
.end method

.method public setAdContent(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->setAdContentData(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->S()V

    return-void
.end method

.method public setScreenHeight(I)V
    .registers 2

    if-lez p1, :cond_4

    iput p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->I:I

    :cond_4
    return-void
.end method

.method public setScreenWidth(I)V
    .registers 2

    if-lez p1, :cond_4

    iput p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->V:I

    :cond_4
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.dialog.PPSBaseDialog.a (com.huawei.openalliance.ad.views.dialog.PPSBaseDialog$a)
.class Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog$a;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p1, :cond_f

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_f
    return-void
.end method

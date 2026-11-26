###### Class com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog (com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;
.super Landroid/widget/RelativeLayout;


# static fields
.field private static final q:Ljava/lang/String; = "PPSAdvertiserInfoDialog"

.field private static final r:I = 0x28

.field private static final s:I = 0xc


# instance fields
.field protected a:[I

.field protected b:[I

.field protected c:F

.field protected d:I

.field protected e:I

.field protected f:Landroid/widget/RelativeLayout;

.field protected g:Landroid/view/View;

.field protected h:Landroid/view/View;

.field protected i:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

.field protected j:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

.field protected k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

.field protected l:Landroid/widget/ImageView;

.field protected m:Landroid/widget/ImageView;

.field protected n:Landroid/widget/ImageView;

.field protected o:Landroid/content/Context;

.field protected p:I

.field private t:I

.field private u:I

.field private v:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;

.field private w:Ljava/lang/Boolean;

.field private x:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p2, 0x40c00000    # 6.0f

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    const/4 p2, -0x1

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p2, 0x40c00000    # 6.0f

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    const/4 p2, -0x1

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/high16 p2, 0x40c00000    # 6.0f

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    const/4 p2, -0x1

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[I)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    const/4 v0, 0x0

    if-nez p2, :cond_f

    move-object p2, v0

    goto :goto_14

    :cond_f
    array-length v1, p2

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    :goto_14
    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    if-nez p3, :cond_19

    goto :goto_1e

    :cond_19
    array-length p2, p3

    invoke-static {p3, p2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    :goto_1e
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[II)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    const/4 p4, 0x0

    if-nez p2, :cond_e

    move-object p2, p4

    goto :goto_13

    :cond_e
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    :goto_13
    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    if-nez p3, :cond_18

    goto :goto_1d

    :cond_18
    array-length p2, p3

    invoke-static {p3, p2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p4

    :goto_1d
    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[ILjava/lang/Boolean;)V
    .registers 7

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x40c00000    # 6.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    const/4 v0, 0x0

    if-nez p2, :cond_f

    move-object p2, v0

    goto :goto_14

    :cond_f
    array-length v1, p2

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    :goto_14
    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    if-nez p3, :cond_19

    goto :goto_1e

    :cond_19
    array-length p2, p3

    invoke-static {p3, p2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    :goto_1e
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->w:Ljava/lang/Boolean;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Landroid/content/Context;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->getLayoutId()I

    move-result v1

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/view/View;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->d(Landroid/app/Activity;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->x:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->e()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->l()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->m()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k()V

    return-void
.end method

.method private a(Z)V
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
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->i:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->l:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->m:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    goto :goto_29

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->i:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    :goto_29
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->m:Landroid/widget/ImageView;

    goto :goto_32

    :cond_30
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->l:Landroid/widget/ImageView;

    :goto_32
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n:Landroid/widget/ImageView;

    return-void
.end method

.method private b(Z)Landroid/widget/RelativeLayout$LayoutParams;
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_26

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->u:I

    if-eq v3, v2, :cond_24

    const/16 v5, 0x9

    if-ne v5, v2, :cond_26

    :cond_24
    const/4 v2, 0x1

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    :goto_27
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_38

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_38

    goto :goto_39

    :cond_38
    const/4 v3, 0x0

    :goto_39
    if-nez p1, :cond_6e

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->x:Z

    if-eqz p1, :cond_46

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->L(Landroid/content/Context;)I

    move-result p1

    goto :goto_6a

    :cond_46
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;)I

    move-result p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_6a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/view/View;)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :cond_6a
    :goto_6a
    invoke-virtual {v0, v4, p1, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    return-object v0

    :cond_6e
    if-nez v1, :cond_76

    if-nez v2, :cond_76

    if-eqz v3, :cond_75

    goto :goto_76

    :cond_75
    return-object v0

    :cond_76
    :goto_76
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->M(Landroid/content/Context;)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, v4, v4, v4, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private k()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    if-eqz v0, :cond_24

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a([I[I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setWhyThisAdClickListener(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;)V

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p()V

    return-void
.end method

.method private l()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setForceDarkAllowed(Z)V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog$a;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog$a;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private m()V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_37

    :cond_7
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d:I

    const/4 v2, 0x0

    aget v3, v0, v2

    sub-int/2addr v1, v3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    aget v3, v3, v2

    sub-int/2addr v1, v3

    aput v1, v0, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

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

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_37
    :goto_37
    return-void
.end method

.method private n()V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_34

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    aget v4, v1, v2

    iput v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->x:Z

    if-eqz v4, :cond_2c

    aget v1, v1, v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    aget v4, v4, v3

    sub-int/2addr v1, v4

    :goto_29
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    goto :goto_2f

    :cond_2c
    aget v1, v1, v3

    goto :goto_29

    :goto_2f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v1, :cond_4f

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    aget v2, v1, v2

    iput v2, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    aget v1, v1, v3

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->h:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4f
    return-void
.end method

.method private o()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    aget v2, v2, v1

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->t:I

    div-int/lit8 v0, v0, 0x2

    if-gt v2, v0, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->w:Ljava/lang/Boolean;

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :cond_26
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a(Z)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b(Z)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    if-eqz v1, :cond_36

    if-eqz v0, :cond_36

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_36
    return-void
.end method

.method private p()V
    .registers 8

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void

    :cond_a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->h()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->u:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d:I

    const/16 v6, 0xc

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/b;->a(Landroid/content/Context;ILandroid/widget/ImageView;Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;II)V

    return-void

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->u:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/b;->a(Landroid/content/Context;ILandroid/widget/ImageView;Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;I)V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public a([I[I)V
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_5

    move-object p1, v0

    goto :goto_a

    :cond_5
    array-length v1, p1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    :goto_a
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    if-nez p2, :cond_f

    goto :goto_14

    :cond_f
    array-length p1, p2

    invoke-static {p2, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    :goto_14
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k()V

    return-void
.end method

.method public b()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k()V

    return-void
.end method

.method public c()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->c()V

    return-void
.end method

.method public d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method public e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->p(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->o(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->t:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->u:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->e:I

    return-void
.end method

.method public f()V
    .registers 7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    const/high16 v1, 0x42100000    # 36.0f

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->e:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d:I

    sub-int/2addr v2, v1

    sub-int/2addr v2, v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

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
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n:Landroid/widget/ImageView;

    neg-int v1, v2

    int-to-float v1, v1

    :goto_39
    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void

    :cond_3d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n:Landroid/widget/ImageView;

    int-to-float v1, v2

    goto :goto_39
.end method

.method public g()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->a:[I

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
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->b:[I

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

.method public getBottomDialogView()Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    return-object v0
.end method

.method public abstract getLayoutId()I
.end method

.method public bridge synthetic getRootView()Landroid/view/View;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->getRootView()Landroid/widget/RelativeLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRootView()Landroid/widget/RelativeLayout;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method public getTopDialogView()Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->i:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    return-object v0
.end method

.method public h()Z
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->p:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public i()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void
.end method

.method public j()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    return v1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void
.end method

.method public setAdContent(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setContentInfo(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k()V

    return-void
.end method

.method public setScreenHeight(I)V
    .registers 2

    if-lez p1, :cond_4

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->t:I

    :cond_4
    return-void
.end method

.method public setScreenWidth(I)V
    .registers 2

    if-lez p1, :cond_4

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d:I

    :cond_4
    return-void
.end method

.method public setWhyThisAdClickListener(Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->v:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView$a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog.a (com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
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

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p1, :cond_f

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_f
    return-void
.end method

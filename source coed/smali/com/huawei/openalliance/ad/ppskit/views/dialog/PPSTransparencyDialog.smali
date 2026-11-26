###### Class com.huawei.openalliance.ad.ppskit.views.dialog.PPSTransparencyDialog (com.huawei.openalliance.ad.ppskit.views.dialog.PPSTransparencyDialog)
.class public Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;
.super Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;


# static fields
.field private static final q:Ljava/lang/String; = "PPSTransparencyDialog"

.field private static final r:F = 16.0f

.field private static final s:F = 6.0f


# instance fields
.field private t:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;[I[I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;[I[II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[I[ILjava/lang/Boolean;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;-><init>(Landroid/content/Context;[I[ILjava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;)Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;->t:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    return-object p0
.end method

.method private k()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$1;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    if-eqz v2, :cond_11

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->setDsaJumpListener(Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V

    :cond_11
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->i:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    if-eqz v2, :cond_1c

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->setDsaJumpListener(Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V

    :cond_1c
    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    const v0, 0x7f0a0954

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->f:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a0bfe

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->g:Landroid/view/View;

    const v0, 0x7f0a013e

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->h:Landroid/view/View;

    const v0, 0x7f0a1244

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->i:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    const v0, 0x7f0a1242

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->l:Landroid/widget/ImageView;

    const v0, 0x7f0a0316

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    const v0, 0x7f0a0314

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->m:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;->k()V

    return-void
.end method

.method public a(ZLcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->a(ZLcom/huawei/openalliance/ad/ppskit/views/PPSLabelView$c;)V

    :cond_b
    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;->t:Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    return-void
.end method

.method public e()V
    .registers 2

    const/high16 v0, 0x41800000    # 16.0f

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->c:F

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->e()V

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

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->o:Landroid/content/Context;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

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
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n:Landroid/widget/ImageView;

    neg-int v1, v2

    int-to-float v1, v1

    :goto_40
    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void

    :cond_44
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->n:Landroid/widget/ImageView;

    int-to-float v1, v2

    goto :goto_40
.end method

.method public getLayoutId()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->h()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, 0x7f0d00ef

    return v0

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    const v0, 0x7f0d00f0

    return v0

    :cond_18
    const v0, 0x7f0d00ee

    return v0
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSTransparencyDialog"

    const-string v1, "onDetachedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.dialog.PPSTransparencyDialog.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.dialog.PPSTransparencyDialog$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.ppskit.views.dialog.PPSTransparencyDialog.a (com.huawei.openalliance.ad.ppskit.views.dialog.PPSTransparencyDialog$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "PPSTransparencyDialog"

    const-string v1, "onDsaJump"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSBaseDialog;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;->a(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;)Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;->a(Lcom/huawei/openalliance/ad/ppskit/views/dialog/PPSTransparencyDialog;)Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;->a()V

    :cond_1d
    return-void
.end method

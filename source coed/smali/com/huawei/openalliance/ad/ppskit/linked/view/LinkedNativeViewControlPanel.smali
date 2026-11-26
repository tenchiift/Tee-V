###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedNativeViewControlPanel (com.huawei.openalliance.ad.ppskit.linked.view.LinkedNativeViewControlPanel)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;


# static fields
.field private static final a:Ljava/lang/String; = "LinkedNativeViewControlPanel"


# instance fields
.field private b:Landroid/widget/ImageView;

.field private c:Landroid/widget/ImageView;

.field private d:Landroid/widget/ImageView;

.field private e:Landroid/widget/SeekBar;

.field private f:Landroid/widget/ImageView;

.field private g:Landroid/widget/TextView;

.field private h:Landroid/widget/TextView;

.field private i:Landroid/view/View;

.field private j:Landroid/widget/ImageView;

.field private k:Landroid/view/View;

.field private l:Landroid/view/View;

.field private m:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

.field private n:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static a()I
    .registers 1

    const v0, 0x7f0801d8

    return v0
.end method

.method private a(Landroid/content/Context;)V
    .registers 6

    const-string v0, "LinkedNativeViewControlPanel"

    :try_start_2
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d00d7

    invoke-virtual {v1, v2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const v1, 0x7f0a09e4

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->k:Landroid/view/View;

    const v1, 0x7f0a09e3

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->c:Landroid/widget/ImageView;

    const v1, 0x7f0a09e2

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->d:Landroid/widget/ImageView;

    const v1, 0x7f0a09eb

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->f:Landroid/widget/ImageView;

    const v1, 0x7f0a09ec

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->g:Landroid/widget/TextView;

    const v1, 0x7f0a09ed

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->h:Landroid/widget/TextView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(ZZ)I

    move-result v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->c:Landroid/widget/ImageView;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->c:Landroid/widget/ImageView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    const v1, 0x7f0a09e9

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->i:Landroid/view/View;

    const v1, 0x7f0a09e1

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->b:Landroid/widget/ImageView;

    const v1, 0x7f0a09ea

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->j:Landroid/widget/ImageView;

    const v1, 0x7f0a09e7

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->l:Landroid/view/View;

    const v1, 0x7f0a09e0

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->m:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->d()V

    const v1, 0x7f0a09e8

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->n:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result p1

    if-eqz p1, :cond_b5

    const p1, 0x7f0a09e6

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_ae
    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->e:Landroid/widget/SeekBar;

    goto :goto_bd

    :catch_b3
    move-exception p1

    goto :goto_c3

    :cond_b5
    const p1, 0x7f0a09e5

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    goto :goto_ae

    :goto_bd
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->e:Landroid/widget/SeekBar;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V
    :try_end_c2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c2} :catch_d5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c2} :catch_b3

    return-void

    :goto_c3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "init"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_da

    :catch_d5
    const-string p1, "init RuntimeException"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_da
    return-void
.end method

.method public static b()I
    .registers 1

    const v0, 0x7f0801d7

    return v0
.end method

.method public static c()I
    .registers 1

    const v0, 0x7f0801d9

    return v0
.end method


# virtual methods
.method public a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->c:Landroid/widget/ImageView;

    if-eqz v0, :cond_d

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    goto :goto_a

    :cond_8
    const/16 p1, 0x8

    :goto_a
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_d
    return-void
.end method

.method public d()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->m:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->getStyle()Lcom/huawei/openalliance/ad/ppskit/linked/view/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;->a()Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->m:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    iget v2, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->b:I

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->setTextColor(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->m:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public e()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->b:Landroid/widget/ImageView;

    return-object v0
.end method

.method public f()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->c:Landroid/widget/ImageView;

    return-object v0
.end method

.method public g()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->d:Landroid/widget/ImageView;

    return-object v0
.end method

.method public h()Landroid/widget/SeekBar;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->e:Landroid/widget/SeekBar;

    return-object v0
.end method

.method public i()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->f:Landroid/widget/ImageView;

    return-object v0
.end method

.method public j()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->g:Landroid/widget/TextView;

    return-object v0
.end method

.method public k()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->h:Landroid/widget/TextView;

    return-object v0
.end method

.method public l()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->i:Landroid/view/View;

    return-object v0
.end method

.method public m()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->j:Landroid/widget/ImageView;

    return-object v0
.end method

.method public n()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->l:Landroid/view/View;

    return-object v0
.end method

.method public o()Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->m:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    return-object v0
.end method

.method public p()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->k:Landroid/view/View;

    return-object v0
.end method

.method public setNonWifiAlertMsg(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->n:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_7
    return-void
.end method

.method public setNonWifiAlertMsg(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->n:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.dialog.c (com.huawei.openalliance.ad.ppskit.views.dialog.c)
.class public Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;
.super Lcom/huawei/openalliance/ad/ppskit/views/dialog/a;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private a:Landroid/widget/TextView;

.field private b:Landroid/widget/TextView;

.field private c:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/a;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/a;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/a;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method private c()V
    .registers 2

    const v0, 0x7f0a0e3e

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->a:Landroid/widget/TextView;

    const v0, 0x7f0a0e3f

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->b:Landroid/widget/TextView;

    return-void
.end method

.method private d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->a:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->b:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->c:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->c:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->a:Landroid/widget/TextView;

    if-ne p1, v1, :cond_f

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;->h()V

    :goto_b
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void

    :cond_f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->b:Landroid/widget/TextView;

    if-ne p1, v1, :cond_17

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;->i()V

    goto :goto_b

    :cond_17
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/a;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d00b5

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->c()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->d()V

    return-void
.end method

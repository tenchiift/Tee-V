###### Class com.huawei.opendevice.open.AboutOaidActivity (com.huawei.opendevice.open.AboutOaidActivity)
.class public Lcom/huawei/opendevice/open/AboutOaidActivity;
.super Lcom/huawei/opendevice/open/BaseStatementActivity;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/opendevice/open/BaseStatementActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final Q()Ljava/lang/String;
    .registers 2

    const-string v0, "aboutOaid"

    return-object v0
.end method

.method public final U(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 4

    new-instance v0, Lha/d0;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, Lha/d0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final X()Ljava/lang/String;
    .registers 2

    const-string v0, "terms"

    return-object v0
.end method

.method public final Y()Ljava/lang/String;
    .registers 2

    const-string v0, "htm/instructions/"

    return-object v0
.end method

.method public final d()I
    .registers 2

    const v0, 0x7f1303df

    return v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseStatementActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result p1

    if-eqz p1, :cond_2d

    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseStatementActivity;->l0:Z

    if-eqz p1, :cond_1f

    const p1, 0x7f0a1092

    :goto_18
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    goto :goto_23

    :cond_1f
    const p1, 0x7f0a139d

    goto :goto_18

    :goto_23
    const v0, 0x7f1303df

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2d
    return-void
.end method

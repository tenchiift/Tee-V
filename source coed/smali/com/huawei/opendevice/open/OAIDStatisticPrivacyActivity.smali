###### Class com.huawei.opendevice.open.OAIDStatisticPrivacyActivity (com.huawei.opendevice.open.OAIDStatisticPrivacyActivity)
.class public Lcom/huawei/opendevice/open/OAIDStatisticPrivacyActivity;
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

    const-string v0, "statistics"

    return-object v0
.end method

.method public final U(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 4

    const-string v0, "OAIDStatisticPrivacyActivity"

    const-string v1, "loadFromServer"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lha/e0;

    invoke-direct {v0, p0, p1}, Lha/e0;-><init>(Lcom/huawei/opendevice/open/OAIDStatisticPrivacyActivity;Lcom/huawei/opendevice/open/BaseWebActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final W(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/huawei/opendevice/open/BaseWebActivity;->a(Ljava/lang/String;)V

    return-void

    :cond_10
    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseStatementActivity;->W(Lcom/huawei/opendevice/open/BaseWebActivity;)V

    return-void
.end method

.method public final X()Ljava/lang/String;
    .registers 2

    const-string v0, "privacy-statement"

    return-object v0
.end method

.method public final Y()Ljava/lang/String;
    .registers 2

    const-string v0, "htm/statistics_oobe/"

    return-object v0
.end method

.method public final Z()Ljava/lang/String;
    .registers 3

    invoke-super {p0}, Lcom/huawei/opendevice/open/BaseStatementActivity;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v1, "CN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v0, "UNKNOWN"

    :cond_18
    return-object v0
.end method

.method public final d()I
    .registers 2

    const v0, 0x7f1303e0

    return v0
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d017d

    return v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 6

    const-string v0, "OAIDStatisticPrivacyActivity"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseStatementActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result p1

    if-eqz p1, :cond_34

    iget-object p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-eqz p1, :cond_34

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    iget v0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    add-int/lit8 v1, v1, 0x30

    iget v2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget v3, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_34
    return-void
.end method

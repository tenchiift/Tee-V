###### Class com.huawei.opendevice.open.PrivacyActivity (com.huawei.opendevice.open.PrivacyActivity)
.class public Lcom/huawei/opendevice/open/PrivacyActivity;
.super Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final Q()Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    if-nez v0, :cond_15

    const-string v0, "privacyThirdCN"

    return-object v0

    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "privacy"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->E(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final d(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    new-instance v1, Lha/b0;

    invoke-direct {v1, p0, v0, p1}, Lha/b0;-><init>(Lcom/huawei/opendevice/open/BaseWebActivity;ZLcom/huawei/opendevice/open/BaseWebActivity;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d017d

    return v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseWebActivity;->onCreate(Landroid/os/Bundle;)V

    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    if-nez p1, :cond_17

    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->e0:Z

    if-eqz p1, :cond_17

    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->X:Z

    if-eqz p1, :cond_17

    const-string p1, "hwpps://privacy"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->finish()V

    :cond_17
    return-void
.end method

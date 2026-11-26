###### Class com.huawei.opendevice.open.WhyThisAdStatementActivity (com.huawei.opendevice.open.WhyThisAdStatementActivity)
.class public Lcom/huawei/opendevice/open/WhyThisAdStatementActivity;
.super Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final Q()Ljava/lang/String;
    .registers 2

    const-string v0, "whyThisAdThird"

    return-object v0
.end method

.method public final d()I
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-nez v0, :cond_e

    const v0, 0x7f130231

    return v0

    :cond_e
    const v0, 0x7f1303b2

    return v0
.end method

.method public final d(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 4

    new-instance v0, Lh0/d;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0, p1}, Lh0/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d017d

    return v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseWebActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->f0:Z

    if-nez v0, :cond_1b

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->e0:Z

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->X:Z

    if-eqz v0, :cond_1b

    const-string v0, "hwpps://ad"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseWebActivity;->finish()V

    :cond_1b
    return-void
.end method

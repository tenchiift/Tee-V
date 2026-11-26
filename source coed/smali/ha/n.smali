###### Class ha.n (ha.n)
.class public final Lha/n;
.super Landroid/text/style/ClickableSpan;


# instance fields
.field public final a:Lcom/huawei/opendevice/open/BaseSettingActivity;

.field public b:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/BaseSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    iput-object p1, p0, Lha/n;->a:Lcom/huawei/opendevice/open/BaseSettingActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, Lha/n;->a:Lcom/huawei/opendevice/open/BaseSettingActivity;

    const-string v0, "onClick"

    const-string v1, "ClickSpan"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lha/n;->b:Ljava/lang/Class;

    if-nez v0, :cond_13

    const-string p1, "onClick activity is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_13
    :try_start_13
    new-instance v0, Landroid/content/Intent;

    iget-object v2, p0, Lha/n;->b:Ljava/lang/Class;

    invoke-direct {v0, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-class v2, Lcom/huawei/opendevice/open/SimplePrivacyActivity;

    iget-object v3, p0, Lha/n;->b:Ljava/lang/Class;

    if-ne v2, v3, :cond_31

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_31

    const v2, 0x8000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_31
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_39
    .catch Landroid/content/ActivityNotFoundException; {:try_start_13 .. :try_end_39} :catch_40
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    const-string p1, "onClick startActivity Exception"

    :goto_3c
    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_43

    :catch_40
    const-string p1, "onClick startActivity ActivityNotFoundException"

    goto :goto_3c

    :goto_43
    return-void
.end method

.method public final updateDrawState(Landroid/text/TextPaint;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    iget-object v0, p0, Lha/n;->a:Lcom/huawei/opendevice/open/BaseSettingActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060104

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    return-void
.end method

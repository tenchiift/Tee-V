###### Class ha.g (ha.g)
.class public final Lha/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/g;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lha/g;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    sget p2, Lcom/huawei/opendevice/open/OAIDSettingActivity;->t0:I

    const-string p2, "OAIDSettingActivity"

    const-string v0, ""

    :try_start_b
    invoke-static {p1}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_f
    .catch Lha/r; {:try_start_b .. :try_end_f} :catch_10

    goto :goto_16

    :catch_10
    const-string v1, "oldOaid handleAnonymousIDStatusChange PpsOpenDeviceException"

    invoke-static {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v0

    :goto_16
    invoke-static {p1}, Lha/q;->e(Landroid/content/Context;)Z

    move-result v2

    invoke-static {p1, v2}, Lha/q;->a(Landroid/content/Context;Z)V

    :try_start_1d
    invoke-static {p1}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2
    :try_end_21
    .catch Lha/r; {:try_start_1d .. :try_end_21} :catch_22

    goto :goto_28

    :catch_22
    const-string v2, "newOAID handleAnonymousIDStatusChange PpsOpenDeviceException"

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object p2, v0

    :goto_28
    new-instance v2, Lha/i;

    invoke-direct {v2, p1, v1, p2}, Lha/i;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    const-string p2, "37"

    const-string v2, "reset_oaid"

    invoke-virtual {p1, p2, v2}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->V()Z

    move-result p2

    if-eqz p2, :cond_53

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/jw;->O()I

    move-result p2

    const/4 v2, 0x1

    if-ne v2, p2, :cond_53

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zu;->a()Lcom/huawei/openalliance/ad/ppskit/zu;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p2, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/zu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_53
    return-void
.end method

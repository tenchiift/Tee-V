###### Class ha.f (ha.f)
.class public final Lha/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/f;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 13

    sget p1, Lcom/huawei/opendevice/open/OAIDSettingActivity;->t0:I

    const-string p1, ""

    iget-object v0, p0, Lha/f;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    invoke-virtual {v0, p2}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->S(Z)V

    iget-boolean v1, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    const-string v2, "limit_oaid_close"

    const-string v3, "limit_oaid_open"

    const-string v4, "36"

    const-string v5, "51"

    const/4 v6, 0x1

    const-string v7, "OAIDSettingActivity"

    if-eqz v1, :cond_b4

    invoke-static {v0}, Lha/q;->e(Landroid/content/Context;)Z

    move-result v1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "handleAnonymousIDStatusChange isLimitTracking="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", isChecked="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_5b

    if-nez p2, :cond_5b

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->q()I

    move-result v1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "getOaidMode: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eq v6, v1, :cond_5b

    invoke-static {v0, v6}, Lha/q;->a(Landroid/content/Context;Z)V

    :cond_5b
    :try_start_5b
    invoke-static {v0}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_5f
    .catch Lha/r; {:try_start_5b .. :try_end_5f} :catch_60

    goto :goto_66

    :catch_60
    const-string v1, "getOaid PpsOpenDeviceException"

    invoke-static {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, p1

    :goto_66
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->a(Landroid/content/Context;)Z

    move-result v8

    if-nez v8, :cond_6f

    invoke-static {v0, p2}, Lha/q;->d(Landroid/content/Context;Z)V

    :cond_6f
    :try_start_6f
    invoke-static {v0}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1
    :try_end_73
    .catch Lha/r; {:try_start_6f .. :try_end_73} :catch_74

    goto :goto_79

    :catch_74
    const-string v8, "getNewOaid PpsOpenDeviceException"

    invoke-static {v7, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_79
    if-eqz p2, :cond_7c

    move-object v4, v5

    :cond_7c
    if-eqz p2, :cond_7f

    move-object v2, v3

    :cond_7f
    invoke-virtual {v0, v4, v2}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_87

    const-string v2, "limitPersonalizedAdOn"

    goto :goto_89

    :cond_87
    const-string v2, "limitPersonalizedAdOff"

    :goto_89
    new-instance v3, Lha/h;

    invoke-direct {v3, v0, v2, v1, p1}, Lha/h;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->V()Z

    move-result p1

    if-eqz p1, :cond_b3

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->O()I

    move-result p1

    if-ne v6, p1, :cond_b3

    if-eqz p2, :cond_a6

    const-string p1, "1"

    goto :goto_a8

    :cond_a6
    const-string p1, "0"

    :goto_a8
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/zu;->a()Lcom/huawei/openalliance/ad/ppskit/zu;

    move-result-object p2

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/zu;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    :cond_b3
    return-void

    :cond_b4
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array v1, v6, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object p1, v1, v6

    const-string p1, "handleAnonymousIdStatusChange, isChecked: %s"

    invoke-static {v7, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->d(Ljava/lang/String;Z)V

    if-eqz p2, :cond_d4

    move-object v4, v5

    :cond_d4
    if-eqz p2, :cond_d7

    move-object v2, v3

    :cond_d7
    invoke-virtual {v0, v4, v2}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

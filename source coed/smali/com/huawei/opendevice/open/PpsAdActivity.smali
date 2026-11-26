###### Class com.huawei.opendevice.open.PpsAdActivity (com.huawei.opendevice.open.PpsAdActivity)
.class public Lcom/huawei/opendevice/open/PpsAdActivity;
.super Lcom/huawei/opendevice/open/InjectableBaseWebActivity;


# instance fields
.field public n0:Lha/u;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final P()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->P()V

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->m0:Z

    if-nez v0, :cond_2f

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "PpsAdActivity"

    const-string v1, "script loaded, injectContent."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/PpsAdActivity;->i()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->l0:Z

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    if-eqz v0, :cond_2f

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->m0:Z

    new-instance v0, Lcom/google/android/gms/common/api/internal/o0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/common/api/internal/o0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_2f
    return-void
.end method

.method public final Q()Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "adinfo"

    return-object v0

    :cond_d
    const-string v0, "adinfoOversea"

    return-object v0
.end method

.method public final d()I
    .registers 2

    const v0, 0x7f1303b2

    return v0
.end method

.method public final d(Lcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 4

    new-instance v0, Lha/c0;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, Lha/c0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d017d

    return v0
.end method

.method public final i()Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 10

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/InjectableBaseWebActivity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "PpsAdActivity"

    const-string v0, "onCreate."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_34

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    if-eqz p1, :cond_22

    invoke-virtual {p1}, Landroid/app/ActionBar;->hide()V

    :cond_22
    const p1, 0x7f0a139d

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v1, 0x7f1303b2

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_34
    new-instance p1, Lha/u;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p1, Lha/u;->a:Landroid/content/Context;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;-><init>()V

    iput-object v2, p1, Lha/u;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kd;

    move-result-object v1

    iput-object v1, p1, Lha/u;->c:Lcom/huawei/openalliance/ad/ppskit/kd;

    iput-object p1, p0, Lcom/huawei/opendevice/open/PpsAdActivity;->n0:Lha/u;

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/PpsAdActivity;->i()Z

    move-result p1

    if-eqz p1, :cond_ef

    iget-object p1, p0, Lcom/huawei/opendevice/open/PpsAdActivity;->n0:Lha/u;

    iget-object v1, p1, Lha/u;->a:Landroid/content/Context;

    iget-object v2, p1, Lha/u;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;

    const-string v3, "request oaid portrait."

    const-string v4, "OaidPortraitRequester"

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_61
    const-string v3, "init oaid info."

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget v3, Lha/q;->a:I

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lha/q;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v3

    if-eqz v3, :cond_86

    iget-object v5, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->b(Ljava/lang/String;)V

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_80
    .catch Lha/r; {:try_start_61 .. :try_end_80} :catch_81

    goto :goto_86

    :catch_81
    const-string v3, "load oaid fail"

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_86
    :goto_86
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_a8

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a8
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b6

    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b6
    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v0

    const/4 v5, 0x1

    aput-object v3, v7, v5

    const-string v3, "init language info, language: %s, country: %s."

    invoke-static {v4, v3, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->c(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v0

    const-string v0, "init network info, netType: %s"

    invoke-static {v4, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;->a(Ljava/lang/Integer;)V

    const-string v0, "init access token."

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lha/t;

    invoke-direct {v0, p1}, Lha/t;-><init>(Lha/u;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_ef
    return-void
.end method

###### Class com.huawei.opendevice.open.PpsAdActivity.a (com.huawei.opendevice.open.PpsAdActivity$a)
.class public final Lcom/huawei/opendevice/open/PpsAdActivity$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

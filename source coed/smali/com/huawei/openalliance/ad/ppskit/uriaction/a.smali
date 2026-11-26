###### Class com.huawei.openalliance.ad.ppskit.uriaction.a (com.huawei.openalliance.ad.ppskit.uriaction.a)
.class public Lcom/huawei/openalliance/ad/ppskit/uriaction/a;
.super Lcom/huawei/openalliance/ad/ppskit/xe;


# static fields
.field private static final a:Ljava/lang/String; = "AppAction"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xe;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method private a(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_15

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "hwpps"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_15

    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_15
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aE()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/f;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/local/f;

    move-result-object v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->L()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_39

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/f;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/local/f;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/f;->a(Ljava/lang/String;)V

    :cond_39
    return-void
.end method

.method private e()V
    .registers 7

    const-string v0, "AppAction"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object v1

    if-eqz v1, :cond_21

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-eqz v1, :cond_21

    const/4 v1, 0x2

    goto :goto_22

    :catch_1f
    move-exception v1

    goto :goto_34

    :cond_21
    const/4 v1, 0x1

    :goto_22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v5, "intentFail"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3, v4, v5, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    :try_end_33
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_33} :catch_3a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_33} :catch_1f

    return-void

    :goto_34
    const-string v2, "recordOpenFailEvent "

    invoke-static {v1, v2, v0}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3f

    :catch_3a
    const-string v1, "recordOpenFailEvent IllegalStateException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3f
    return-void
.end method


# virtual methods
.method public a()Z
    .registers 8

    const-string v0, "handle app action"

    const-string v1, "AppAction"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_12

    move-object v3, v2

    goto :goto_16

    :cond_12
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    :goto_16
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_66

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    instance-of v4, v4, Landroid/app/Activity;

    if-nez v4, :cond_2f

    const/high16 v4, 0x10000000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_2f
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/uriaction/a;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/uriaction/a;->a(Landroid/content/Intent;Ljava/lang/String;)V

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v4, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string v3, "app"

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/i;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v5, "intentSuccess"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v0, v4, v5, v6, v2}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_65
    return v3

    :cond_66
    const-string v0, "cannot find target activity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6b
    .catch Landroid/content/ActivityNotFoundException; {:try_start_7 .. :try_end_6b} :catch_72
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_6b} :catch_6c

    goto :goto_75

    :catch_6c
    const-string v0, "handle intent url fail"

    :goto_6e
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_75

    :catch_72
    const-string v0, "activity not exist"

    goto :goto_6e

    :goto_75
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    if-eqz v0, :cond_7c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/a;->e()V

    :cond_7c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0
.end method

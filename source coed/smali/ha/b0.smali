###### Class ha.b0 (ha.b0)
.class public final Lha/b0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/BaseWebActivity;

.field public final synthetic b:Z

.field public final synthetic c:Lcom/huawei/opendevice/open/BaseWebActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/BaseWebActivity;ZLcom/huawei/opendevice/open/BaseWebActivity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/b0;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    iput-boolean p2, p0, Lha/b0;->b:Z

    iput-object p3, p0, Lha/b0;->c:Lcom/huawei/opendevice/open/BaseWebActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lha/b0;->a:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p0, Lha/b0;->b:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    const/4 v2, 0x1

    aput-object v4, v5, v2

    const-string v2, "PrivacyUrlUtil"

    const-string v4, "config privacy statement url, isChina: %s, isInHms: %s."

    invoke-static {v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lag/h0;->c(Lcom/huawei/opendevice/open/BaseWebActivity;Z)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->a(Ljava/lang/String;)Lha/z;

    move-result-object v5

    const-string v6, "20230720"

    if-eqz v1, :cond_39

    if-nez v3, :cond_39

    const-string v1, "privacyThirdCN"

    iput-object v1, v5, Lha/z;->a:Ljava/lang/String;

    const-string v1, "hiad_privacyThirdPath"

    goto :goto_42

    :cond_39
    if-eqz v1, :cond_3e

    const-string v1, "hiad_privacyPath"

    goto :goto_42

    :cond_3e
    const-string v1, "hiad_privacyOverseaPath"

    const-string v6, "20221229"

    :goto_42
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lag/h0;->b:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_65

    const-string v3, "hiad_privacyServer_host"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lag/h0;->b:Ljava/lang/String;

    :cond_65
    sget-object v3, Lag/h0;->b:Ljava/lang/String;

    invoke-static {v3, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v4}, Lag/h0;->b(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7b

    const-string v1, "grs url return null or empty, use local defalut url."

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7f

    :cond_7b
    invoke-static {v4, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_7f
    invoke-static {v0, v5, v6}, Lag/h0;->e(Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;Ljava/lang/String;)V

    invoke-static {v3, v5}, Lag/h0;->d(Ljava/lang/String;Lha/z;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lha/b0;->c:Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0, v1, v5}, Lag/h0;->f(Ljava/lang/String;Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;)V

    return-void
.end method

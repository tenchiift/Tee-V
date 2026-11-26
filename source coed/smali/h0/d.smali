###### Class h0.d (h0.d)
.class public final Lh0/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lh0/d;->a:I

    iput-object p2, p0, Lh0/d;->b:Ljava/lang/Object;

    iput-object p3, p0, Lh0/d;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget v0, p0, Lh0/d;->a:I

    iget-object v1, p0, Lh0/d;->c:Ljava/lang/Object;

    iget-object v2, p0, Lh0/d;->b:Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_b6

    check-cast v2, Lcom/huawei/opendevice/open/WhyThisAdStatementActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v5, v4, v3

    const-string v3, "PrivacyUrlUtil"

    const-string v5, "config whyThisAdStatement url, isChina: %s"

    invoke-static {v3, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v2, v0}, Lag/h0;->c(Lcom/huawei/opendevice/open/BaseWebActivity;Z)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->a(Ljava/lang/String;)Lha/z;

    move-result-object v5

    const-string v6, "haid_third_ad_info"

    invoke-static {v2, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v0, :cond_3b

    const-string v0, "country=CN"

    :goto_36
    invoke-static {v6, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3e

    :cond_3b
    const-string v0, "country=OVERSEA"

    goto :goto_36

    :goto_3e
    invoke-static {v2, v4}, Lag/h0;->h(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v4}, Lag/h0;->k(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_56

    const-string v0, "configWhyThisAdStatementUrl grs url return null or empty, use local defalut url."

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5a

    :cond_56
    invoke-static {v4, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_5a
    const-string v0, "20221229"

    invoke-static {v2, v5, v0}, Lag/h0;->e(Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;Ljava/lang/String;)V

    invoke-static {v6, v5}, Lag/h0;->d(Ljava/lang/String;Lha/z;)Ljava/lang/String;

    move-result-object v0

    check-cast v1, Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0, v1, v5}, Lag/h0;->f(Ljava/lang/String;Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;)V

    return-void

    :pswitch_69
    :try_start_69
    sget-object v0, Lh0/e;->d:Ljava/lang/reflect/Method;

    const/4 v5, 0x2

    if-eqz v0, :cond_83

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v1, v6, v3

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v6, v4

    const-string v1, "AppCompat recreation"

    aput-object v1, v6, v5

    invoke-virtual {v0, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b5

    :catchall_7f
    move-exception v0

    goto :goto_91

    :catch_81
    move-exception v0

    goto :goto_99

    :cond_83
    sget-object v0, Lh0/e;->e:Ljava/lang/reflect/Method;

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v3

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v5, v4

    invoke-virtual {v0, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_90
    .catch Ljava/lang/RuntimeException; {:try_start_69 .. :try_end_90} :catch_81
    .catchall {:try_start_69 .. :try_end_90} :catchall_7f

    goto :goto_b5

    :goto_91
    const-string v1, "ActivityRecreator"

    const-string v2, "Exception while invoking performStopActivity"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_b5

    :goto_99
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/lang/RuntimeException;

    if-ne v1, v2, :cond_b5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_b5

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Unable to stop"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b4

    goto :goto_b5

    :cond_b4
    throw v0

    :cond_b5
    :goto_b5
    return-void

    :pswitch_data_b6
    .packed-switch 0x0
        :pswitch_69
    .end packed-switch
.end method

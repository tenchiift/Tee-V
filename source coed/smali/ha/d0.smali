###### Class ha.d0 (ha.d0)
.class public final Lha/d0;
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

    iput p1, p0, Lha/d0;->a:I

    iput-object p2, p0, Lha/d0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lha/d0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget v0, p0, Lha/d0;->a:I

    iget-object v1, p0, Lha/d0;->c:Ljava/lang/Object;

    iget-object v2, p0, Lha/d0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_7a

    check-cast v2, Ll0/f$a;

    check-cast v1, Landroid/graphics/Typeface;

    iget-object v0, v2, Ll0/f$a;->a:Lk0/h$d;

    if-eqz v0, :cond_14

    invoke-virtual {v0, v1}, Lk0/h$d;->c(Landroid/graphics/Typeface;)V

    :cond_14
    return-void

    :pswitch_15
    check-cast v2, Lcom/huawei/opendevice/open/AboutOaidActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "PrivacyUrlUtil"

    const-string v5, "config aboutOaid url, isChina: %s"

    invoke-static {v3, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v2, v0}, Lag/h0;->c(Lcom/huawei/opendevice/open/BaseWebActivity;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->a(Ljava/lang/String;)Lha/z;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "hiad_oaidPath"

    invoke-static {v2, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "COMMON"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v0}, Lag/h0;->h(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v0}, Lag/h0;->k(Lcom/huawei/opendevice/open/BaseWebActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_67

    const-string v0, "configAboutOaidUrl grs url return null or empty, use local defalut url."

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6b

    :cond_67
    invoke-static {v0, v5}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_6b
    const-string v0, "20201031"

    invoke-static {v2, v4, v0}, Lag/h0;->e(Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;Ljava/lang/String;)V

    invoke-static {v6, v4}, Lag/h0;->i(Ljava/lang/String;Lha/z;)Ljava/lang/String;

    move-result-object v0

    check-cast v1, Lcom/huawei/opendevice/open/BaseWebActivity;

    invoke-static {v0, v1, v4}, Lag/h0;->f(Ljava/lang/String;Lcom/huawei/opendevice/open/BaseWebActivity;Lha/z;)V

    return-void

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_15
    .end packed-switch
.end method

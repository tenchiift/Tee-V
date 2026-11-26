###### Class com.huawei.openalliance.ad.ppskit.msgnotify.c (com.huawei.openalliance.ad.ppskit.msgnotify.c)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "UiMessageNotifyManager"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "msg_name"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msg_action"

    const-string v1, "msg_unregister"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object p0

    const-string p1, "message_notify_handler"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_1f
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_1f} :catch_20

    return-void

    :catch_20
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "unregisterAllNotify "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "UiMessageNotifyManager"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V
    .registers 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "msg_name"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "msg_action"

    const-string v1, "msg_register"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object p0

    const-string p1, "message_notify_handler"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c$1;

    invoke-direct {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V

    const-class p2, Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_25
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_25} :catch_26

    return-void

    :catch_26
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "registerNotify "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "UiMessageNotifyManager"

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 4

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/a;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_14

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object p0

    const-string p2, "message_notify_send"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p1, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    :cond_14
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.msgnotify.c.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.msgnotify.c$1)
.class final Lcom/huawei/openalliance/ad/ppskit/msgnotify/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;

    if-eqz p1, :cond_25

    if-eqz p2, :cond_25

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_25

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/a;->a(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_25

    const-string p2, "msg_name"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;

    invoke-interface {v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;->a(Ljava/lang/String;Landroid/content/Intent;)V

    :cond_25
    return-void
.end method

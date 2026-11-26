###### Class com.huawei.openalliance.ad.ppskit.cl (com.huawei.openalliance.ad.ppskit.cl)
.class public Lcom/huawei/openalliance/ad/ppskit/cl;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "message_notify_handler"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 7

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "msg_name"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "msg_action"

    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p4, "msg_register"

    invoke-static {p1, p4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_28

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object p1

    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/cl$a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-direct {p4, p0, p2, v0, p5}, Lcom/huawei/openalliance/ad/ppskit/cl$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/cl;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V

    invoke-virtual {p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V

    return-void

    :cond_28
    const-string p4, "msg_unregister"

    invoke-static {p1, p4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_37

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->unregisterAll(Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.cl.a (com.huawei.openalliance.ad.ppskit.cl$a)
.class Lcom/huawei/openalliance/ad/ppskit/cl$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/cl;

.field private b:Lcom/huawei/android/hms/ppskit/d;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/cl;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/cl$a;->a:Lcom/huawei/openalliance/ad/ppskit/cl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/cl$a;->b:Lcom/huawei/android/hms/ppskit/d;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/cl$a;->c:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/cl$a;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/cl$a;->c:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/a;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_15

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/cl$a;->b:Lcom/huawei/android/hms/ppskit/d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/cl$a;->d:Ljava/lang/String;

    const/16 v1, 0xc8

    invoke-static {p2, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    :cond_15
    return-void
.end method

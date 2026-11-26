###### Class com.huawei.openalliance.ad.ppskit.ga (com.huawei.openalliance.ad.ppskit.ga)
.class public Lcom/huawei/openalliance/ad/ppskit/ga;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "AppNotificationExceptionCmd"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "AppNotificationExceptionCmd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 16

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "exception_id"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v1, "content_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "package_name"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "sdk_version"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "action"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2a

    move-object p2, v2

    :cond_2a
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_31

    move-object p3, v3

    :cond_31
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, " param is invalid"

    const/16 v5, 0x1f4

    if-nez v2, :cond_7e

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_42

    goto :goto_7e

    :cond_42
    const/4 v2, 0x1

    new-array v6, v2, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object p2, v6, v7

    const-string v8, "AppNotificationExceptionCmd"

    const-string v9, " callerPkgName=%s"

    invoke-static {v8, v9, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v6, v2, [Ljava/lang/Object;

    aput-object p3, v6, v7

    const-string v9, " callerSdkVersion=%s"

    invoke-static {v8, v9, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v1, v6, v7

    const-string v9, " contentId=%s"

    invoke-static {v8, v9, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v6, v2, [Ljava/lang/Object;

    aput-object p4, v6, v7

    const-string v9, " eventId=%s"

    invoke-static {v8, v9, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v4, v2, v7

    const-string v6, " action=%s"

    invoke-static {v8, v6, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-nez v0, :cond_84

    const-string p1, " content id is invalid"

    invoke-static {v8, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7e
    :goto_7e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {p5, p1, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_84
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    const-string p1, "70"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_97

    invoke-virtual {v1, p2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/aw;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    :cond_97
    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method

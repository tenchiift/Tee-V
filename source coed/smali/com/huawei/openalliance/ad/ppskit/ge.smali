###### Class com.huawei.openalliance.ad.ppskit.ge (com.huawei.openalliance.ad.ppskit.ge)
.class public Lcom/huawei/openalliance/ad/ppskit/ge;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "downSourceFetcher"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ge;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/ge;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 9

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "content_id"

    invoke-virtual {p3, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    const-string v0, "content"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "slotid"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_31

    invoke-static {p1, p2, p4, p3}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-eqz p2, :cond_31

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_31
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_67

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-direct {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->n()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_54

    const-string p3, "normal"

    goto :goto_58

    :cond_54
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->n()Ljava/lang/String;

    move-result-object p3

    :goto_58
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ge$1;

    invoke-direct {v0, p0, p5, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ge$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ge;Lcom/huawei/android/hms/ppskit/d;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p4, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    :cond_67
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ge.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ge$1)
.class Lcom/huawei/openalliance/ad/ppskit/ge$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/android/hms/ppskit/d;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/ge;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ge;Lcom/huawei/android/hms/ppskit/d;Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->d:Lcom/huawei/openalliance/ad/ppskit/ge;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->a:Lcom/huawei/android/hms/ppskit/d;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->b:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->d:Lcom/huawei/openalliance/ad/ppskit/ge;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ge;->a(Lcom/huawei/openalliance/ad/ppskit/ge;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->c:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ge$1;->d:Lcom/huawei/openalliance/ad/ppskit/ge;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ge;->b(Lcom/huawei/openalliance/ad/ppskit/ge;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xc8

    invoke-static {v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

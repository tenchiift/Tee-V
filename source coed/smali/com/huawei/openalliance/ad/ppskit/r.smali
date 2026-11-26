###### Class com.huawei.openalliance.ad.ppskit.r (com.huawei.openalliance.ad.ppskit.r)
.class public Lcom/huawei/openalliance/ad/ppskit/r;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 11

    const-string v0, "templateId"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "slotid"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "apiVer"

    const/4 v1, -0x1

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p0

    if-nez v0, :cond_f

    invoke-virtual {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    return-object p0

    :cond_f
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 7

    const/4 v0, 0x3

    if-ne v0, p5, :cond_c

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    return-object p0

    :cond_c
    invoke-static {p0, p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-eqz p2, :cond_4e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/p;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/p;

    move-result-object p3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, p1, p4, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    move-result-object p1

    if-nez p1, :cond_1e

    const/4 p0, 0x0

    return-object p0

    :cond_1e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->d()Ljava/util/List;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l(Ljava/util/List;)V

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->e()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->g()Ljava/util/List;

    move-result-object p1

    invoke-direct {p3, p4, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;)V

    if-eqz p5, :cond_4e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ko;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->Q(Ljava/lang/String;)V

    :cond_4e
    return-object p2
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 12

    const-string v0, "apiVer"

    const/4 v1, -0x1

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const-string v0, "templateId"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "slotid"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    return-object p0
.end method

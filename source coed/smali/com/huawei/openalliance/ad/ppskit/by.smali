###### Class com.huawei.openalliance.ad.ppskit.by (com.huawei.openalliance.ad.ppskit.by)
.class public Lcom/huawei/openalliance/ad/ppskit/by;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdDelContentById"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "delContentById"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object v0

    const-string v5, "delete content from sdk"

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-static {p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-nez p2, :cond_e

    const-string p1, "CmdDelContentById"

    const-string p2, "fail to delete content, content is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_1b

    invoke-static {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1b
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p2

    const-string v0, "delete content from sdk"

    invoke-virtual {p1, p3, p4, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 13

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const/4 p5, 0x0

    aput-object p2, p3, p5

    const/4 p5, 0x1

    aput-object p4, p3, p5

    const-string p5, "CmdDelContentById"

    const-string v0, "CmdDelContentById, callerPkgName: %s, contentId: %s"

    invoke-static {p5, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_54

    const/4 p3, 0x0

    :try_start_17
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "content_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "templateId"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_28
    .catchall {:try_start_17 .. :try_end_28} :catchall_3b

    :try_start_28
    const-string v3, "slotid"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v3, "apiVer"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p4
    :try_end_34
    .catchall {:try_start_28 .. :try_end_34} :catchall_38

    move-object v6, p3

    move-object v4, v1

    move-object v5, v2

    goto :goto_46

    :catchall_38
    move-object v0, p3

    move-object p3, v2

    goto :goto_3c

    :catchall_3b
    move-object v0, p3

    :goto_3c
    const-string v1, "not json"

    invoke-static {p5, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p5, -0x1

    move-object v5, p3

    move-object v4, p4

    move-object v6, v0

    const/4 p4, -0x1

    :goto_46
    const/4 p3, 0x3

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    if-ne p3, p4, :cond_50

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/by;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_55

    :cond_50
    invoke-direct {p0, v2, v3, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/by;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_55

    :cond_54
    move-object v1, p0

    :goto_55
    return-void
.end method

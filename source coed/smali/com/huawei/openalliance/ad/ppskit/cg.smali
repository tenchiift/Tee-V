###### Class com.huawei.openalliance.ad.ppskit.cg (com.huawei.openalliance.ad.ppskit.cg)
.class public Lcom/huawei/openalliance/ad/ppskit/cg;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdHandleUriAction"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "handleUriAction"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 11

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "content_id"

    invoke-virtual {v0, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "click_action_type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    const-string p3, "CmdHandleUriAction"

    const/4 v2, 0x0

    if-nez p2, :cond_26

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_25

    const-string p1, "content record is empty"

    invoke-static {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    return v2

    :cond_26
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_28
    const-string v5, "param_content_ext"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-class v5, Ljava/util/Map;

    new-array v6, v2, [Ljava/lang/Class;

    invoke-static {v0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_68

    :try_start_3c
    const-string v4, "custom_data_key"

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "user_id_key"

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "show_id_ext"

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {p2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->J(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->K(Ljava/lang/String;)V

    invoke-virtual {p2, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_6e

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Z)V
    :try_end_66
    .catchall {:try_start_3c .. :try_end_66} :catchall_67

    goto :goto_6e

    :catchall_67
    move-object v4, v0

    :catchall_68
    const-string v0, "param content ext is null, or rewardVerifyConfig is null"

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v4

    :cond_6e
    :goto_6e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/xe;

    move-result-object p1

    if-eqz p1, :cond_82

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Z)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xe;->a()Z

    move-result p1

    if-eqz p1, :cond_82

    return v3

    :cond_82
    return v2
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-direct {p0, p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/cg;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 6

    invoke-direct {p0, p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/cg;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void

    :cond_a
    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method

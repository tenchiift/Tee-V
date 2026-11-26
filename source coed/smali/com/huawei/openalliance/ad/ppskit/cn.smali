###### Class com.huawei.openalliance.ad.ppskit.cn (com.huawei.openalliance.ad.ppskit.cn)
.class public Lcom/huawei/openalliance/ad/ppskit/cn;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdQueryActivity"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "openAppMainPage"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string p3, "CmdQueryActivity"

    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "content_id"

    invoke-virtual {v1, p4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, p2, p4, v1}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-nez p2, :cond_27

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_22

    const-string p1, "content record is empty"

    invoke-static {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_3c

    :cond_22
    :goto_22
    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_27
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p2

    if-nez p2, :cond_2f

    const/4 p2, 0x0

    goto :goto_33

    :cond_2f
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p2

    :goto_33
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->k(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1
    :try_end_3b
    .catchall {:try_start_3 .. :try_end_3b} :catchall_20

    return-object p1

    :goto_3c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "openApp err, "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

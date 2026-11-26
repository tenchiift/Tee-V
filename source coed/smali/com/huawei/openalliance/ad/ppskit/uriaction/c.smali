###### Class com.huawei.openalliance.ad.ppskit.uriaction.c (com.huawei.openalliance.ad.ppskit.uriaction.c)
.class public Lcom/huawei/openalliance/ad/ppskit/uriaction/c;
.super Lcom/huawei/openalliance/ad/ppskit/xe;


# static fields
.field private static final a:Ljava/lang/String; = "AppEnterAction"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xe;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 5

    const-string v0, "AppEnterAction"

    const-string v1, "handle app enter action"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->k(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    if-eqz v0, :cond_39

    const-string v0, "app"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)V

    :cond_38
    return v1

    :cond_39
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0
.end method

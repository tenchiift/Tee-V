###### Class com.huawei.openalliance.ad.ppskit.uriaction.g (com.huawei.openalliance.ad.ppskit.uriaction.g)
.class public Lcom/huawei/openalliance/ad/ppskit/uriaction/g;
.super Lcom/huawei/openalliance/ad/ppskit/xe;


# static fields
.field private static final a:Ljava/lang/String; = "HarmonyAppAction"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xe;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 10

    const-string v0, "HarmonyAppAction"

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :try_start_7
    const-string v3, "handle harmony app action"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v3

    if-eqz v3, :cond_74

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_74

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v5, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/String;)Z

    move-result v3
    :try_end_28
    .catchall {:try_start_7 .. :try_end_28} :catchall_3b

    const-string v5, "harmonyApp"

    if-eqz v3, :cond_41

    :try_start_2c
    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    if-eqz v3, :cond_3d

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v6, "intentSuccess"

    const/4 v7, 0x0

    invoke-static {v3, v4, v6, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    goto :goto_3d

    :catchall_3b
    move-exception v2

    goto :goto_7a

    :cond_3d
    :goto_3d
    invoke-virtual {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Ljava/lang/String;)V

    return v1

    :cond_41
    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    if-eqz v3, :cond_5d

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4f

    const/4 v3, 0x2

    goto :goto_50

    :cond_4f
    const/4 v3, 0x1

    :goto_50
    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v8, "intentFail"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v6, v7, v8, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_5d
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8c

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    if-eqz v3, :cond_70

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v3, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)V

    :cond_70
    invoke-virtual {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Ljava/lang/String;)V

    return v1

    :cond_74
    const-string v2, "parameters occur error"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_79
    .catchall {:try_start_2c .. :try_end_79} :catchall_3b

    goto :goto_8c

    :goto_7a
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "handle uri exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_8c
    :goto_8c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0
.end method

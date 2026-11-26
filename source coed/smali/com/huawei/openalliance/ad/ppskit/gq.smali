###### Class com.huawei.openalliance.ad.ppskit.gq (com.huawei.openalliance.ad.ppskit.gq)
.class public Lcom/huawei/openalliance/ad/ppskit/gq;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "SyncAgProtocolStatusCmd"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "syncAgProtocolStatus"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 17

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/gq$1;

    move-object v1, p0

    move-object v5, p1

    move-object v4, p2

    move-object v2, p3

    move-object v6, p4

    move v8, p5

    move-object v3, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/gq$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/gq;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "ag_protocol_status"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string p4, "download_app_package"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string p4, "ag_action_name"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p4, v0, v1

    const-string p4, "SyncAgProtocolStatusCmd"

    const-string v1, "SyncAgProtocolStatusCmd protocolStatus: %s"

    invoke-static {p4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object p4

    invoke-virtual {p4, v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object v3

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/gq;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object p1

    invoke-virtual {p1, v8, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Ljava/lang/String;ILjava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.gq.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.gq$1)
.class Lcom/huawei/openalliance/ad/ppskit/gq$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

.field final synthetic d:Landroid/content/Context;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:I

.field final synthetic h:Lcom/huawei/openalliance/ad/ppskit/gq;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/gq;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->h:Lcom/huawei/openalliance/ad/ppskit/gq;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->d:Landroid/content/Context;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->e:Ljava/lang/String;

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->f:Ljava/lang/String;

    iput p8, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    const/4 v3, 0x0

    if-eqz v2, :cond_31

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ve;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v3

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->o()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->T()Ljava/lang/String;

    move-result-object v4

    move-object v12, v2

    move-object v8, v3

    move-object v13, v4

    :goto_2e
    move-object v6, v0

    move-object v7, v1

    goto :goto_35

    :cond_31
    move-object v8, v3

    move-object v12, v8

    move-object v13, v12

    goto :goto_2e

    :goto_35
    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->d:Landroid/content/Context;

    invoke-direct {v5, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->e:Ljava/lang/String;

    invoke-virtual {v5, v0}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    iget-object v9, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->f:Ljava/lang/String;

    iget v10, p0, Lcom/huawei/openalliance/ad/ppskit/gq$1;->g:I

    const-string v11, "syncAgStatus"

    invoke-virtual/range {v5 .. v13}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

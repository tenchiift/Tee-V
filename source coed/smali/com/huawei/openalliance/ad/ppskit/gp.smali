###### Class com.huawei.openalliance.ad.ppskit.gp (com.huawei.openalliance.ad.ppskit.gp)
.class public Lcom/huawei/openalliance/ad/ppskit/gp;
.super Lcom/huawei/openalliance/ad/ppskit/gb;


# static fields
.field private static final b:Ljava/lang/String; = "StartDownloadCmd"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "startDownloadApp"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gb;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/gp;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    return-object p0
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V
    .registers 6

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->a(Ljava/lang/Integer;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->p()Z

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Z)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->l()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(I)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->X()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->c(Ljava/lang/Integer;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->k(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->U()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->j(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->a(Ljava/lang/Integer;)V

    invoke-virtual {p0, p1, p4}, Lcom/huawei/openalliance/ad/ppskit/gb;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3e

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ag()Z

    move-result p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->g(Z)V

    :cond_3e
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v6, p5

    new-instance v3, Lorg/json/JSONObject;

    move-object/from16 v4, p4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "content"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "unique_id"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    new-array v7, v5, [Ljava/lang/Class;

    const-class v8, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-static {v4, v8, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v8

    const/4 v9, 0x1

    const-string v10, "StartDownloadCmd"

    if-eqz v8, :cond_5f

    new-array v8, v9, [Ljava/lang/Object;

    aput-object v4, v8, v5

    const-string v11, "content 1: %s"

    invoke-static {v10, v11, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v8, v9, [Ljava/lang/Object;

    aput-object v2, v8, v5

    const-string v11, "callerPkgName: %s"

    invoke-static {v10, v11, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object v8

    new-array v11, v9, [Ljava/lang/Object;

    aput-object v8, v11, v5

    const-string v8, "task.callerPkgName: %s"

    invoke-static {v10, v8, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ag()Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    new-array v11, v9, [Ljava/lang/Object;

    aput-object v8, v11, v5

    const-string v8, "task.isInHmsTaskStack: %s"

    invoke-static {v10, v8, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5f
    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ag()Z

    move-result v8

    if-eqz v8, :cond_6a

    const-string v8, "hms task"

    invoke-static {v10, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6a
    invoke-virtual {v0, v1, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/gb;->b(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ad()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_7d

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ad()Ljava/lang/String;

    move-result-object v11

    goto :goto_7f

    :cond_7d
    move-object/from16 v11, p3

    :goto_7f
    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->A()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->p()Z

    move-result v13

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const/4 v14, 0x4

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v11, v14, v5

    aput-object v8, v14, v9

    const/4 v15, 0x2

    aput-object v12, v14, v15

    const/4 v12, 0x3

    aput-object v13, v14, v12

    const-string v12, "callerSdkVersion=: %s, caller= %s, contentId= %s, data=%s"

    invoke-static {v10, v12, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v8, v7}, Lcom/huawei/openalliance/ad/ppskit/gb;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v12

    new-instance v13, Lcom/huawei/openalliance/ad/ppskit/fz;

    invoke-direct {v13, v8}, Lcom/huawei/openalliance/ad/ppskit/fz;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p2}, Lcom/huawei/openalliance/ad/ppskit/gb;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_bf

    invoke-interface {v13, v1, v7, v12}, Lcom/huawei/openalliance/ad/ppskit/gj;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v13

    if-nez v13, :cond_bf

    new-array v1, v9, [Ljava/lang/Object;

    aput-object v8, v1, v5

    const-string v2, "StartDownloadCmd has no api Permission %s"

    invoke-static {v10, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;)V

    return-void

    :cond_bf
    const/4 v5, 0x0

    if-eqz v12, :cond_d5

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ae()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->aj()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v13

    goto :goto_db

    :cond_d5
    const-string v13, "contentRecord is empty"

    invoke-static {v10, v13}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v13, v5

    :goto_db
    if-nez v13, :cond_eb

    const-string v1, "appInfo is empty"

    invoke-static {v10, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    const/4 v2, -0x4

    const-string v3, ""

    invoke-static {v6, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_eb
    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->U()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->D(Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->s(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v14

    if-nez v14, :cond_118

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->a(Ljava/lang/Integer;)Z

    move-result v14

    if-eqz v14, :cond_118

    const-string v2, "execute agd download in hms"

    invoke-static {v10, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/gp$1;

    invoke-direct {v5, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/gp$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/gp;Lcom/huawei/android/hms/ppskit/d;)V

    const-class v6, Ljava/lang/String;

    move-object v2, v4

    move-object v4, v3

    move-object v3, v12

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/download/app/l;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void

    :cond_118
    move-object v3, v12

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v4

    invoke-virtual {v4, v13}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object v4

    if-nez v4, :cond_17c

    if-eqz v3, :cond_135

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v4

    invoke-static {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v5, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v5, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_135
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;-><init>()V

    invoke-virtual {v4, v9}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Z)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object v4

    invoke-virtual {v4, v13}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Lcom/huawei/openalliance/ad/ppskit/ve;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object v4

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v5

    invoke-virtual {v5, v13}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->d(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object v4

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v5

    invoke-virtual {v5, v13}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->e(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->f()Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object v4

    if-eqz v4, :cond_167

    invoke-direct {v0, v1, v4, v7, v2}, Lcom/huawei/openalliance/ad/ppskit/gp;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    :cond_167
    move-object v5, v3

    move-object v2, v8

    move-object v3, v11

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/gb;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->W()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->b(Ljava/lang/Integer;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z

    goto :goto_194

    :cond_17c
    move-object v5, v3

    move-object v3, v8

    invoke-direct {v0, v1, v4, v7, v2}, Lcom/huawei/openalliance/ad/ppskit/gp;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    move-object v2, v3

    move-object v3, v11

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/gb;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->W()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->b(Ljava/lang/Integer;)V

    invoke-static/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v1

    invoke-virtual {v1, v4, v9}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)Z

    :goto_194
    invoke-virtual {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.gp.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.gp$1)
.class Lcom/huawei/openalliance/ad/ppskit/gp$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/android/hms/ppskit/d;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/gp;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/gp;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/gp$1;->b:Lcom/huawei/openalliance/ad/ppskit/gp;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/gp$1;->a:Lcom/huawei/android/hms/ppskit/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 5

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "StartDownloadCmd"

    const-string v1, "start download on remote callback result: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/gp$1;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/gp$1;->b:Lcom/huawei/openalliance/ad/ppskit/gp;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/gp;->a(Lcom/huawei/openalliance/ad/ppskit/gp;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p2

    const-string v1, ""

    invoke-static {p1, v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

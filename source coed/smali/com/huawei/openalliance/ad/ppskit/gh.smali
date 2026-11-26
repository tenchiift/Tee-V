###### Class com.huawei.openalliance.ad.ppskit.gh (com.huawei.openalliance.ad.ppskit.gh)
.class public Lcom/huawei/openalliance/ad/ppskit/gh;
.super Lcom/huawei/openalliance/ad/ppskit/gb;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReserveDownload"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reserveDownloadApp"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gb;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 12

    const-string v0, "paramFromServer"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "monitor"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "contentRecord"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v2, "CmdReserveDownload"

    if-nez p4, :cond_1d

    const-string p1, "appDownloadTask is null"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_1d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_4c

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v3, v6, v5

    const-string v3, " paramJsonObjString content=%s"

    invoke-static {v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v3, v6, v5

    const-string v3, " thirdMonitors content=%s"

    invoke-static {v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v3, v6, v5

    const-string v3, " adContent content=%s"

    invoke-static {v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4c
    const-class v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-array v3, v5, [Ljava/lang/Class;

    invoke-static {p3, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->B(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->k(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_76

    new-array p1, v4, [Ljava/lang/Class;

    const-class p2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Monitor;

    aput-object p2, p1, v5

    const-class p2, Ljava/util/List;

    invoke-static {v1, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Ljava/util/List;)V

    :cond_76
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ae()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    return-object p3
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Z)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object v0

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Lcom/huawei/openalliance/ad/ppskit/ve;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object p4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->d(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object p4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->e(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask$a;->f()Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object p1

    if-nez p1, :cond_32

    const/4 p1, 0x0

    return-object p1

    :cond_32
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->a(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->p()Z

    move-result p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Z)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->l()I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->X()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->c(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->k(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->U()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->j(Ljava/lang/String;)V

    return-object p1
.end method

.method private a(Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;
    .registers 5

    if-eqz p1, :cond_1c

    if-eqz p2, :cond_1c

    if-nez p3, :cond_7

    goto :goto_1c

    :cond_7
    const-string v0, "unique_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->U()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->D(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->s(Ljava/lang/String;)V

    return-object p3

    :cond_1c
    :goto_1c
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/ti;
    .registers 5

    if-eqz p2, :cond_13

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object v0

    :cond_13
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/gh;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    return-object p0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    const-string p3, "CmdReserveDownload"

    const-string v3, " CmdReserveDownload content=%s"

    invoke-static {p3, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v0, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, " callerPkgName=%s"

    invoke-static {p3, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p1, v0, [Ljava/lang/Object;

    aput-object p2, p1, v2

    const-string p2, " callerSdkVersion=%s"

    invoke-static {p3, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    return-void
.end method

.method private c(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 7

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->A()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "CmdReserveDownload"

    const-string v2, " contentId=%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/gb;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 15

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "content"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p2, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/gh;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p4, 0x0

    new-array p4, p4, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-static {v2, v1, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/gb;->b(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p1, v5, p4}, Lcom/huawei/openalliance/ad/ppskit/gh;->c(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-nez p2, :cond_27

    invoke-direct {p0, v5, p3, v0, p4}, Lcom/huawei/openalliance/ad/ppskit/gh;->a(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    :cond_27
    move-object v3, p2

    invoke-direct {p0, v0, p4, v3}, Lcom/huawei/openalliance/ad/ppskit/gh;->a(Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p2

    invoke-direct {p0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/gh;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/ti;

    move-result-object v0

    invoke-direct {p0, p1, p4, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/gh;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/ti;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object v7

    move-object v4, p1

    move-object v6, p3

    move-object v8, v3

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/gb;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    move-object p1, v3

    move-object v1, v4

    move-object v3, v8

    if-eqz v7, :cond_47

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->W()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v7, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->b(Ljava/lang/Integer;)V

    :cond_47
    const-string p3, "CmdReserveDownload"

    if-eqz p2, :cond_7a

    if-eqz v3, :cond_7a

    if-nez v7, :cond_50

    goto :goto_7a

    :cond_50
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p4

    if-nez p4, :cond_6a

    const-string p4, "sdk call remote to reserve app"

    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getUniqueId()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/gh$a;

    invoke-direct {v5, p0, p5}, Lcom/huawei/openalliance/ad/ppskit/gh$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/gh;Lcom/huawei/android/hms/ppskit/d;)V

    const-class v6, Ljava/lang/String;

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/download/app/l;->b(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void

    :cond_6a
    const-string p2, " reserve app"

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/a;

    move-result-object p2

    invoke-virtual {p2, v7}, Lcom/huawei/openalliance/ad/ppskit/download/app/a;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void

    :cond_7a
    :goto_7a
    const-string p2, " invalid task"

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p1, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    const/4 p3, -0x4

    const-string p4, ""

    invoke-static {p5, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.gh.a (com.huawei.openalliance.ad.ppskit.gh$a)
.class Lcom/huawei/openalliance/ad/ppskit/gh$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/gh;

.field private final b:Lcom/huawei/android/hms/ppskit/d;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/gh;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/gh$a;->a:Lcom/huawei/openalliance/ad/ppskit/gh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/gh$a;->b:Lcom/huawei/android/hms/ppskit/d;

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

    const-string p1, "CmdReserveDownload"

    const-string v1, "start download on remote callback result: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/gh$a;->b:Lcom/huawei/android/hms/ppskit/d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/gh$a;->a:Lcom/huawei/openalliance/ad/ppskit/gh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/gh;->a(Lcom/huawei/openalliance/ad/ppskit/gh;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p2

    const-string v1, ""

    invoke-static {p1, v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.dr (com.huawei.openalliance.ad.ppskit.dr)
.class public Lcom/huawei/openalliance/ad/ppskit/dr;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReportConfirmResult"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reportconfirmresult"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 12

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    const/4 v2, -0x1

    const-string v3, "CmdReportConfirmResult"

    if-eqz v0, :cond_16

    const-string p1, "confirmResult req is empty, please check it!"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {p5, p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_16
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-static {p4, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;

    if-eqz p4, :cond_8c

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_2a

    goto :goto_8c

    :cond_2a
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_7a

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7a

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_70

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->g()Ljava/lang/String;

    move-result-object p1

    :try_start_58
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "fast_app_package"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_67
    .catch Lorg/json/JSONException; {:try_start_58 .. :try_end_67} :catch_6b

    if-nez v1, :cond_70

    move-object p2, p1

    goto :goto_70

    :catch_6b
    const-string p1, "get pkgName failed, params is not valid json"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_70
    :goto_70
    new-array p1, v2, [Ljava/lang/Object;

    aput-object p2, p1, v4

    const-string v1, "fast app set app package name: %s"

    invoke-static {v3, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_83

    :cond_7a
    new-array p1, v2, [Ljava/lang/Object;

    aput-object p2, p1, v4

    const-string v1, "app set app package name: %s"

    invoke-static {v3, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_83
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/dr$1;

    invoke-direct {p1, p0, p5}, Lcom/huawei/openalliance/ad/ppskit/dr$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/dr;Lcom/huawei/android/hms/ppskit/d;)V

    invoke-virtual {v0, p2, p3, p4, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultReq;Lcom/huawei/openalliance/ad/ppskit/vn;)V

    return-void

    :cond_8c
    :goto_8c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {p5, p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.dr.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.dr$1)
.class Lcom/huawei/openalliance/ad/ppskit/dr$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vn;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/android/hms/ppskit/d;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/dr;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/dr;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/dr$1;->b:Lcom/huawei/openalliance/ad/ppskit/dr;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/dr$1;->a:Lcom/huawei/android/hms/ppskit/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultRsp;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultRsp;-><init>()V

    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ConfirmResultRsp;->a(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/dr$1;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/dr$1;->b:Lcom/huawei/openalliance/ad/ppskit/dr;

    iget-object v3, v3, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

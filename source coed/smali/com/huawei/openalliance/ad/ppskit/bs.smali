###### Class com.huawei.openalliance.ad.ppskit.bs (com.huawei.openalliance.ad.ppskit.bs)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/bs;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:I = 0x1f

.field private static final c:I = 0x4

.field private static final d:Ljava/lang/String; = "splashmode"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/bs$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/bs$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/bs;Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 16

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/bs;->c()Ljava/lang/String;

    move-result-object p1

    const-string p2, "adId is empty, please check it!"

    :goto_c
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/bs;->c()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p3, v2, v1

    const-string v3, "callerSdkVersion: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    const-string v0, "\\."

    invoke-virtual {p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x4

    if-ge v2, v3, :cond_36

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/bs;->c()Ljava/lang/String;

    move-result-object p1

    const-string p2, "sdkVersion is wrong, please check it!"

    goto :goto_c

    :cond_36
    const/4 v2, 0x0

    :try_start_37
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "slotid"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "sdk_type"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5
    :try_end_4c
    .catchall {:try_start_37 .. :try_end_4c} :catchall_73

    :try_start_4c
    const-string v6, "uiEngineVer"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_52
    .catchall {:try_start_4c .. :try_end_52} :catchall_6f

    :try_start_52
    const-string v7, "sha256"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_58
    .catchall {:try_start_52 .. :try_end_58} :catchall_6c

    :try_start_58
    const-string v8, "blackIdList"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-class v8, Ljava/util/List;

    new-array v9, v1, [Ljava/lang/Class;

    invoke-static {p1, v3, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;
    :try_end_68
    .catchall {:try_start_58 .. :try_end_68} :catchall_6a

    move-object p4, v4

    goto :goto_78

    :catchall_6a
    nop

    goto :goto_77

    :catchall_6c
    nop

    move-object v7, v2

    goto :goto_77

    :catchall_6f
    nop

    move-object v6, v2

    :goto_71
    move-object v7, v6

    goto :goto_77

    :catchall_73
    nop

    move-object v5, v2

    move-object v6, v5

    goto :goto_71

    :goto_77
    move-object v3, v2

    :goto_78
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/fe;

    invoke-direct {v4, p4, v5, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/fe;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object v5

    invoke-interface {v5, p2, p3, v4}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/fe;)Landroid/util/Pair;

    move-result-object p3

    if-eqz p3, :cond_94

    iget-object v2, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;

    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    goto :goto_95

    :cond_94
    move-object p3, v2

    :goto_95
    const/16 v4, 0xc8

    if-eqz v2, :cond_156

    iget v5, v2, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    if-nez v5, :cond_156

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->i()I

    move-result v5

    if-ne v4, v5, :cond_156

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_156

    invoke-interface {p4, p2, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;Z)V

    new-instance p4, Lorg/json/JSONObject;

    invoke-direct {p4, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 p3, 0x2

    aget-object v0, v0, p3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_d3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->g()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_d3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->g()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_d3

    const-string v0, "splashmode"

    invoke-virtual {p4, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p4

    :cond_d3
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p5, p3, v4, p4}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->J()Ljava/lang/Long;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Ljava/lang/Long;)V

    const-string p4, "normal"

    invoke-static {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p4

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/jw;->J()Ljava/lang/Long;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p4, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;J)V

    const-string p4, "ar"

    invoke-static {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p4

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/jw;->J()Ljava/lang/Long;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p4, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;J)V

    const-string p4, "insre"

    invoke-static {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p4

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/jw;->J()Ljava/lang/Long;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p4, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;J)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/al;->d(Landroid/content/Context;)Z

    move-result p4

    if-nez p4, :cond_138

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->S()Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Ljava/lang/Integer;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->S()Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->R()Ljava/lang/Integer;

    move-result-object p5

    invoke-interface {p3, p5}, Lcom/huawei/openalliance/ad/ppskit/jw;->f(Ljava/lang/Integer;)V

    invoke-interface {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/jw;->e(Ljava/lang/Integer;)V

    invoke-direct {p0, p1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/bs;->a(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_138
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->W()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/jw;->s(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ao()Ljava/util/List;

    move-result-object p4

    invoke-interface {p3, p2, p4, v3}, Lcom/huawei/openalliance/ad/ppskit/ko;->a(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p1

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->ar()Ljava/util/List;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ko;->a(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_182

    :cond_156
    if-eqz v2, :cond_17a

    const/16 p1, 0xce

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->i()I

    move-result p3

    if-ne p1, p3, :cond_17a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p5, p1, v4, p3}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p4, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->b(Ljava/lang/String;J)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/bs;->c()Ljava/lang/String;

    move-result-object p1

    const-string p2, "service config is no change"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_182

    :cond_17a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    const/4 p2, -0x1

    const-string p3, ""

    invoke-static {p5, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    :goto_182
    return-void
.end method

.method public abstract c()Ljava/lang/String;
.end method

###### Class com.huawei.openalliance.ad.ppskit.bs.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.bs$1)
.class Lcom/huawei/openalliance/ad/ppskit/bs$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/Integer;

.field final synthetic c:Ljava/lang/Integer;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/bs;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/bs;Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->d:Lcom/huawei/openalliance/ad/ppskit/bs;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->b:Ljava/lang/Integer;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    const-string v1, "normal"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    const-string v2, "ar"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    const-string v3, "insre"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->b:Ljava/lang/Integer;

    if-eqz v3, :cond_61

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v3, v3

    const-wide/32 v5, 0x100000

    mul-long v3, v3, v5

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_3b

    cmp-long v9, v5, v3

    if-eqz v9, :cond_3b

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v0, v5, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;J)V

    :cond_3b
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;)J

    move-result-wide v5

    cmp-long v9, v5, v7

    if-lez v9, :cond_4e

    cmp-long v9, v5, v3

    if-eqz v9, :cond_4e

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v1, v5, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;J)V

    :cond_4e
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;)J

    move-result-wide v5

    cmp-long v9, v5, v7

    if-lez v9, :cond_61

    cmp-long v7, v5, v3

    if-eqz v7, :cond_61

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v2, v5, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;J)V

    :cond_61
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    if-eqz v3, :cond_b6

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;)I

    move-result v3

    if-lez v3, :cond_80

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v3, v4, :cond_80

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;I)V

    :cond_80
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_9b

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eq v0, v3, :cond_9b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;I)V

    :cond_9b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_b6

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_b6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/bs$1;->c:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;I)V

    :cond_b6
    return-void
.end method

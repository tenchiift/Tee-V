###### Class com.huawei.openalliance.ad.ppskit.handlers.w (com.huawei.openalliance.ad.ppskit.handlers.w)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/w;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/kd;


# static fields
.field private static final a:[B

.field private static final b:Ljava/lang/String; = "KitNetHandler"

.field private static e:Lcom/huawei/openalliance/ad/ppskit/kd;


# instance fields
.field private final c:[B

.field private d:I

.field private f:Lcom/huawei/openalliance/ad/ppskit/oe;

.field private g:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->c:[B

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cy;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kd;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kd;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/oh;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/oh;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/oh;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->a()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kd;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->e:Lcom/huawei/openalliance/ad/ppskit/kd;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/w;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->e:Lcom/huawei/openalliance/ad/ppskit/kd;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->e:Lcom/huawei/openalliance/ad/ppskit/kd;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->f:Lcom/huawei/openalliance/ad/ppskit/oe;

    if-eqz v2, :cond_18

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->d:I

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->n(Ljava/lang/String;)I

    move-result v3

    if-eq v2, v3, :cond_21

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_25

    :cond_18
    :goto_18
    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->n(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->d:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b()V

    :cond_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->f:Lcom/huawei/openalliance/ad/ppskit/oe;

    monitor-exit v0

    return-object p1

    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_16

    throw p1
.end method

.method private b()V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->d:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "KitNetHandler"

    const-string v2, "createAdServerRequester lib switch: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->d:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ob;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/ob;-><init>()V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a(Lcom/huawei/openalliance/ad/ppskit/ow;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/oc;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/oc;-><init>()V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b(Lcom/huawei/openalliance/ad/ppskit/ow;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h()Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    move-result-object v0

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/oe;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/oe;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->f:Lcom/huawei/openalliance/ad/ppskit/oe;

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;"
        }
    .end annotation

    const-string v0, "request install app list config"

    const-string v1, "KitNetHandler"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigReq;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-direct {v0, v2, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigReq;-><init>(Landroid/content/Context;Ljava/lang/Integer;)V

    const/4 p2, 0x0

    if-eqz p1, :cond_53

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_18

    goto :goto_53

    :cond_18
    const-string v2, ","

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_25

    return-object p2

    :cond_25
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigReq;->a(Ljava/lang/String;)V

    :try_start_28
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/v;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kc;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/kc;->e()Z

    move-result v2

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {p1, v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/oe;->a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_53

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppInsListConfigRsp;
    :try_end_4c
    .catchall {:try_start_28 .. :try_end_4c} :catchall_4d

    return-object p1

    :catchall_4d
    move-exception p1

    const-string v0, "reportAppDataCollection:"

    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_53
    :goto_53
    return-object p2
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;)Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigRsp;
    .registers 6

    const-string p2, "KitNetHandler"

    const-string v0, "3.4.66.300"

    :try_start_4
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "consent sdk version not match, reset version."

    invoke-static {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;->a(Ljava/lang/String;)V

    goto :goto_19

    :catchall_17
    move-exception p1

    goto :goto_41

    :cond_19
    :goto_19
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;

    move-result-object v0

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;

    move-result-object v1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p3, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/oe;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_46

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentConfigRsp;

    if-eqz p3, :cond_40

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_3d

    const/4 p1, 0x0

    goto :goto_3e

    :cond_3d
    const/4 p1, 0x1

    :goto_3e
    iput p1, p3, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I
    :try_end_40
    .catchall {:try_start_4 .. :try_end_40} :catchall_17

    :cond_40
    return-object p3

    :goto_41
    const-string p3, "requestConsentConfig:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_46
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncReq;)Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncRsp;
    .registers 5

    const-string v0, "report consent status."

    const-string v1, "KitNetHandler"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/oe;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/ConsentSyncRsp;
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_22

    return-object p1

    :catchall_22
    move-exception p1

    const-string v0, "reportConsnetStatus:"

    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_28
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigRsp;
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigReq;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-direct {v0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigReq;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :try_start_f
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v3

    invoke-interface {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bL(Ljava/lang/String;)Z

    move-result v3

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;

    move-result-object v4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v2, v3, v0, v4, p1}, Lcom/huawei/openalliance/ad/ppskit/oe;->a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_40

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/ExSplashConfigRsp;
    :try_end_37
    .catchall {:try_start_f .. :try_end_37} :catchall_38

    return-object p1

    :catchall_38
    move-exception p1

    const-string v0, "KitNetHandler"

    const-string v2, "requestExSplashConfig:"

    invoke-static {v2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_40
    return-object v1
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;
    .registers 6

    const-string v0, "request pps kit config"

    const-string v1, "KitNetHandler"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigReq;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigReq;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    :try_start_14
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;

    move-result-object v3

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->aJ()Z

    move-result v2

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v3, v2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/oe;->a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object v0

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;
    :try_end_32
    .catchall {:try_start_14 .. :try_end_32} :catchall_33

    return-object v0

    :catchall_33
    const-string v0, "requestKitConfig Exception"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    const/4 v0, 0x0

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;)Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitRsp;
    .registers 5

    const-string v0, "requestOaidPortraitData"

    const-string v1, "KitNetHandler"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/oe;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitReq;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/OaidPortraitRsp;
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_22

    return-object p1

    :catchall_22
    move-exception p1

    const-string v0, "requestOaidPortraitData:"

    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_28
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->g:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/oe;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/oe;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-object p1

    :catchall_17
    move-exception p1

    const-string p2, "KitNetHandler"

    const-string p3, "requestHttp "

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1f
    const/4 p1, 0x0

    return-object p1
.end method

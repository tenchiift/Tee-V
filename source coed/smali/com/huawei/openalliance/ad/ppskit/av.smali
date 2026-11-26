###### Class com.huawei.openalliance.ad.ppskit.av (com.huawei.openalliance.ad.ppskit.av)
.class public Lcom/huawei/openalliance/ad/ppskit/av;
.super Lcom/huawei/openalliance/ad/ppskit/aq;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/bc;


# static fields
.field private static final d:I = 0x7

.field private static final e:I = 0x8


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a(Ljava/lang/Throwable;)I
    .registers 3

    instance-of v0, p1, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v0, :cond_7

    const/16 p1, 0x2710

    return p1

    :cond_7
    instance-of v0, p1, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_e

    const/16 p1, 0x2711

    return p1

    :cond_e
    instance-of v0, p1, Ljava/net/ConnectException;

    if-eqz v0, :cond_15

    const/16 p1, 0x2712

    return p1

    :cond_15
    instance-of v0, p1, Ljava/net/UnknownHostException;

    if-eqz v0, :cond_1c

    const/16 p1, 0x2713

    return p1

    :cond_1c
    instance-of p1, p1, Lorg/json/JSONException;

    if-eqz p1, :cond_23

    const/16 p1, 0x2714

    return p1

    :cond_23
    const/4 p1, -0x1

    return p1
.end method

.method private a(Ljava/lang/String;)J
    .registers 6

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private a(I)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/constant/ErrorCode;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_14

    :catchall_b
    move-exception p1

    const-string v0, "AnalysisReport"

    const-string v1, "getVariableNameByValue:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    :goto_14
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "error_code_"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_22
    return-object p1
.end method

.method private a(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/String;
    .registers 8

    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_2d

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v4

    not-int v4, v4

    and-int/lit8 v4, v4, 0x18

    if-nez v4, :cond_2a

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_2a

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_2d
    const/4 p1, 0x0

    return-object p1
.end method

.method private static a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ti;Z)V
    .registers 12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/av$1;

    move v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v3, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/av$1;-><init>(ILcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;Z)V

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/v$a;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;Ljava/lang/String;)V
    .registers 9

    const-string v0, "AnalysisReport"

    if-eqz p2, :cond_f

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->as(Ljava/lang/String;)V

    :cond_f
    const/4 p2, 0x0

    const/4 v1, 0x1

    :try_start_11
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->aq(Ljava/lang/String;)V

    invoke-static {p3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p3

    invoke-virtual {p3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->ar(Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_11 .. :try_end_2f} :catchall_30

    goto :goto_42

    :catchall_30
    move-exception p3

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    new-array v2, v1, [Ljava/lang/Object;

    aput-object p3, v2, p2

    const-string p3, "onAdResDownload parse url exception: %s"

    invoke-static {v0, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_42
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p3

    if-eqz p3, :cond_72

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->aU()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->aV()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->aW()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p3, v4, p2

    aput-object v2, v4, v1

    const/4 p2, 0x2

    aput-object v3, v4, p2

    const/4 p2, 0x3

    aput-object p1, v4, p2

    const-string p1, "onAdResDownload analysisType: %s, cdnDomain: %s, cdnIp: %s, dlFrom: %s"

    invoke-static {v0, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_72
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 4

    if-eqz p1, :cond_24

    if-nez p2, :cond_5

    goto :goto_24

    :cond_5
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    if-eqz v0, :cond_10

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    goto :goto_11

    :cond_10
    const/4 p2, 0x0

    :goto_11
    if-eqz p2, :cond_24

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->v()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->v()Ljava/util/Map;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->O(Ljava/lang/String;)V

    :cond_24
    :goto_24
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;J)V
    .registers 18

    if-eqz p1, :cond_166

    if-nez p2, :cond_6

    goto/16 :goto_166

    :cond_6
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    if-eqz v1, :cond_11

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v4, 0x0

    if-eqz v0, :cond_f9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->u()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->ap(Ljava/lang/String;)V

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_97

    :try_start_32
    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/16 v8, 0x8

    if-lt v7, v8, :cond_8d

    const/4 v7, 0x1

    aget-object v7, v6, v7

    invoke-direct {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_44
    .catchall {:try_start_32 .. :try_end_44} :catchall_8b

    const/4 v9, 0x7

    :try_start_45
    aget-object v9, v6, v9

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;)J

    move-result-wide v4

    const/4 v9, 0x0

    aget-object v9, v6, v9

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;)J

    move-result-wide v9

    invoke-virtual {p1, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/am;->f(J)V

    const/4 v9, 0x2

    aget-object v9, v6, v9

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;)J

    move-result-wide v9

    invoke-virtual {p1, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/am;->g(J)V

    const/4 v9, 0x3

    aget-object v9, v6, v9

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;)J

    move-result-wide v9

    invoke-virtual {p1, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/am;->h(J)V

    const/4 v9, 0x4

    aget-object v9, v6, v9

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;)J

    move-result-wide v9

    invoke-virtual {p1, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/am;->i(J)V

    const/4 v9, 0x5

    aget-object v9, v6, v9

    invoke-direct {p0, v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;)J

    move-result-wide v9

    invoke-virtual {p1, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/am;->j(J)V

    const/4 v9, 0x6

    aget-object v6, v6, v9

    invoke-virtual {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->M(Ljava/lang/String;)V
    :try_end_83
    .catchall {:try_start_45 .. :try_end_83} :catchall_87

    move-wide v11, v7

    move-wide v6, v4

    move-wide v4, v11

    goto :goto_a1

    :catchall_87
    move-wide v11, v7

    move-wide v6, v4

    move-wide v4, v11

    goto :goto_8f

    :catchall_8b
    move-wide v6, v4

    goto :goto_8f

    :cond_8d
    move-wide v6, v4

    goto :goto_a1

    :goto_8f
    const-string v8, "AnalysisReport"

    const-string v9, "parse server cost error"

    invoke-static {v8, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a1

    :cond_97
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->o()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->p()I

    move-result v6

    int-to-long v6, v6

    :goto_a1
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v8

    if-nez v8, :cond_f5

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_af
    :goto_af
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    if-nez v8, :cond_be

    goto :goto_af

    :cond_be
    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v8

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v9

    if-nez v9, :cond_af

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_d3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_af

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    if-nez v9, :cond_e2

    goto :goto_d3

    :cond_e2
    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->i()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    :cond_f5
    move-wide v11, v6

    move-wide v6, v4

    move-wide v4, v11

    goto :goto_fa

    :cond_f9
    move-wide v6, v4

    :goto_fa
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->j()J

    move-result-wide v8

    invoke-virtual {p1, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/am;->k(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->k()J

    move-result-wide v8

    invoke-virtual {p1, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/am;->l(J)V

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_127

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    :cond_127
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_13f

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->r(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->N(Ljava/lang/String;)V

    :cond_13f
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_14c

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->R(Ljava/lang/String;)V

    :cond_14c
    sub-long v0, p3, v6

    add-long/2addr v0, v4

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->f()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    invoke-virtual {p1, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/am;->c(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->g()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->d(J)V

    invoke-virtual {p1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->e(J)V

    :cond_166
    :goto_166
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/Double;Ljava/lang/Double;ILjava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0, p5}, Lcom/huawei/openalliance/ad/ppskit/utils/aq;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_9

    goto :goto_40

    :cond_9
    if-eqz p2, :cond_40

    if-eqz p3, :cond_40

    if-nez p1, :cond_10

    goto :goto_40

    :cond_10
    iget-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p5, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/aq;->a(Landroid/content/Context;Ljava/lang/Double;Ljava/lang/Double;)Landroid/location/Address;

    move-result-object p5

    if-nez p5, :cond_19

    goto :goto_40

    :cond_19
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->a(Ljava/lang/Double;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->b(Ljava/lang/Double;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->b(Ljava/lang/Long;)V

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->a(I)V

    invoke-static {p5}, Lcom/huawei/openalliance/ad/ppskit/utils/aq;->a(Landroid/location/Address;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Address;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GeoLocation;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Address;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->ay(Ljava/lang/String;)V

    :cond_40
    :goto_40
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->aw(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "AnalysisReport"

    if-nez v1, :cond_14

    const-string p1, "clctDyncData is off"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->ax(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const-string v1, "DyncData interval is %s"

    invoke-static {v2, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->ab(Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-interface {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_67

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_67

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->g(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->af(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->ag(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->i(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->ah(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->j(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->ai(Ljava/lang/String;)V

    :cond_67
    const/4 v1, 0x6

    invoke-interface {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_a4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;J)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->d(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;J)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->e(Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;J)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;J)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->o(Landroid/content/Context;J)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->c(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0, v3, v4, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;JLjava/lang/String;)Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->d(Z)V

    :cond_a4
    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->av(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "AnalysisReport"

    if-nez v1, :cond_14

    const-string p1, "clctStatData is off"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->ax(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p2, v3, v4

    const-string p2, "StatData interval is %s"

    invoke-static {v2, p2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->c(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->V(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->p(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->W(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->q(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->c(Ljava/lang/Integer;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->r(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->X(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->d(Landroid/content/Context;J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->Z(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->t(Landroid/content/Context;)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->aa(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->v(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->ac(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->w(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->ad(Ljava/lang/String;)V

    return-void
.end method

.method private b(I)Z
    .registers 3

    const/16 v0, 0xc8

    if-lt p1, v0, :cond_e

    const/16 v0, 0x12c

    if-ge p1, v0, :cond_e

    const/16 v0, 0xcc

    if-eq p1, v0, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->au(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "AnalysisReport"

    if-nez v1, :cond_14

    const-string p1, "clctWifi is off"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    const/4 v1, 0x3

    invoke-interface {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_21

    const-string p1, "mediaColWifiSwitch is off"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_21
    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->ax(Ljava/lang/String;)J

    move-result-wide v0

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->T(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    const-string v0, "AnalysisReport"

    if-nez p1, :cond_c

    :try_start_4
    const-string p1, "onDiskSpaceInsufficient, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_37

    :cond_c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_17

    return-void

    :cond_17
    const-string v3, "73"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v1

    invoke-direct {p2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-virtual {p2, p1, v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_a

    return-void

    :goto_37
    const-string p2, "onDiskSpaceInsufficient:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ja;Ljava/lang/String;J)V
    .registers 18

    if-nez p1, :cond_a

    const-string p1, "AnalysisReport"

    const-string v0, "reportAdResDownloadEvent, task is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->U()I

    move-result v1

    invoke-virtual {v6, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->A()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->Q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_b8

    goto :goto_57

    :sswitch_37
    const-string v1, "72"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40

    goto :goto_57

    :cond_40
    const/4 v2, 0x2

    goto :goto_57

    :sswitch_42
    const-string v1, "5"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    goto :goto_57

    :cond_4b
    const/4 v2, 0x1

    goto :goto_57

    :sswitch_4d
    const-string v1, "2"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_56

    goto :goto_57

    :cond_56
    const/4 v2, 0x0

    :goto_57
    packed-switch v2, :pswitch_data_c6

    return-void

    :pswitch_5b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->S()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->R()Z

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->E()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v8

    const/4 v3, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    return-void

    :pswitch_72
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->S()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->T()Ljava/lang/Long;

    move-result-object v5

    move-object v8, v6

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->R()Z

    move-result v7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->g()J

    move-result-wide v10

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->E()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v12

    const/4 v3, 0x0

    const-string v9, ""

    move-object v1, p0

    invoke-virtual/range {v1 .. v12}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    return-void

    :pswitch_97
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->k()I

    move-result v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->V()Ljava/lang/String;

    move-result-object v4

    move-object v8, v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->S()Ljava/lang/Long;

    move-result-object v6

    const-string v10, ""

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->E()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v11

    const/4 v5, 0x0

    move-object v1, p0

    move-object v9, v8

    move-wide/from16 v7, p3

    invoke-virtual/range {v1 .. v11}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Long;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    return-void

    nop

    :sswitch_data_b8
    .sparse-switch
        0x32 -> :sswitch_4d
        0x35 -> :sswitch_42
        0x6db -> :sswitch_37
    .end sparse-switch

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_97
        :pswitch_72
        :pswitch_5b
    .end packed-switch
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;JJILjava/lang/String;)V
    .registers 23

    move-object/from16 v0, p2

    if-nez p1, :cond_c

    const-string v0, "AnalysisReport"

    const-string v1, "reportAdResDownloadEvent, sourceParam is null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "3"

    const/4 v3, -0x1

    sparse-switch v1, :sswitch_data_100

    goto :goto_4e

    :sswitch_1a
    const-string v1, "73"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto :goto_4e

    :cond_23
    const/4 v3, 0x4

    goto :goto_4e

    :sswitch_25
    const-string v1, "72"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_4e

    :cond_2e
    const/4 v3, 0x3

    goto :goto_4e

    :sswitch_30
    const-string v1, "5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    goto :goto_4e

    :cond_39
    const/4 v3, 0x2

    goto :goto_4e

    :sswitch_3b
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42

    goto :goto_4e

    :cond_42
    const/4 v3, 0x1

    goto :goto_4e

    :sswitch_44
    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    goto :goto_4e

    :cond_4d
    const/4 v3, 0x0

    :goto_4e
    packed-switch v3, :pswitch_data_116

    return-void

    :pswitch_52
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->j()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void

    :pswitch_5e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->g()Ljava/lang/Long;

    move-result-object v1

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->j()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->k()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v6

    const/4 v7, 0x0

    move-object p1, p0

    move-object/from16 p2, v0

    move-object/from16 p3, v1

    move-object/from16 p4, v3

    move-object/from16 p6, v4

    move-object/from16 p7, v5

    move-object/from16 p8, v6

    const/16 p5, 0x0

    invoke-virtual/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    return-void

    :pswitch_8a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->g()Ljava/lang/Long;

    move-result-object v4

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->m()Ljava/lang/Long;

    move-result-object v6

    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->j()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->l()J

    move-result-wide v11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->k()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v13

    const/4 v8, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v13}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    return-void

    :pswitch_b4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->g()Ljava/lang/Long;

    move-result-object v6

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v10

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->j()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->k()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v12

    const-string v5, "res check failed"

    move-object v2, p0

    move-wide/from16 v8, p5

    invoke-virtual/range {v2 .. v12}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Long;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    return-void

    :pswitch_dd
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->g()Ljava/lang/Long;

    move-result-object v6

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v10

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->j()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->k()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v12

    move-object v2, p0

    move-wide/from16 v8, p5

    move/from16 v4, p7

    move-object/from16 v5, p8

    invoke-virtual/range {v2 .. v12}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Long;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    return-void

    :sswitch_data_100
    .sparse-switch
        0x32 -> :sswitch_44
        0x33 -> :sswitch_3b
        0x35 -> :sswitch_30
        0x6db -> :sswitch_25
        0x6dc -> :sswitch_1a
    .end sparse-switch

    :pswitch_data_116
    .packed-switch 0x0
        :pswitch_dd
        :pswitch_b4
        :pswitch_8a
        :pswitch_5e
        :pswitch_52
    .end packed-switch
.end method

.method public a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Long;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V
    .registers 16

    const-string v0, "httpCode:"

    const-string v1, "AnalysisReport"

    if-nez p8, :cond_f

    :try_start_6
    const-string p1, "onAdResDownloadFailed, contentRecord is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_c
    move-exception p1

    goto/16 :goto_eb

    :cond_f
    invoke-virtual {p8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p0, p8}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v2

    if-nez v2, :cond_1c

    return-void

    :cond_1c
    const-string v3, "2"

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", reason:"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {v2, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->y(Ljava/lang/String;)V

    invoke-static {p9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4a

    invoke-virtual {v2, p9}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    :cond_4a
    const/4 p2, 0x0

    const/4 p3, 0x1

    if-eqz p4, :cond_68

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v3, p6, v3

    const-string p4, "onAdResDownloadFailed - adReqToContentDownloadDuration: %d"

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p9

    new-array v0, p3, [Ljava/lang/Object;

    aput-object p9, v0, p2

    invoke-static {v1, p4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->v(Ljava/lang/String;)V

    :cond_68
    if-eqz p5, :cond_83

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide p4

    sub-long/2addr p6, p4

    const-string p4, "onAdResDownloadFailed - contentDownloadDuration: %d"

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p5

    new-array p9, p3, [Ljava/lang/Object;

    aput-object p5, p9, p2

    invoke-static {v1, p4, p9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p6, p7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->w(Ljava/lang/String;)V

    :cond_83
    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-nez p5, :cond_a5

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide p5

    invoke-virtual {v2, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->f(J)V

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide p4

    invoke-virtual {v2, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->g(J)V

    :cond_a5
    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-nez p5, :cond_c7

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide p5

    invoke-virtual {v2, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->h(J)V

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide p4

    invoke-virtual {v2, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->i(J)V

    :cond_c7
    invoke-virtual {p8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->R()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v2, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-direct {p0, v2, p10, p1}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p5

    invoke-static {p4, p5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p5

    invoke-direct {p1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1, p8}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4, v2, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_ea
    .catchall {:try_start_6 .. :try_end_ea} :catchall_c

    return-void

    :goto_eb
    const-string p2, "onAdResDownloadFailed:"

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;ILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 12

    const-string v0, "AnalysisReport"

    const-string v1, "errorCode:"

    :try_start_4
    invoke-virtual {p0, p1, p8}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_b

    return-void

    :cond_b
    const-string v2, "54"

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    if-nez p5, :cond_23

    const-string p3, "normal"

    goto :goto_25

    :catchall_21
    move-exception p1

    goto :goto_7f

    :cond_23
    const-string p3, "exsplash"

    :goto_25
    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->q()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_35

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    :cond_35
    if-eqz p8, :cond_42

    invoke-virtual {p8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ay()Z

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    :cond_42
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/av;->a(I)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", reason:"

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    const-string p2, "onSplashAdLoadFailed, reason: %s"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->t()Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x1

    new-array p5, p4, [Ljava/lang/Object;

    const/4 p6, 0x0

    aput-object p3, p5, p6

    invoke-static {v0, p2, p5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3, p7}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p5

    invoke-direct {p2, p3, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, p1, p6, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_7e
    .catchall {:try_start_4 .. :try_end_7e} :catchall_21

    return-void

    :goto_7f
    const-string p2, "onSplashAdLoadFailed:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 14

    const-string v0, "AnalysisReport"

    if-nez p6, :cond_c

    :try_start_4
    const-string p1, "onAdResCheckFailed, contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_7d

    :cond_c
    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p0, p6}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_19

    return-void

    :cond_19
    const-string v2, "3"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    invoke-static {p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2a

    invoke-virtual {v1, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    :cond_2a
    const/4 p1, 0x0

    const/4 p7, 0x1

    if-eqz p2, :cond_48

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, p4, v2

    const-string p2, "onAdResCheckFailed - adReqToContentDownloadDuration: %d"

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-array v5, p7, [Ljava/lang/Object;

    aput-object v4, v5, p1

    invoke-static {v0, p2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->v(Ljava/lang/String;)V

    :cond_48
    if-eqz p3, :cond_63

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    sub-long/2addr p4, p2

    const-string p2, "onAdResCheckFailed - contentDownloadDuration: %d"

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    new-array v2, p7, [Ljava/lang/Object;

    aput-object p3, v2, p1

    invoke-static {v0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->w(Ljava/lang/String;)V

    :cond_63
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p4

    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p6}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, v1, p1, p7}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_7c
    .catchall {:try_start_4 .. :try_end_7c} :catchall_a

    return-void

    :goto_7d
    const-string p2, "onAdResCheckFailed:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;JLcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V
    .registers 31

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p6

    move-object/from16 v3, p7

    move-wide/from16 v4, p9

    const-string v6, "isCached:"

    const-string v7, "AnalysisReport"

    if-nez v3, :cond_19

    :try_start_10
    const-string v0, "onAdResDownloadSuccess, contentRecord is null"

    invoke-static {v7, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_16
    move-exception v0

    goto/16 :goto_18a

    :cond_19
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v8

    if-nez v8, :cond_26

    return-void

    :cond_26
    const-string v9, "5"

    invoke-virtual {v8, v9}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    invoke-static/range {p8 .. p8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_48

    move-object/from16 v6, p8

    invoke-virtual {v8, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    :cond_48
    const/4 v6, 0x0

    const/4 v9, 0x1

    if-eqz p4, :cond_11a

    if-eqz p2, :cond_6b

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    sub-long/2addr v10, v12

    const-string v12, "onAdResDownloadSuccess - adReqToContentDownloadDuration: %d"

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    new-array v14, v9, [Ljava/lang/Object;

    aput-object v13, v14, v6

    invoke-static {v7, v12, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/huawei/openalliance/ad/ppskit/am;->v(Ljava/lang/String;)V

    :cond_6b
    if-eqz p3, :cond_f4

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    sub-long/2addr v10, v12

    const-string v12, "onAdResDownloadSuccess - contentDownloadDuration: %d"

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    new-array v14, v9, [Ljava/lang/Object;

    aput-object v13, v14, v6

    invoke-static {v7, v12, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Lcom/huawei/openalliance/ad/ppskit/am;->w(Ljava/lang/String;)V

    const-wide/16 v12, 0x0

    cmp-long v14, v10, v12

    if-lez v14, :cond_f4

    cmp-long v14, v4, v12

    if-lez v14, :cond_f4

    const-wide/32 v12, 0x186a0

    mul-long v12, v12, v4

    div-long/2addr v12, v10

    const-wide/16 v14, 0x64

    div-long/2addr v12, v14

    invoke-virtual {v8, v12, v13}, Lcom/huawei/openalliance/ad/ppskit/am;->d(J)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v14

    const/16 p2, 0x2

    const/4 v15, 0x3

    if-eqz v14, :cond_c5

    const-string v14, "onAdResDownloadSuccess - total download time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s)"

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const/16 p8, 0x0

    new-array v6, v15, [Ljava/lang/Object;

    aput-object v16, v6, p8

    aput-object v17, v6, v9

    aput-object v18, v6, p2

    invoke-static {v7, v14, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c7

    :cond_c5
    const/16 p8, 0x0

    :goto_c7
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lx;->a()Lcom/huawei/openalliance/ad/ppskit/lx;

    move-result-object v6

    const-string v14, "onAdResDownloadSuccess - total download time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s), network type: %d"

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    iget-object v13, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 p3, 0x3

    const/4 v15, 0x4

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v10, v15, p8

    aput-object v11, v15, v9

    aput-object v12, v15, p2

    aput-object v13, v15, p3

    invoke-virtual {v6, v7, v14, v15}, Lcom/huawei/openalliance/ad/ppskit/lx;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_f6

    :cond_f4
    const/16 p8, 0x0

    :goto_f6
    if-eqz p5, :cond_11c

    if-nez v2, :cond_11c

    invoke-virtual/range {p5 .. p5}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    sub-long/2addr v10, v12

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_116

    const-string v2, "onAdResDownloadSuccess - fileOperateDuration: %s"

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    new-array v12, v9, [Ljava/lang/Object;

    aput-object v6, v12, p8

    invoke-static {v7, v2, v12}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_116
    invoke-virtual {v8, v10, v11}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    goto :goto_11c

    :cond_11a
    const/16 p8, 0x0

    :cond_11c
    :goto_11c
    invoke-virtual {v8, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->e(J)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_141

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->f(J)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->g(J)V

    :cond_141
    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_163

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->h(J)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v8, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->i(J)V

    :cond_163
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->R()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    move-object/from16 v2, p11

    invoke-direct {v1, v8, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v4

    invoke-static {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v8, v3, v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_189
    .catchall {:try_start_10 .. :try_end_189} :catchall_16

    return-void

    :goto_18a
    const-string v2, "onAdResDownloadSuccess:"

    invoke-static {v2, v7, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;ZLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V
    .registers 8

    const-string p2, "AnalysisReport"

    if-nez p5, :cond_c

    :try_start_4
    const-string p1, "onAdResDownload, contentRecord is null"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_a
    move-exception p1

    goto :goto_4a

    :cond_c
    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->c:Ljava/lang/String;

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/aq;->f(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p3

    if-nez p3, :cond_19

    return-void

    :cond_19
    const-string p4, "72"

    invoke-virtual {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    invoke-virtual {p3, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->R()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-direct {p0, p3, p7, p1}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p6

    invoke-static {p4, p6}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p6

    invoke-direct {p1, p4, p6}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p4

    const/4 p5, 0x0

    const/4 p6, 0x1

    invoke-virtual {p1, p4, p3, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_49
    .catchall {:try_start_4 .. :try_end_49} :catchall_a

    return-void

    :goto_4a
    const-string p3, "onAdResDownload:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 10

    const-string v0, "AnalysisReport"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c

    if-gtz p3, :cond_11

    :cond_c
    const-string v3, "no fc"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v3

    if-nez v3, :cond_18

    return-void

    :cond_18
    const-string v4, "162"

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {v3, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    const/4 p4, 0x0

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v3, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_35
    .catchall {:try_start_4 .. :try_end_35} :catchall_36

    return-void

    :catchall_36
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "fc analysis err, %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;IIJZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Ljava/lang/String;Z)V
    .registers 18

    const-string v1, "retCode:"

    const/16 v2, 0x10

    if-ne p3, v2, :cond_7

    goto :goto_4c

    :cond_7
    const/4 v2, 0x0

    if-nez p8, :cond_c

    const/4 v3, 0x0

    goto :goto_10

    :cond_c
    :try_start_c
    invoke-virtual {p8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->q()I

    move-result v3

    :goto_10
    invoke-virtual {p0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v4
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_22

    if-nez v4, :cond_17

    goto :goto_4c

    :cond_17
    const/4 v5, 0x1

    const-string v6, "28"

    if-ne v3, v5, :cond_25

    :try_start_1c
    const-string v3, "75"

    :goto_1e
    invoke-virtual {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    goto :goto_36

    :catchall_22
    move-exception v0

    move-object p1, v0

    goto :goto_84

    :cond_25
    const/4 v5, 0x3

    if-eq v3, v5, :cond_33

    const/4 v5, 0x5

    if-ne v3, v5, :cond_2c

    goto :goto_33

    :cond_2c
    if-eqz p7, :cond_30

    move-object v3, v6

    goto :goto_1e

    :cond_30
    const-string v3, "7"

    goto :goto_1e

    :cond_33
    :goto_33
    const-string v3, "123"

    goto :goto_1e

    :goto_36
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v3

    if-nez v3, :cond_4d

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d

    :goto_4c
    return-void

    :cond_4d
    if-eqz p10, :cond_55

    const-string v3, "1"

    :goto_51
    invoke-virtual {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->O(Ljava/lang/String;)V

    goto :goto_58

    :cond_55
    const-string v3, "0"

    goto :goto_51

    :goto_58
    invoke-virtual {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v4, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    move-object/from16 p2, p9

    invoke-virtual {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->ao(Ljava/lang/String;)V

    invoke-direct {p0, v4, p8, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;J)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p2, p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v4, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_83
    .catchall {:try_start_1c .. :try_end_83} :catchall_22

    return-void

    :goto_84
    const-string p2, "AnalysisReport"

    const-string p3, "onAdRequestSuccess:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Integer;ZLcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;)V
    .registers 10

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_18

    :cond_d
    const/16 v0, 0x10

    if-ne p3, v0, :cond_12

    goto :goto_18

    :cond_12
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-nez v0, :cond_19

    :goto_18
    return-void

    :cond_19
    const-string v1, "113"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    xor-int/lit8 p2, p6, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Ljava/lang/Integer;)V

    invoke-static {p7}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->ao(Ljava/lang/String;)V

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    if-eqz p5, :cond_47

    invoke-static {p5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    goto :goto_47

    :catchall_45
    move-exception p1

    goto :goto_57

    :cond_47
    :goto_47
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p2, p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    const/4 p3, 0x0

    invoke-virtual {p2, p1, v0, p3, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_56
    .catchall {:try_start_0 .. :try_end_56} :catchall_45

    return-void

    :goto_57
    const-string p2, "AnalysisReport"

    const-string p3, "onAdCounting:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IJZLcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 20

    move-object/from16 v0, p10

    const-string v1, "httpCode:"

    const/16 v2, 0x10

    if-ne p3, v2, :cond_9

    goto :goto_5b

    :cond_9
    const/4 v2, 0x0

    if-nez v0, :cond_e

    const/4 v3, 0x0

    goto :goto_12

    :cond_e
    :try_start_e
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->q()I

    move-result v3

    :goto_12
    invoke-virtual {p0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v4
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_26

    if-nez v4, :cond_19

    goto :goto_5b

    :cond_19
    const-string v5, "8"

    const-string v6, "29"

    const/4 v7, 0x1

    if-ne v3, v7, :cond_2a

    :try_start_20
    const-string v3, "76"

    :goto_22
    invoke-virtual {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    goto :goto_3a

    :catchall_26
    move-exception v0

    move-object p1, v0

    goto/16 :goto_95

    :cond_2a
    const/4 v8, 0x3

    if-eq v3, v8, :cond_37

    const/4 v8, 0x5

    if-ne v3, v8, :cond_31

    goto :goto_37

    :cond_31
    if-eqz p9, :cond_35

    move-object v3, v6

    goto :goto_22

    :cond_35
    move-object v3, v5

    goto :goto_22

    :cond_37
    :goto_37
    const-string v3, "124"

    goto :goto_22

    :goto_3a
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_45

    goto :goto_5b

    :cond_45
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v3

    if-nez v3, :cond_5c

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    :goto_5b
    return-void

    :cond_5c
    invoke-virtual {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, ", reason:"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", retCode:"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-virtual {v4, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    move-wide/from16 v5, p7

    invoke-direct {p0, v4, v0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;J)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p3

    invoke-direct {p2, p4, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1, v4, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_94
    .catchall {:try_start_20 .. :try_end_94} :catchall_26

    return-void

    :goto_95
    const-string p2, "AnalysisReport"

    const-string p3, "onAdRequestFail:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Ljava/lang/String;Z)V
    .registers 36

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-wide/from16 v4, p4

    move-object/from16 v6, p7

    const-string v7, "AnalysisReport"

    if-nez v6, :cond_12

    const/4 v9, 0x0

    goto :goto_16

    :cond_12
    :try_start_12
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->q()I

    move-result v9

    :goto_16
    invoke-virtual {v1, v0, v9}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v10
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_31

    if-nez v10, :cond_1e

    goto/16 :goto_2c3

    :cond_1e
    const/4 v11, 0x5

    const-string v12, "122"

    const-string v13, "27"

    const/4 v14, 0x3

    const-string v15, "6"

    const/16 v16, 0x0

    const/4 v8, 0x1

    if-ne v9, v8, :cond_34

    :try_start_2b
    const-string v9, "74"

    :goto_2d
    invoke-virtual {v10, v9}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    goto :goto_4a

    :catchall_31
    move-exception v0

    goto/16 :goto_2be

    :cond_34
    if-eq v9, v14, :cond_47

    if-ne v9, v11, :cond_39

    goto :goto_47

    :cond_39
    if-eqz p6, :cond_40

    invoke-virtual/range {p6 .. p6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v9

    goto :goto_41

    :cond_40
    const/4 v9, 0x0

    :goto_41
    if-eqz v9, :cond_45

    move-object v9, v13

    goto :goto_2d

    :cond_45
    move-object v9, v15

    goto :goto_2d

    :cond_47
    :goto_47
    invoke-virtual {v10, v12}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    :goto_4a
    iget-object v9, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v9}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v9

    invoke-interface {v9}, Lcom/huawei/openalliance/ad/ppskit/jw;->aR()Z

    move-result v9

    if-nez v9, :cond_62

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_62

    goto/16 :goto_2c3

    :cond_62
    invoke-virtual {v10, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {v10, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7f

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7d

    goto :goto_7f

    :cond_7d
    const/4 v9, 0x0

    goto :goto_80

    :cond_7f
    :goto_7f
    const/4 v9, 0x1

    :goto_80
    const/4 v12, 0x0

    if-eqz p6, :cond_88

    invoke-virtual/range {p6 .. p6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->q()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    move-result-object v13

    goto :goto_89

    :cond_88
    move-object v13, v12

    :goto_89
    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Z

    move-result v13

    if-eqz v9, :cond_94

    if-eqz v13, :cond_94

    invoke-direct {v1, v10, v0}, Lcom/huawei/openalliance/ad/ppskit/av;->c(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;)V

    :cond_94
    invoke-direct {v1, v10, v0}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;)V

    invoke-direct {v1, v10, v0}, Lcom/huawei/openalliance/ad/ppskit/av;->b(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;)V

    const/16 v17, 0x5

    iget-object v11, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v11, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/huawei/openalliance/ad/ppskit/am;->ae(Ljava/lang/String;)V

    invoke-direct {v1, v10, v6, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;J)V

    invoke-direct {v1, v10, v6}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    if-eqz p9, :cond_b0

    const-string v11, "1"

    goto :goto_b2

    :cond_b0
    const-string v11, "0"

    :goto_b2
    invoke-virtual {v10, v11}, Lcom/huawei/openalliance/ad/ppskit/am;->Q(Ljava/lang/String;)V

    if-eqz v6, :cond_d4

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->i()I

    move-result v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->h()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/huawei/openalliance/ad/ppskit/am;->y(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->n()Z

    move-result v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/huawei/openalliance/ad/ppskit/am;->P(Ljava/lang/String;)V

    :cond_d4
    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->a()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_dc
    .catchall {:try_start_2b .. :try_end_dc} :catchall_31

    const/4 v15, 0x7

    const/16 v18, 0x3

    const/16 v14, 0x8

    if-eqz v11, :cond_108

    const/16 v11, 0x10

    if-ne v11, v3, :cond_e9

    const/4 v11, 0x0

    goto :goto_ea

    :cond_e9
    const/4 v11, 0x1

    :goto_ea
    if-eqz v6, :cond_100

    :try_start_ec
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result v6

    invoke-direct {v1, v6}, Lcom/huawei/openalliance/ad/ppskit/av;->b(I)Z

    move-result v6

    if-eqz v6, :cond_100

    invoke-virtual {v10, v15}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    goto :goto_109

    :cond_100
    invoke-virtual {v10, v14}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V
    :try_end_103
    .catchall {:try_start_ec .. :try_end_103} :catchall_104

    goto :goto_109

    :catchall_104
    :try_start_104
    invoke-virtual {v10, v14}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    goto :goto_109

    :cond_108
    const/4 v11, 0x1

    :goto_109
    if-eqz p6, :cond_126

    invoke-virtual/range {p6 .. p6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->O()I

    move-result v6

    invoke-virtual {v10, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->e(I)V

    const-string v6, "grpIdCode: %s"

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->bj()I

    move-result v19

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 p9, 0x7

    new-array v15, v8, [Ljava/lang/Object;

    aput-object v19, v15, v16

    invoke-static {v7, v6, v15}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_128

    :cond_126
    const/16 p9, 0x7

    :goto_128
    if-eqz v9, :cond_12f

    move-object/from16 v6, p8

    invoke-virtual {v10, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->ao(Ljava/lang/String;)V

    :cond_12f
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v6

    const/16 p8, 0x4

    const/4 v15, 0x2

    if-eqz v6, :cond_18f

    const-string v6, "onAdRequest requestId: %s  adType: %s duration: %s ms netDuration1: %s ms netDuration2: %s ms dspCost: %s ms dsp1Cost: %s ms bodyGzipped: %s"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->B()J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->ab()J

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v22

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->C()J

    move-result-wide v23

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v23

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->ac()J

    move-result-wide v24

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v24

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->X()Ljava/lang/String;

    move-result-object v25

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v2, v14, v16

    aput-object v19, v14, v8

    aput-object v20, v14, v15

    aput-object v21, v14, v18

    aput-object v22, v14, p8

    aput-object v23, v14, v17

    const/4 v2, 0x6

    aput-object v24, v14, v2

    aput-object v25, v14, p9

    invoke-static {v7, v6, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v2, "local process delay: %s"

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/am;->B()J

    move-result-wide v19

    sub-long v4, v4, v19

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v4, v5, v16

    invoke-static {v7, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_18f
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v4, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v3

    invoke-direct {v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    if-eqz v9, :cond_2b7

    if-eqz v13, :cond_2b7

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2b7

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v3

    if-nez p6, :cond_1b0

    move-object v4, v12

    goto :goto_1b4

    :cond_1b0
    invoke-virtual/range {p6 .. p6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->i()Ljava/lang/Boolean;

    move-result-object v4

    :goto_1b4
    iget-object v5, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v5

    invoke-interface {v5}, Lcom/huawei/openalliance/ad/ppskit/jw;->l()Z

    move-result v5

    if-eqz v5, :cond_1d5

    if-eqz v4, :cond_1d6

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_1d6

    iget-object v4, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v4

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v4

    if-eqz v4, :cond_1d5

    goto :goto_1d6

    :cond_1d5
    const/4 v8, 0x0

    :cond_1d6
    :goto_1d6
    if-nez p6, :cond_1da

    move-object v4, v12

    goto :goto_1de

    :cond_1da
    invoke-virtual/range {p6 .. p6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object v4

    :goto_1de
    if-nez v3, :cond_1e2

    move-object v12, v4

    goto :goto_1ea

    :cond_1e2
    if-eqz v8, :cond_1ea

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, v0, v12, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object v12

    :cond_1ea
    :goto_1ea
    if-eqz v12, :cond_1f1

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->e()I

    move-result v3

    goto :goto_1f2

    :cond_1f1
    const/4 v3, 0x0

    :goto_1f2
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Lcom/huawei/openalliance/ad/ppskit/am;->S(Ljava/lang/String;)V

    iget-object v5, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v5

    invoke-interface {v5, v0, v15}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_246

    if-eqz v12, :cond_246

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->h()Z

    move-result v6

    if-eqz v6, :cond_246

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->c()Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->b()Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v10, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Ljava/lang/Double;)V

    invoke-virtual {v10, v4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/Double;)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->d()Ljava/lang/Long;

    move-result-object v8

    if-nez v8, :cond_224

    const-wide/16 v8, 0x0

    goto :goto_228

    :cond_224
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    :goto_228
    invoke-virtual {v10, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/am;->m(J)V
    :try_end_22b
    .catchall {:try_start_104 .. :try_end_22b} :catchall_31

    move-object/from16 p7, v0

    move-object/from16 p2, v1

    move/from16 p6, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v6

    move-object/from16 p3, v10

    :try_start_237
    invoke-direct/range {p2 .. p7}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Lcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/Double;Ljava/lang/Double;ILjava/lang/String;)V
    :try_end_23a
    .catchall {:try_start_237 .. :try_end_23a} :catchall_241

    move-object/from16 v1, p2

    move-object/from16 v3, p3

    move-object/from16 v0, p7

    goto :goto_247

    :catchall_241
    move-exception v0

    move-object/from16 v1, p2

    goto/16 :goto_2be

    :cond_246
    move-object v3, v10

    :goto_247
    :try_start_247
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/am;->n(J)V

    invoke-interface {v5, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->at(Ljava/lang/String;)I

    move-result v4

    const/4 v6, 0x3

    invoke-interface {v5, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_288

    iget-object v6, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/du;->a(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v6

    iget-object v8, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_277

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-le v9, v4, :cond_277

    const/4 v9, 0x0

    invoke-interface {v6, v9, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v6

    :cond_277
    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v9

    if-nez v9, :cond_284

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->ak(Ljava/lang/String;)V

    :cond_284
    invoke-virtual {v3, v8}, Lcom/huawei/openalliance/ad/ppskit/am;->f(Ljava/lang/Integer;)V

    goto :goto_28d

    :cond_288
    const-string v6, "mediaColWifiSwitch is off"

    invoke-static {v7, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_28d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->j()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/Long;)V

    const/4 v6, 0x4

    invoke-interface {v5, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_2b1

    iget-object v5, v1, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    move-object/from16 p5, v0

    move-object/from16 p6, v2

    move-object/from16 p4, v3

    move/from16 p3, v4

    move-object/from16 p2, v5

    move/from16 p7, v11

    invoke-static/range {p2 .. p7}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/am;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ti;Z)V

    goto :goto_2c3

    :cond_2b1
    move v8, v11

    const/4 v9, 0x0

    invoke-virtual {v2, v0, v3, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V

    goto :goto_2c3

    :cond_2b7
    move-object v3, v10

    move v8, v11

    const/4 v9, 0x0

    invoke-virtual {v2, v0, v3, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_2bd
    .catchall {:try_start_247 .. :try_end_2bd} :catchall_31

    goto :goto_2c3

    :goto_2be
    const-string v2, "onAdRequest:"

    invoke-static {v2, v7, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2c3
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 10

    const-string v0, "AnalysisReport"

    if-eqz p2, :cond_32

    if-nez p3, :cond_7

    goto :goto_32

    :cond_7
    :try_start_7
    invoke-virtual {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/aq;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v1

    if-nez v1, :cond_e

    return-void

    :cond_e
    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    cmp-long p2, p4, v2

    if-lez p2, :cond_1d

    invoke-virtual {v1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->b(J)V

    goto :goto_1d

    :catchall_1b
    move-exception p1

    goto :goto_38

    :cond_1d
    :goto_1d
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p5

    invoke-static {p4, p5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p5

    invoke-direct {p2, p4, p5, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const/4 p3, 0x0

    const/4 p4, 0x1

    invoke-virtual {p2, p1, v1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V

    return-void

    :cond_32
    :goto_32
    const-string p1, "onAdExpire, contentRecord or ExceptionType is null "

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_7 .. :try_end_37} :catchall_1b

    return-void

    :goto_38
    const-string p2, "onAdInvalid:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    :cond_8
    const-string v0, "81"

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->q(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->u(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p1, p7}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p2, p3, p1, p4, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_32
    .catchall {:try_start_1 .. :try_end_32} :catchall_33

    return-void

    :catchall_33
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "onInnerError:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 8

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    :cond_8
    const-string v1, "161"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->B(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    const/4 p4, 0x0

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p2, p3, p1, p4, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2a

    return-void

    :catchall_2a
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "reportDynamicLoaderExceptionEvent:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 8

    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(ZLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    :cond_8
    const-string v1, "161"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/am;->c(I)V

    invoke-virtual {p1, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/am;->a(J)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->z(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/am;->A(Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    const/4 p4, 0x0

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->m()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2a

    return-void

    :catchall_2a
    move-exception p1

    const-string p2, "AnalysisReport"

    const-string p3, "reportDynamicLoaderSuccessEvent:"

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response;",
            ")V"
        }
    .end annotation

    if-eqz p5, :cond_1c

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->m()Ljava/lang/Throwable;

    move-result-object p5

    if-eqz p5, :cond_1c

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/Throwable;)I

    move-result p5

    move v7, p5

    :goto_19
    move-object v8, v0

    move-object v9, v1

    goto :goto_22

    :cond_1c
    const/4 v0, 0x0

    const-string v1, "unknown"

    const/4 p5, -0x1

    const/4 v7, -0x1

    goto :goto_19

    :goto_22
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_26
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_42

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    move-object v5, p5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-eqz p5, :cond_3a

    goto :goto_26

    :cond_3a
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v6, p4

    invoke-virtual/range {v2 .. v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    goto :goto_26

    :cond_42
    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;",
            ">;)V"
        }
    .end annotation

    const-string v0, "#"

    const-string v1, "AnalysisReport"

    :try_start_4
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_13

    const-string p1, "onContentResourceRemoved, contentRecord is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_10
    move-exception p1

    goto/16 :goto_b0

    :cond_13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x1

    :goto_23
    if-ge v8, v3, :cond_71

    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    if-nez v8, :cond_3a

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->d()I

    move-result v9

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->g()I

    move-result v10

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v7

    goto :goto_3f

    :cond_3a
    const-string v12, ","

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3f
    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->c()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->d()I

    move-result v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->h()I

    move-result v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->e()I

    move-result v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->b()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_23

    :cond_71
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/am;

    move-result-object v0

    if-nez v0, :cond_83

    const-string p1, "onContentResourceRemoved analysisInfo is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_83
    const-string v3, "onContentResourceRemoved analysisInfo not null"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Lcom/huawei/openalliance/ad/ppskit/am;->a(I)V

    const-string v3, "77"

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/am;->a(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->t(Ljava/lang/String;)V

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/am;->b(Ljava/lang/Integer;)V

    invoke-virtual {v0, v7}, Lcom/huawei/openalliance/ad/ppskit/am;->s(Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/aq;->b:Landroid/content/Context;

    invoke-static {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v5

    invoke-direct {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v2, p1, v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V
    :try_end_af
    .catchall {:try_start_4 .. :try_end_af} :catchall_10

    return-void

    :goto_b0
    const-string v0, "onContentResourceRemoved:"

    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.av.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.av$1)
.class final Lcom/huawei/openalliance/ad/ppskit/av$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/v$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/am;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/ti;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Z


# direct methods
.method public constructor <init>(ILcom/huawei/openalliance/ad/ppskit/am;Lcom/huawei/openalliance/ad/ppskit/ti;Ljava/lang/String;Z)V
    .registers 6

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->a:I

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->b:Lcom/huawei/openalliance/ad/ppskit/am;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->c:Lcom/huawei/openalliance/ad/ppskit/ti;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->d:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->e:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;",
            ">;I)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_f

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->a:I

    if-le v1, v2, :cond_f

    invoke-interface {p1, v0, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    :cond_f
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->b:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/am;->aj(Ljava/lang/String;)V

    :cond_1e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->b:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/am;->g(Ljava/lang/Integer;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_48

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->b:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/am;->aL()Ljava/lang/Integer;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->b:Lcom/huawei/openalliance/ad/ppskit/am;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/am;->aM()Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const-string p1, "AnalysisReport"

    const-string p2, "wifi retCode: %s,  bt retCode: %s"

    invoke-static {p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_48
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->c:Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->d:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->b:Lcom/huawei/openalliance/ad/ppskit/am;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/av$1;->e:Z

    invoke-virtual {p1, p2, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/am;ZZ)V

    return-void
.end method

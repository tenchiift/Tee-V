###### Class com.huawei.openalliance.ad.ppskit.lz (com.huawei.openalliance.ad.ppskit.lz)
.class public final Lcom/huawei/openalliance/ad/ppskit/lz;
.super Lcom/huawei/openalliance/ad/ppskit/lu;


# static fields
.field private static final b:Ljava/lang/String; = "PPS-"

.field private static final c:Ljava/lang/String; = "-pool-thread"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/lu;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/mc;
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/lz;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/lz;-><init>()V

    return-object v0
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_9

    return-object v1

    :cond_9
    const-string v0, "PPS-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    return-object p1

    :cond_12
    const-string v0, "-pool-thread"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    if-le v2, v3, :cond_27

    if-ge v0, v3, :cond_22

    goto :goto_27

    :cond_22
    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_27
    :goto_27
    return-object v1
.end method

.method private a(Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_1e

    :cond_3
    const/4 v0, 0x3

    if-eq p2, v0, :cond_1e

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1b

    const/4 v0, 0x5

    if-eq p2, v0, :cond_17

    const/4 v0, 0x6

    if-eq p2, v0, :cond_13

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_13
    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_17
    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1b
    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1e
    :goto_1e
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mc;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lu;->a:Lcom/huawei/openalliance/ad/ppskit/mc;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mc;

    :cond_7
    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_26

    :cond_3
    const-string v0, "."

    invoke-static {p3, v0}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/me;->b()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lz;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/me;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lz;->a(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lu;->a:Lcom/huawei/openalliance/ad/ppskit/mc;

    if-eqz v0, :cond_26

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V

    :cond_26
    :goto_26
    return-void
.end method

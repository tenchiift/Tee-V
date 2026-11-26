###### Class com.huawei.openalliance.ad.ppskit.mm (com.huawei.openalliance.ad.ppskit.mm)
.class public Lcom/huawei/openalliance/ad/ppskit/mm;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String; = "nonsense"

.field public static final b:Ljava/lang/String; = "sha256"

.field private static final c:Ljava/lang/String; = "CreativeHttpProxy"

.field private static final d:Ljava/lang/String; = "http://%s:%s/%s?nonsense=%s&sha256=%s"


# instance fields
.field private final e:Lcom/huawei/openalliance/ad/ppskit/ml;

.field private final f:Lcom/huawei/openalliance/ad/ppskit/mn;

.field private final g:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ml;Lcom/huawei/openalliance/ad/ppskit/mn;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mm;->e:Lcom/huawei/openalliance/ad/ppskit/ml;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/mm;->f:Lcom/huawei/openalliance/ad/ppskit/mn;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mm;->g:Landroid/content/Context;

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mm;->f:Lcom/huawei/openalliance/ad/ppskit/mn;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mn;->b()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1c

    :cond_b
    :try_start_b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mm;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Ljava/lang/String;

    move-result-object p1
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_10

    return-object p1

    :catchall_10
    const-string v0, "CreativeHttpProxy"

    const-string v1, "Url encode failed,use origin url"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1c
    :goto_1c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Ljava/lang/String;
    .registers 8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mm;->g:Landroid/content/Context;

    const v3, 0x7f130401

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mm;->f:Lcom/huawei/openalliance/ad/ppskit/mn;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/mn;->a()I

    move-result v3

    const/16 v4, 0x8

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cq;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getSha256()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "http://"

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?nonsense="

    const-string v3, "&sha256="

    invoke-static {v1, v0, v2, v4, v3}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mm;->e:Lcom/huawei/openalliance/ad/ppskit/ml;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ml;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    return-object v0

    :cond_11
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mm;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.sourcefetch.b (com.huawei.openalliance.ad.ppskit.sourcefetch.b)
.class public Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String; = "SourceFetcher"

.field private static final b:I = 0x2000

.field private static final e:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private c:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/a;

.field private d:Ljava/lang/String;

.field private g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

.field private h:Lcom/huawei/openalliance/ad/ppskit/bc;

.field private i:Landroid/content/Context;

.field private j:Lcom/huawei/openalliance/ad/ppskit/ip;

.field private k:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e:Ljava/util/LinkedHashMap;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->f:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "normal"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_18

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    :cond_18
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->i()Z

    move-result p1

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    goto :goto_31

    :cond_2b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    :goto_31
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->w()Z

    move-result v1

    if-nez v1, :cond_3d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    :cond_3d
    invoke-static {p1}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v2, "pps"

    invoke-static {p1, v1, v2, v1}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    :cond_6f
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_89

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_89

    const-string p1, "SourceFetcher"

    const-string v1, "SourceFetcher mkdirs failed"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_89
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-direct {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->p()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->q()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h()Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    move-result-object p1

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/a;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/a;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->n()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->n()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->j:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->n()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    goto :goto_de

    :cond_d3
    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->j:Lcom/huawei/openalliance/ad/ppskit/ip;

    :goto_de
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->h:Lcom/huawei/openalliance/ad/ppskit/bc;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/bc;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->h:Lcom/huawei/openalliance/ad/ppskit/bc;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;
    .registers 11

    const/4 v0, 0x0

    const-string v1, "SourceFetcher"

    if-nez p1, :cond_b

    const-string p1, "downloadFile - data is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1b

    const-string p1, "downloadFile - file url is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_1b
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_40

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->i()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v3, v8, v5

    aput-object v6, v8, v4

    const/4 v3, 0x2

    aput-object v7, v8, v3

    const-string v3, "download file: %s useDiskCache: %s cacheType: %s"

    invoke-static {v1, v3, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_40
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->i()Z

    move-result p1

    if-eqz p1, :cond_6b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->o()Z

    move-result p1

    if-eqz p1, :cond_66

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_93

    :cond_66
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_93

    :cond_6b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->v()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7c

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_7f

    :cond_7c
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;)V

    :goto_7f
    new-instance v3, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-static {v6, v7, p1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    :goto_93
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->t()Z

    move-result v3

    if-nez v3, :cond_d3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    invoke-static {v3, p1, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d3

    const-string v0, "download file from local"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bc

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->j:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    invoke-static {v0, p1, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/c;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ip;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;)V

    goto :goto_c4

    :cond_bc
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/io/File;)V

    :goto_c4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a(Z)V

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;)V

    return-object v0

    :cond_d3
    :try_start_d3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-direct {p0, v2, p1, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v3

    if-eqz v3, :cond_fa

    const-string v3, "download file from network"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "5"

    invoke-direct {p0, v3, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;J)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;-><init>()V

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a(Z)V

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;)V

    return-object v3

    :catch_f6
    move-exception v3

    goto :goto_fe

    :catch_f8
    move-exception v3

    goto :goto_10e

    :cond_fa
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i(Ljava/lang/String;)V
    :try_end_fd
    .catch Ljava/lang/RuntimeException; {:try_start_d3 .. :try_end_fd} :catch_f8
    .catch Ljava/lang/Exception; {:try_start_d3 .. :try_end_fd} :catch_f6

    goto :goto_11d

    :goto_fe
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    invoke-static {v4, p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i(Ljava/lang/String;)V

    const-string p1, "downloadFile Exception:"

    invoke-static {v3, p1, v1}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_11d

    :goto_10e
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    invoke-static {v4, p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i(Ljava/lang/String;)V

    const-string p1, "downloadFile RuntimeException:"

    invoke-static {v3, p1, v1}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_11d
    return-object v0
.end method

.method private a(J)V
    .registers 7

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-virtual {v0}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v1

    cmp-long v3, v1, p1

    if-gtz v3, :cond_37

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-virtual {v0}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "SourceFetcher"

    const-string v3, "free disk space is: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_30
    const-wide/16 v1, 0x3

    mul-long p1, p1, v1

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;J)V

    :cond_37
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->b(J)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;ILjava/lang/String;J)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;ILjava/lang/String;J)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;J)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;J)V

    return-void
.end method

.method private a(Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V
    .registers 4

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 5

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_12
    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_1f

    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_1f
    new-instance p1, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_4d

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_4d

    const-string p1, "SourceFetcher"

    const-string v0, "mkdirs failed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4d
    return-void
.end method

.method private a(Ljava/lang/String;ILjava/lang/String;J)V
    .registers 16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->h:Lcom/huawei/openalliance/ad/ppskit/bc;

    if-eqz v0, :cond_17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;

    move-object v1, p0

    move-object v3, p1

    move v8, p2

    move-object v9, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;JJILjava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_17
    return-void
.end method

.method private a(Ljava/lang/String;J)V
    .registers 10

    const/4 v2, 0x0

    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;ILjava/lang/String;J)V

    return-void
.end method

.method public static declared-synchronized a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;)V
    .registers 5

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    monitor-enter v0

    if-eqz p1, :cond_28

    :try_start_5
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_28

    :cond_c
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->f:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    if-nez v2, :cond_21

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_26

    :cond_21
    :goto_21
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_24
    .catchall {:try_start_5 .. :try_end_24} :catchall_1f

    monitor-exit v0

    return-void

    :goto_26
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_1f

    throw p0

    :cond_28
    :goto_28
    monitor-exit v0

    return-void
.end method

.method private static declared-synchronized a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;)V
    .registers 6

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->h(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;->a(Ljava/lang/String;)V

    goto :goto_d

    :catchall_21
    move-exception p0

    goto :goto_28

    :cond_23
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g(Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_21

    monitor-exit v0

    return-void

    :goto_28
    :try_start_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_21

    throw p0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;J)Z
    .registers 18

    move-wide/from16 v5, p3

    const-string v7, ":"

    const-string v8, "72"

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->f(Ljava/lang/String;)Z

    move-result v0

    const/4 v9, 0x0

    const-string v10, "SourceFetcher"

    if-nez v0, :cond_15

    const-string p1, "downloadUrlToStream, checkSourceDataAndFileState failed"

    invoke-static {v10, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v9

    :cond_15
    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d(Ljava/lang/String;)V

    const/4 v11, 0x5

    :try_start_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/a;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;

    invoke-direct {v1, p0, p2, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;J)V

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/a;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/pf;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p2

    const-string v0, "httpCode: %s"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v12, 0x1

    new-array v2, v12, [Ljava/lang/Object;

    aput-object v1, v2, v9

    invoke-static {v10, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_57

    const-string v2, "2"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v4

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;ILjava/lang/String;J)V

    goto :goto_57

    :catchall_4d
    move-exception v0

    move-object p2, v0

    goto/16 :goto_e0

    :catch_51
    move-exception v0

    move-object p2, v0

    goto :goto_82

    :catch_54
    move-exception v0

    move-object p2, v0

    goto :goto_b6

    :cond_57
    :goto_57
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->l()Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    if-eqz p2, :cond_6d

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    goto :goto_6e

    :cond_6d
    const/4 p2, 0x0

    :goto_6e
    const-string v0, "file download result: %s"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v12, [Ljava/lang/Object;

    aput-object v2, v3, v9

    invoke-static {v10, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_7b} :catch_54
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_7b} :catch_51
    .catchall {:try_start_19 .. :try_end_7b} :catchall_4d

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e(Ljava/lang/String;)V

    invoke-direct {p0, v8, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;J)V

    return p2

    :goto_82
    :try_start_82
    const-string v0, "Error in download file"

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v11, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v2, "2"

    :goto_aa
    const/4 v3, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;ILjava/lang/String;J)V
    :try_end_af
    .catchall {:try_start_82 .. :try_end_af} :catchall_4d

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e(Ljava/lang/String;)V

    invoke-direct {p0, v8, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;J)V

    goto :goto_df

    :goto_b6
    :try_start_b6
    const-string v0, "Error in download file - IllegalArgumentException"

    invoke-static {v10, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v11, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v2, "2"
    :try_end_de
    .catchall {:try_start_b6 .. :try_end_de} :catchall_4d

    goto :goto_aa

    :goto_df
    return v9

    :goto_e0
    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e(Ljava/lang/String;)V

    invoke-direct {p0, v8, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;J)V

    throw p2
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    return-object p0
.end method

.method private b(J)V
    .registers 6

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Ljava/io/File;->getFreeSpace()J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-gtz v2, :cond_1a

    const-string p1, "73"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->b(Ljava/lang/String;)V

    :cond_1a
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(J)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 8

    const-string v3, ""

    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Ljava/lang/String;ILjava/lang/String;J)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    return-object p0
.end method

.method private declared-synchronized c(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    monitor-enter p0

    :try_start_1
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object p1

    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->i:Landroid/content/Context;

    return-object p0
.end method

.method private declared-synchronized d(Ljava/lang/String;)V
    .registers 7

    monitor-enter p0

    :try_start_1
    const-string v0, "SourceFetcher"

    const-string v1, "addLoadingImages, key:%s"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_19

    monitor-exit p0

    return-void

    :catchall_19
    move-exception p1

    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p1
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->k:Ljava/lang/String;

    return-object p0
.end method

.method private declared-synchronized e(Ljava/lang/String;)V
    .registers 7

    monitor-enter p0

    :try_start_1
    const-string v0, "SourceFetcher"

    const-string v1, "removeLoadingImages, key:%s"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_19

    monitor-exit p0

    return-void

    :catchall_19
    move-exception p1

    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p1
.end method

.method private f(Ljava/lang/String;)Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    const/4 v1, 0x0

    const-string v2, "SourceFetcher"

    if-nez v0, :cond_d

    const-string p1, "checkSourceDataAndFileState, source error"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_d
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_19

    const-string p1, "file is in progress"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_19
    const/4 p1, 0x1

    return p1
.end method

.method private static declared-synchronized g(Ljava/lang/String;)V
    .registers 3

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_12

    if-eqz v1, :cond_b

    monitor-exit v0

    return-void

    :cond_b
    :try_start_b
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->f:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_12

    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p0
.end method

.method private static h(Ljava/lang/String;)Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->f:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private static declared-synchronized i(Ljava/lang/String;)V
    .registers 4

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->h(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_1f

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;->a()V

    goto :goto_d

    :catchall_1d
    move-exception p0

    goto :goto_24

    :cond_1f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g(Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_1d

    monitor-exit v0

    return-void

    :goto_24
    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_1d

    throw p0
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.sourcefetch.b.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.sourcefetch.b$1)
.class Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:J

.field final synthetic d:J

.field final synthetic e:I

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;JJILjava/lang/String;)V
    .registers 10

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->b:Ljava/lang/String;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->c:J

    iput-wide p6, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->d:J

    iput p8, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->e:I

    iput-object p9, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->g:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/bc;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->b:Ljava/lang/String;

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->c:J

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->d:J

    iget v8, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->e:I

    iget-object v9, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$1;->f:Ljava/lang/String;

    invoke-interface/range {v1 .. v9}, Lcom/huawei/openalliance/ad/ppskit/bc;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;JJILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sourcefetch.b.a (com.huawei.openalliance.ad.ppskit.sourcefetch.b$a)
.class Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/pf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/pf<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

.field private final b:Ljava/lang/String;

.field private final c:J

.field private d:J


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;J)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->b:Ljava/lang/String;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->c:J

    return-void
.end method

.method private b()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ".bak"

    if-eqz v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->b(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->b:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->b:Ljava/lang/String;

    invoke-static {v0, v2, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->d:J

    return-wide v0
.end method

.method public a(ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/ow;)Landroid/util/Pair;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/io/InputStream;",
            "J",
            "Lcom/huawei/openalliance/ad/ppskit/ow;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v4, p1

    move-wide/from16 v2, p3

    const/16 v0, 0xc8

    const-string v8, "SourceFetcher"

    const/4 v9, 0x0

    if-eq v0, v4, :cond_35

    const/16 v0, 0xce

    if-eq v0, v4, :cond_35

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "downloadfailed, http.response.code:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    const-string v5, "error_http_code"

    iget-wide v6, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->c:J

    const-string v3, "2"

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;ILjava/lang/String;J)V

    new-instance v0, Landroid/util/Pair;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_35
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;J)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a()Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->b(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;J)V

    :cond_4b
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->d()J

    move-result-wide v4

    const/4 v0, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_7d

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v0, "fileSize is not under limit %s"

    invoke-static {v8, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    const-string v5, "fileSize_exceed_limit"

    iget-wide v6, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->c:J

    const-string v3, "2"

    move/from16 v4, p1

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;ILjava/lang/String;J)V

    new-instance v0, Landroid/util/Pair;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_7d
    new-instance v10, Ljava/io/File;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->b()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v10, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_86
    new-instance v11, Ljava/io/BufferedInputStream;

    const/16 v2, 0x2000

    move-object/from16 v3, p2

    invoke-direct {v11, v3, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_8f} :catch_190
    .catchall {:try_start_86 .. :try_end_8f} :catchall_18d

    :try_start_8f
    new-instance v12, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v12, v3, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_8f .. :try_end_99} :catch_18a
    .catchall {:try_start_8f .. :try_end_99} :catchall_186

    :try_start_99
    new-array v2, v2, [B

    const/4 v3, 0x0

    :goto_9c
    invoke-virtual {v11, v2}, Ljava/io/InputStream;->read([B)I

    move-result v6
    :try_end_a0
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_a0} :catch_de
    .catchall {:try_start_99 .. :try_end_a0} :catchall_da

    const-string v7, "3"

    if-lez v6, :cond_e5

    add-int/2addr v3, v6

    int-to-long v13, v3

    cmp-long v15, v13, v4

    if-lez v15, :cond_e1

    :try_start_aa
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-wide v4, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->c:J

    invoke-static {v0, v7, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;J)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloadUrlToStream error, downloaded size "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", over the limit"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    new-instance v0, Landroid/util/Pair;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_d4
    .catch Ljava/io/IOException; {:try_start_aa .. :try_end_d4} :catch_de
    .catchall {:try_start_aa .. :try_end_d4} :catchall_da

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2, v11, v12, v10}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V

    return-object v0

    :catchall_da
    move-exception v0

    :goto_db
    move-object v9, v11

    goto/16 :goto_1cf

    :catch_de
    move-exception v0

    goto/16 :goto_193

    :cond_e1
    :try_start_e1
    invoke-virtual {v12, v2, v0, v6}, Ljava/io/BufferedOutputStream;->write([BII)V

    goto :goto_9c

    :cond_e5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->d:J

    invoke-virtual {v12}, Ljava/io/BufferedOutputStream;->flush()V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v0

    int-to-long v2, v3

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(J)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/Long;)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->f()Z

    move-result v2

    if-eqz v2, :cond_141

    invoke-static {v0, v10}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_141

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-wide v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->c:J

    invoke-static {v0, v7, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;J)V

    const-string v0, "downloadUrlToStream error, downloaded file hashcode is not right"

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    new-instance v0, Landroid/util/Pair;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_13b
    .catch Ljava/io/IOException; {:try_start_e1 .. :try_end_13b} :catch_de
    .catchall {:try_start_e1 .. :try_end_13b} :catchall_da

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2, v11, v12, v10}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V

    return-object v0

    :cond_141
    :try_start_141
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->d(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Landroid/content/Context;

    move-result-object v0

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->b:Ljava/lang/String;

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->c(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/c;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    move-result-object v3

    iget-object v4, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->e(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v10, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16c

    new-instance v0, Landroid/util/Pair;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {v0, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_166
    .catch Ljava/io/IOException; {:try_start_141 .. :try_end_166} :catch_de
    .catchall {:try_start_141 .. :try_end_166} :catchall_da

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2, v11, v12, v10}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V

    return-object v0

    :cond_16c
    :try_start_16c
    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    const-string v3, "2"

    const-string v5, "rename_file_fail"

    iget-wide v6, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->c:J

    move/from16 v4, p1

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;ILjava/lang/String;J)V

    new-instance v0, Landroid/util/Pair;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_180
    .catch Ljava/io/IOException; {:try_start_16c .. :try_end_180} :catch_de
    .catchall {:try_start_16c .. :try_end_180} :catchall_da

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2, v11, v12, v10}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V

    return-object v0

    :catchall_186
    move-exception v0

    move-object v12, v9

    goto/16 :goto_db

    :catch_18a
    move-exception v0

    move-object v12, v9

    goto :goto_193

    :catchall_18d
    move-exception v0

    move-object v12, v9

    goto :goto_1cf

    :catch_190
    move-exception v0

    move-object v11, v9

    move-object v12, v11

    :goto_193
    :try_start_193
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "download file encounters IOException, ex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    const-string v3, "2"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    iget-wide v6, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->c:J

    move/from16 v4, p1

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/lang/String;ILjava/lang/String;J)V

    new-instance v0, Landroid/util/Pair;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v2, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1c9
    .catchall {:try_start_193 .. :try_end_1c9} :catchall_da

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2, v11, v12, v10}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V

    return-object v0

    :goto_1cf
    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$a;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    invoke-static {v2, v9, v12, v10}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;Ljava/io/BufferedInputStream;Ljava/io/BufferedOutputStream;Ljava/io/File;)V

    throw v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.sourcefetch.b.InterfaceC0162b (com.huawei.openalliance.ad.ppskit.sourcefetch.b$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract a(Ljava/lang/String;)V
.end method

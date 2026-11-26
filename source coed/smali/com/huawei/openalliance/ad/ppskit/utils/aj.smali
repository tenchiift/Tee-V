###### Class com.huawei.openalliance.ad.ppskit.utils.aj (com.huawei.openalliance.ad.ppskit.utils.aj)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/aj;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DirCleaner"

.field private static final b:I = 0xa


# instance fields
.field private c:I

.field private d:J

.field private e:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->c:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/aj$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/aj$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/aj;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->e:Ljava/util/Comparator;

    return-void
.end method

.method private a(Ljava/io/File;)V
    .registers 10

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->c:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->c:I

    const/16 v2, 0xa

    const-string v3, "DirCleaner"

    if-le v0, v2, :cond_12

    const-string p1, "exceeds max depth"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_30

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v2

    const-string v0, "clean dir: %s"

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_30
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    goto :goto_89

    :cond_3b
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->e:Ljava/util/Comparator;

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_48
    :goto_48
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_5e

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->a(Ljava/io/File;)V

    goto :goto_48

    :cond_5e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_75

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v4, v5, v2

    const-string v4, "clean file: %s"

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_75
    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->d:J

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->d:J

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->d:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_48

    :cond_89
    :goto_89
    return-void
.end method


# virtual methods
.method public a(Ljava/io/File;J)V
    .registers 7

    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_2c

    :cond_f
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gtz v2, :cond_16

    goto :goto_2c

    :cond_16
    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->d:J

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p3, v0

    const-string p2, "DirCleaner"

    const-string v0, "cleanDir total: sizeToClean: %s"

    invoke-static {p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->a(Ljava/io/File;)V

    :cond_2c
    :goto_2c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.aj.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.aj$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/aj$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/aj;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/aj;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/aj$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/aj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/io/File;Ljava/io/File;)I
    .registers 8

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_e

    const/4 p1, -0x1

    return p1

    :cond_e
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    cmp-long v2, v0, p1

    if-nez v2, :cond_1c

    const/4 p1, 0x0

    return p1

    :cond_1c
    const/4 p1, 0x1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/aj$1;->a(Ljava/io/File;Ljava/io/File;)I

    move-result p1

    return p1
.end method

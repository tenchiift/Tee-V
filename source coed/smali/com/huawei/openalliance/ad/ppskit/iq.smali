###### Class com.huawei.openalliance.ad.ppskit.iq (com.huawei.openalliance.ad.ppskit.iq)
.class public Lcom/huawei/openalliance/ad/ppskit/iq;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "FileDiskCache"

.field private static final h:I = 0x1


# instance fields
.field private volatile b:J

.field private volatile c:I

.field private d:Ljava/io/File;

.field private e:Lcom/huawei/openalliance/ad/ppskit/is;

.field private f:Lcom/huawei/openalliance/ad/ppskit/ip;

.field private volatile g:J


# direct methods
.method public constructor <init>(Ljava/io/File;JI)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0x14997000

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->g:J

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->b:J

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->c:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    return-void
.end method

.method private a([Ljava/io/File;)I
    .registers 6

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v1, v0, :cond_12

    aget-object v3, p1, v1

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_f

    add-int/lit8 v2, v2, 0x1

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_12
    return v2
.end method

.method private a(Ljava/io/File;Ljava/util/Set;)J
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)J"
        }
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    const-string v5, "FileDiskCache"

    if-nez v0, :cond_2a

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2a

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    if-eqz p2, :cond_29

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "file %s in blackList, don\'t delete"

    invoke-static {v5, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_29
    return-wide v3

    :cond_2a
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p2, v6, v1

    aput-object v0, v6, v2

    const-string p2, "remove old exceeded file, modify time: %s file: %s"

    invoke-static {v5, p2, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_61

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string p2, "file %s deleted"

    invoke-static {v5, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Z)V

    return-wide v6

    :cond_61
    return-wide v3
.end method

.method private a(ILjava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/is;->b(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(ILjava/util/List;Ljava/util/Set;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const-string p1, "FileDiskCache"

    const-string p2, "there is enough space in disk cache"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/iq;->f()I

    move-result p1

    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->b(ILjava/util/List;Ljava/util/Set;)V

    return-void
.end method

.method private a(JLjava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/is;->b(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(JLjava/util/List;Ljava/util/Set;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const-string p1, "FileDiskCache"

    const-string p2, "there is enough space in disk cache"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/iq;->e()J

    move-result-wide p1

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->b(JLjava/util/List;Ljava/util/Set;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iq;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/iq;->d()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iq;ILjava/util/Set;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(ILjava/util/Set;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iq;JLjava/util/Set;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(JLjava/util/Set;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iq;Ljava/lang/String;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/is;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V

    :cond_7
    return-void
.end method

.method private a(Ljava/lang/String;Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/is;->a(Ljava/lang/String;ZLjava/lang/String;)V

    :cond_d
    return-void
.end method

.method private a(ILjava/util/List;Ljava/util/Set;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "delete files not recorded for num"

    const-string v1, "FileDiskCache"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_5f

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/iq$a;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/iq$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/iq$1;)V

    invoke-static {v0, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v3, v0

    const/4 v4, 0x0

    :goto_1b
    if-ge v4, v3, :cond_5f

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_5c

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Ljava/util/List;)Z

    move-result v6

    if-nez v6, :cond_5c

    invoke-direct {p0, v5, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/io/File;Ljava/util/Set;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_3b

    add-int/lit8 p1, p1, -0x1

    :cond_3b
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v2

    const/4 v5, 0x1

    aput-object v6, v7, v5

    const-string v6, "cachetype: %s current num: %s"

    invoke-static {v1, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->c:I

    if-gt p1, v6, :cond_5c

    const-string p1, "used num is lower than max num"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v5

    :cond_5c
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_5f
    return v2
.end method

.method private a(JLjava/util/List;Ljava/util/Set;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "delete files not recorded"

    const-string v1, "FileDiskCache"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_5a

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/iq$a;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/iq$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/iq$1;)V

    invoke-static {v0, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v3, v0

    const/4 v4, 0x0

    :goto_1b
    if-ge v4, v3, :cond_5a

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_57

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Ljava/util/List;)Z

    move-result v6

    if-nez v6, :cond_57

    invoke-direct {p0, v5, p4}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/io/File;Ljava/util/Set;)J

    move-result-wide v5

    sub-long/2addr p1, v5

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v2

    const/4 v5, 0x1

    aput-object v6, v7, v5

    const-string v6, "cachetype: %s current size: %s"

    invoke-static {v1, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->b:J

    cmp-long v8, p1, v6

    if-gtz v8, :cond_57

    const-string p1, "used cache space is lower than max size"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v5

    :cond_57
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_5a
    return v2
.end method

.method private static a(Ljava/lang/String;Ljava/util/List;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;",
            ">;)Z"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_24
    return v1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/iq;)J
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/iq;->e()J

    move-result-wide v0

    return-wide v0
.end method

.method private b(ILjava/util/List;Ljava/util/Set;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "delete sorted content resource files for num"

    const-string v1, "FileDiskCache"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_a6

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_11
    :goto_11
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    const/4 v4, 0x0

    if-nez v3, :cond_2f

    const/4 v3, 0x0

    goto :goto_37

    :cond_2f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Ljava/lang/String;)Z

    move-result v3

    :goto_37
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4b

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v5, v7, v4

    const-string v5, "deleteFromSortedContentResources, isAccessed: %s"

    invoke-static {v1, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4b
    if-nez v3, :cond_7f

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_7f

    invoke-direct {p0, v2, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/io/File;Ljava/util/Set;)J

    move-result-wide v2

    const-wide/16 v7, 0x0

    cmp-long v0, v2, v7

    if-lez v0, :cond_5f

    add-int/lit8 p1, p1, -0x1

    :cond_5f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object v2, v3, v6

    const-string v0, "cachetype: %s current num: %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->c:I

    if-gt p1, v0, :cond_11

    const-string p1, "used cache num is lower than max num"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_7f
    if-nez v3, :cond_97

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    aput-object v2, v3, v4

    const-string v2, "file %s not exist, delete table entry"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Z)V

    goto/16 :goto_11

    :cond_97
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v0, v2, v4

    const-string v0, "file %s is using, not delete"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_11

    :cond_a6
    return-void
.end method

.method private b(JLjava/util/List;Ljava/util/Set;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "delete sorted content resource files"

    const-string v1, "FileDiskCache"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_a0

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_11
    :goto_11
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    const/4 v4, 0x0

    if-nez v3, :cond_2f

    const/4 v3, 0x0

    goto :goto_37

    :cond_2f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Ljava/lang/String;)Z

    move-result v3

    :goto_37
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4b

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v5, v7, v4

    const-string v5, "deleteFromSortedContentResources, isAccessed: %s"

    invoke-static {v1, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4b
    if-nez v3, :cond_7a

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_7a

    invoke-direct {p0, v2, p4}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/io/File;Ljava/util/Set;)J

    move-result-wide v2

    sub-long/2addr p1, v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object v2, v3, v6

    const-string v0, "cachetype: %s current size: %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->b:J

    cmp-long v0, p1, v2

    if-gtz v0, :cond_11

    const-string p1, "used cache space is lower than max size"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_7a
    if-nez v3, :cond_91

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    aput-object v2, v3, v4

    const-string v2, "file %s not exist, delete table entry"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Z)V

    goto :goto_11

    :cond_91
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a()Ljava/lang/String;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v0, v2, v4

    const-string v0, "file %s is using, not delete"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_11

    :cond_a0
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/iq;)Lcom/huawei/openalliance/ad/ppskit/ip;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/iq;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->b:J

    return-wide v0
.end method

.method private d()V
    .registers 15

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "clearAllExpiredFiles valid time: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->g:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FileDiskCache"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_af

    array-length v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_24
    if-ge v6, v4, :cond_af

    aget-object v7, v0, v6

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_69

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    iget-wide v12, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->g:J

    sub-long v12, v2, v12

    cmp-long v8, v10, v12

    if-gez v8, :cond_69

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v8, v11, v5

    aput-object v10, v11, v9

    const-string v8, "remove old expired file, modify time: %s file: %s"

    invoke-static {v1, v8, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_69

    const-string v8, "file delete success"

    invoke-static {v1, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Z)V

    :cond_69
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_ab

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v8

    const-string v10, "normal"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_89

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v10, "arzip"

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_97

    :cond_89
    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v8

    const-string v10, "webview_preload"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_ab

    :cond_97
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v8, v9, v5

    const-string v8, "delete file: %s"

    invoke-static {v1, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->h(Ljava/io/File;)V

    :cond_ab
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_24

    :cond_af
    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/iq;)I
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/iq;->f()I

    move-result p0

    return p0
.end method

.method private e()J
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_1f

    array-length v3, v0

    const/4 v4, 0x0

    :goto_c
    if-ge v4, v3, :cond_1f

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v5, v1

    move-wide v1, v5

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_1f
    return-wide v1
.end method

.method private e(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iq$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iq$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/iq;Ljava/lang/String;)V

    const/16 p1, 0xa

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method private f()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iq;->a([Ljava/io/File;)I

    move-result v0

    return v0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/iq;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->c:I

    return p0
.end method


# virtual methods
.method public a()Ljava/io/File;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    return-object v0
.end method

.method public a(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "FileDiskCache"

    const-string v2, "set max num: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->c:I

    return-void
.end method

.method public a(J)V
    .registers 6

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "FileDiskCache"

    const-string v2, "set max size: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->b:J

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ip;)V
    .registers 2

    if-eqz p1, :cond_4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->f:Lcom/huawei/openalliance/ad/ppskit/ip;

    :cond_4
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/is;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/io/File;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_1b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/is;->a(Ljava/lang/String;J)V

    :cond_1b
    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_14

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/is;->a(Ljava/lang/String;I)V

    :cond_14
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/io/File;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "put file: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FileDiskCache"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_41

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/io/File;->setLastModified(J)Z

    move-result p2

    if-eqz p3, :cond_2d

    invoke-virtual {p3, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a(J)V

    :cond_2d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "set last modify result: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V

    :cond_41
    if-eqz p3, :cond_4e

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->g()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_4e

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iq;->e(Ljava/lang/String;)V

    return-void

    :cond_4e
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iq;->e(Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;)I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/is;->a(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->b:J

    return-wide v0
.end method

.method public b(J)V
    .registers 5

    const-wide/32 v0, 0xea60

    mul-long p1, p1, v0

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->g:J

    return-void
.end method

.method public b(Ljava/lang/String;I)V
    .registers 5

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->e:Lcom/huawei/openalliance/ad/ppskit/is;

    if-eqz v0, :cond_14

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/is;->b(Ljava/lang/String;I)V

    :cond_14
    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->c:I

    return v0
.end method

.method public c(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_7
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_b} :catch_c

    return-object p1

    :catch_c
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "getFilePath "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "FileDiskCache"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, ""

    return-object p1
.end method

.method public d(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "remove key "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FileDiskCache"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq;->d:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iq$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iq$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iq;Ljava/lang/String;)V

    const/16 p1, 0xa

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iq.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iq$1)
.class Lcom/huawei/openalliance/ad/ppskit/iq$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/iq;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iq;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$1;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iq$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iq$1;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$1;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Lcom/huawei/openalliance/ad/ppskit/iq;Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iq.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.iq$2)
.class Lcom/huawei/openalliance/ad/ppskit/iq$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/iq;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iq;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->a:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_12
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Lcom/huawei/openalliance/ad/ppskit/iq;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/iq;->b(Lcom/huawei/openalliance/ad/ppskit/iq;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/iq;->c(Lcom/huawei/openalliance/ad/ppskit/iq;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/iq;->d(Lcom/huawei/openalliance/ad/ppskit/iq;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x3

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v3, v7, v8

    const/4 v3, 0x1

    aput-object v4, v7, v3

    const/4 v4, 0x2

    aput-object v5, v7, v4

    const-string v5, "FileDiskCache"

    const-string v9, "cacheType: %s current used size: %s maxSize: %s"

    invoke-static {v5, v9, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/iq;->d(Lcom/huawei/openalliance/ad/ppskit/iq;)J

    move-result-wide v9

    cmp-long v7, v1, v9

    if-lez v7, :cond_57

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v7, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Lcom/huawei/openalliance/ad/ppskit/iq;JLjava/util/Set;)V

    :cond_57
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/iq;->e(Lcom/huawei/openalliance/ad/ppskit/iq;)I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/iq;->c(Lcom/huawei/openalliance/ad/ppskit/iq;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v9, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v9}, Lcom/huawei/openalliance/ad/ppskit/iq;->f(Lcom/huawei/openalliance/ad/ppskit/iq;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v2, v6, v8

    aput-object v7, v6, v3

    aput-object v9, v6, v4

    const-string v2, "cacheType: %s current used num: %s maxNum: %s"

    invoke-static {v5, v2, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/iq;->f(Lcom/huawei/openalliance/ad/ppskit/iq;)I

    move-result v2

    if-le v1, v2, :cond_8f

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iq$2;->b:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-static {v2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Lcom/huawei/openalliance/ad/ppskit/iq;ILjava/util/Set;)V

    :cond_8f
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iq.a (com.huawei.openalliance.ad.ppskit.iq$a)
.class Lcom/huawei/openalliance/ad/ppskit/iq$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iq$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/iq$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/io/File;Ljava/io/File;)I
    .registers 5

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    sub-long/2addr v0, p1

    long-to-int p1, v0

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/io/File;

    check-cast p2, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq$a;->a(Ljava/io/File;Ljava/io/File;)I

    move-result p1

    return p1
.end method

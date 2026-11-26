###### Class com.huawei.openalliance.ad.ppskit.sw (com.huawei.openalliance.ad.ppskit.sw)
.class public Lcom/huawei/openalliance/ad/ppskit/sw;
.super Lcom/huawei/openalliance/ad/ppskit/te;


# static fields
.field private static final i:Ljava/lang/String; = "ARContentProcessor"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;ZI)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;ZI)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;Ljava/util/List;ZI)V

    const/4 p1, 0x0

    if-eqz p2, :cond_b

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    goto :goto_c

    :cond_b
    const/4 p2, 0x0

    :goto_c
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    const/4 p4, 0x2

    new-array p4, p4, [Ljava/lang/Object;

    aput-object p2, p4, p1

    const/4 p1, 0x1

    aput-object p3, p4, p1

    const-string p1, "ARContentProcessor"

    const-string p2, "ARContentProcessor - content records size: %d isPreContent: %s"

    invoke-static {p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Z)Z
    .registers 8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v0

    const-string v1, "ARContentProcessor"

    const/4 v2, 0x0

    if-nez v0, :cond_f

    const-string p1, "xrFile Path not exist"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_f
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    const-string v4, "ar"

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    :try_start_17
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "arzip"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_8c

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_4e

    goto :goto_8c

    :cond_4e
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_62

    const-string p1, "unzip file dir is empty"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :catch_5e
    move-exception p1

    goto :goto_92

    :catch_60
    move-exception p1

    goto :goto_a4

    :cond_62
    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_6a} :catch_60
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_6a} :catch_5e

    if-eqz v0, :cond_6d

    return v2

    :cond_6d
    const/4 v0, 0x1

    if-eqz p2, :cond_8b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p2

    invoke-virtual {p0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Z)Z

    move-result p2

    if-nez p2, :cond_80

    const-string p1, "checkbgFil false"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_80
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Z)Z

    move-result p1

    if-nez p1, :cond_8b

    return v2

    :cond_8b
    return v0

    :cond_8c
    :goto_8c
    :try_start_8c
    const-string p1, "unzip file not exist or is not directory"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_91} :catch_60
    .catch Ljava/lang/Exception; {:try_start_8c .. :try_end_91} :catch_5e

    return v2

    :goto_92
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Exception ar content is not prepared:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :goto_a4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "IOException ar content is not prepared:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)Z
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string p1, "ARContentProcessor"

    const-string p2, "xRInfos is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1e
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;

    invoke-direct {p0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sw;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Z)Z

    move-result v0

    if-nez v0, :cond_22

    return v1

    :cond_35
    const/4 p1, 0x1

    return p1
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)V
    .registers 13

    const-string v0, "ARContentProcessor"

    if-nez p1, :cond_a

    const-string p1, "downloadOneArContent, contentRecord in null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/te;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)Z

    move-result p1

    if-eqz p1, :cond_3a

    const/4 p1, 0x1

    invoke-direct {p0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/sw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)Z

    move-result p1

    if-eqz p1, :cond_3a

    const-string p1, "down load ar xrfile success"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget p1, v1, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/16 p2, 0x3c

    if-eq p1, p2, :cond_3a

    iget-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Ljava/util/List;)V

    iget-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string p1, "ar xrfile insert Or Update Content"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3a
    return-void
.end method


# virtual methods
.method public a(JI)V
    .registers 11

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "deal Ar contents start, adtype is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ARContentProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->a:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_23

    const-string p1, "deal Ar contents, content records is empty"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-object v1, p0

    move-wide v3, p1

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/sw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)V

    goto :goto_2f

    :cond_43
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)V
    .registers 14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    const-string v1, "ARContentProcessor"

    if-eqz v0, :cond_d1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto/16 :goto_d1

    :cond_18
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x3

    const/4 v4, 0x2

    if-eq v0, v2, :cond_3d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v0

    if-ne v0, v4, :cond_28

    goto :goto_3d

    :cond_28
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v0

    if-ne v0, v3, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object v0

    :goto_34
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    goto :goto_44

    :cond_37
    const-string p1, "api ver can not be identified"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3d
    :goto_3d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    goto :goto_34

    :goto_44
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/sw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v0, v3, v7

    aput-object v5, v3, v2

    aput-object v6, v3, v4

    const-string v4, "downloadOneArContent: %s xrfile isExist: %s isPreContent: %s"

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    const-string v3, "ar"

    if-nez v1, :cond_ab

    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/sw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)Z

    move-result p2

    const-string p3, "xRInfoList"

    if-eqz p2, :cond_95

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object p4

    invoke-static {p2, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Ljava/util/List;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_95
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h(Ljava/util/List;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Ljava/lang/String;)V

    return-void

    :cond_ab
    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/sw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)Z

    move-result v1

    if-eqz v1, :cond_cd

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/16 v2, 0x3c

    if-eq v1, v2, :cond_cd

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "updateTime"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v2, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_cd
    invoke-direct/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/sw;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)V

    return-void

    :cond_d1
    :goto_d1
    const-string p1, "XRInfoList is null, is not ar ad"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

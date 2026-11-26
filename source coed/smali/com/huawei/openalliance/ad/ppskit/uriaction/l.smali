###### Class com.huawei.openalliance.ad.ppskit.uriaction.l (com.huawei.openalliance.ad.ppskit.uriaction.l)
.class public Lcom/huawei/openalliance/ad/ppskit/uriaction/l;
.super Lcom/huawei/openalliance/ad/ppskit/xe;


# static fields
.field private static final b:Ljava/lang/String; = "OpenArAction"


# instance fields
.field a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/lang/String;

.field private g:Z

.field private h:Lcom/huawei/openalliance/ad/ppskit/ay;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xe;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->f:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->g:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->a:Ljava/util/Map;

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    const/4 v0, 0x0

    if-nez p2, :cond_15

    return-object v0

    :cond_15
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_33

    array-length p1, p2

    :goto_1d
    if-ge v2, p1, :cond_4a

    aget-object v1, p2, v2

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    :cond_33
    array-length v1, p2

    :goto_34
    if-ge v2, v1, :cond_4a

    aget-object v3, p2, v2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_47

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_47
    add-int/lit8 v2, v2, 0x1

    goto :goto_34

    :cond_4a
    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Z
    .registers 7

    const-string v0, "OpenArAction"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    const-string v4, "ar"

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    :try_start_12
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "arzip"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_69

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_49

    goto :goto_69

    :cond_49
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    const-string p1, "unzip file dir is empty"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :catch_59
    move-exception p1

    goto :goto_6f

    :catch_5b
    move-exception p1

    goto :goto_81

    :cond_5d
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8c

    const/4 p1, 0x1

    return p1

    :cond_69
    :goto_69
    const-string p1, "unzip file not exist or is not directory"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6e
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_6e} :catch_5b
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_6e} :catch_59

    return v2

    :goto_6f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Exception ar content is not prepared:"

    :goto_79
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8c

    :goto_81
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "IOException ar content is not prepared:"

    goto :goto_79

    :cond_8c
    :goto_8c
    return v2
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 6

    const-string v0, "arDetail"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->f:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->g:Z

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->a:Ljava/util/Map;

    invoke-static {v0, p1, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/o;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;ZLjava/util/Map;)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public a()Z
    .registers 6

    const-string v0, "xrKitNoExist"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v2, "OpenArAction"

    if-nez v1, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v4, "contentNull"

    invoke-interface {v0, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string v0, "contentRecord is null"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0

    :cond_21
    :try_start_21
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->Q(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_40

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v1, v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string v1, "Xr kit IS NOT EXIST"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0
    :try_end_3f
    .catchall {:try_start_21 .. :try_end_3f} :catchall_f1

    return v0

    :cond_40
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-nez v0, :cond_61

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v4, "metaDataNull"

    invoke-interface {v0, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string v0, "metaData is null"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0

    :cond_61
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_84

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v4, "xrInfosNull"

    invoke-interface {v0, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string v0, "xrInfos is null"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0

    :cond_84
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d8

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9d

    goto :goto_d8

    :cond_9d
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cc

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Z

    move-result v1

    if-nez v1, :cond_a1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v4, "arContentNoPrepared"

    invoke-interface {v0, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string v0, "ar content is not prepared"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0

    :cond_cc
    const-string v0, "handle AR Activity action"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    return v0

    :cond_d8
    :goto_d8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v4, "arEngineorXrKitNoExist"

    invoke-interface {v0, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string v0, "arEngine or xrKit not exist"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0

    :catchall_f1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v1, v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string v0, "XrKitFeatureFactory IS NOT EXIST"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xe;->c()Z

    move-result v0

    return v0
.end method

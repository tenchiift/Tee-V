###### Class com.huawei.openalliance.ad.ppskit.bo (com.huawei.openalliance.ad.ppskit.bo)
.class public Lcom/huawei/openalliance/ad/ppskit/bo;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field public static final b:I = 0xa

.field private static final c:Ljava/lang/String; = "CmdArContentVertify"

.field private static final d:Ljava/lang/String; = "1"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "arContentVertify"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    array-length p1, p2

    :goto_19
    if-ge v1, p1, :cond_46

    aget-object v0, p2, v1

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_2f
    array-length v0, p2

    :goto_30
    if-ge v1, v0, :cond_46

    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_43
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    :cond_46
    const-string p1, "CmdArContentVertify"

    const-string p2, "checkArModelFileValid failed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Z
    .registers 7

    const-string v0, "CmdArContentVertify"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    const-string v3, "ar"

    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    :try_start_10
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "arzip"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_47

    goto :goto_65

    :cond_47
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    const-string p1, "unzip file dir is empty"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :catchall_57
    move-exception p1

    goto :goto_6b

    :cond_59
    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/bo;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_7c

    const/4 p1, 0x1

    return p1

    :cond_65
    :goto_65
    const-string p1, "unzip file not exist or is not directory"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_10 .. :try_end_6a} :catchall_57

    return v2

    :goto_6b
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Exception ar content is not prepared:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7c
    return v2
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const-string p3, "xrKitNoExist"

    const-string v0, "CmdArContentVertify"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p4, "content"

    invoke-virtual {v1, p4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "contentNull"

    if-eqz v2, :cond_18

    return-object v3

    :cond_18
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c()I

    move-result v2

    const/16 v4, 0xa

    if-ge v2, v4, :cond_29

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_29

    const-string p1, "EmuiUnsupport"

    return-object p1

    :cond_29
    :try_start_29
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->Q(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_35

    const-string p1, "Xr kit IS NOT EXIST"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_34} :catch_9f

    return-object p3

    :cond_35
    invoke-static {p1, p2, p4, v1}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p2

    if-nez p2, :cond_41

    const-string p1, "contentRecord is not exist"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :cond_41
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p2

    if-nez p2, :cond_4f

    const-string p1, "metaData is not exist"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "metaDataNull"

    return-object p1

    :cond_4f
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p3

    if-eqz p3, :cond_61

    const-string p1, "xrInfoList is not exist"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "xrInfosNull"

    return-object p1

    :cond_61
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p4

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_97

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_76

    goto :goto_97

    :cond_76
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_7a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_94

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/bo;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Z

    move-result p3

    if-nez p3, :cond_7a

    const-string p1, "ar Content is not prepared"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "arContentNoPrepared"

    return-object p1

    :cond_94
    const-string p1, "1"

    return-object p1

    :cond_97
    :goto_97
    const-string p1, "arEngine or xrKit not exist"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "arEngineorXrKitNoExist"

    return-object p1

    :catch_9f
    const-string p1, "XrKitFeatureFactory IS NOT EXIST"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p3
.end method

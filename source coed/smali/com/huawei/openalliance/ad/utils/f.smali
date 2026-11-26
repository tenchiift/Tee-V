###### Class com.huawei.openalliance.ad.utils.f (com.huawei.openalliance.ad.utils.f)
.class public Lcom/huawei/openalliance/ad/utils/f;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "ApkUtil"

.field private static final V:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/utils/f;->V:Ljava/util/Map;

    const-string v1, "b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "com.huawei.hwid"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "e49d5c2c0e11b3b1b96ca56c6de2a14ec7dab5ccc3b5f300d03e5b4dba44f539"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "com.huawei.hms"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "3517262215d8d3008cbf888750b6418edc4d562ac33ed6874e0d73aba667bc3c"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "com.huawei.hwid.tv"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/f;->F(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    if-eqz p0, :cond_13

    array-length p1, p0

    if-nez p1, :cond_a

    goto :goto_13

    :cond_a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/at;->Code([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/v;->Code([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    :goto_13
    const/4 p0, 0x0

    return-object p0
.end method

.method public static C(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/f;->B(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/huawei/openalliance/ad/utils/f;->V:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/utils/f;->Code(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static Code()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-le v0, v1, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/f;->V()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method

.method public static Code(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "openApp intent"

    const-string v1, "ApkUtil"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    if-eqz v2, :cond_31

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_15

    return v0

    :cond_15
    instance-of p2, p0, Landroid/app/Activity;

    if-nez p2, :cond_1e

    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_1e
    sget-object p2, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_26
    .catch Landroid/content/ActivityNotFoundException; {:try_start_8 .. :try_end_26} :catch_2e
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_26} :catch_28

    const/4 p0, 0x1

    return p0

    :catch_28
    const-string p0, "handle intent url fail"

    :goto_2a
    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_31

    :catch_2e
    const-string p0, "activity not exist"

    goto :goto_2a

    :cond_31
    :goto_31
    return v0
.end method

.method private static Code(Landroid/content/Intent;Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x1

    if-eqz p0, :cond_23

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_23

    :cond_a
    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_23

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_23

    invoke-virtual {p1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    return p0

    :cond_23
    :goto_23
    return v0
.end method

.method public static Code(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "com.huawei.hwid"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "com.huawei.hms"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "com.huawei.hwid.tv"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method

.method private static Code(Ljava/util/List;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;)Z"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x1

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v2, v2, Landroid/content/pm/ActivityInfo;->exported:Z

    if-nez v2, :cond_d

    const/4 v0, 0x0

    goto :goto_d

    :cond_21
    return v0
.end method

.method private static Code(Ljava/util/List;Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_22

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_22

    :cond_a
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_22
    :goto_22
    return v0
.end method

.method private static F(Landroid/content/Context;Ljava/lang/String;)[B
    .registers 8

    const-string v0, "ApkUtil"

    const-string v1, "getPackageSignatureBytes RuntimeException:"

    const-string v2, "getPackageSignatureBytes Exception:"

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_47

    const/16 v5, 0x40

    invoke-virtual {p0, p1, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_47

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length p1, p0

    if-lez p1, :cond_47

    aget-object p0, p0, v3

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-direct {p1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_26} :catch_45
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_26} :catch_43
    .catchall {:try_start_8 .. :try_end_26} :catchall_41

    :try_start_26
    const-string p0, "X.509"

    invoke-static {p0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p0

    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p0
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_34} :catch_3e
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_34} :catch_3b
    .catchall {:try_start_26 .. :try_end_34} :catchall_38

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    return-object p0

    :catchall_38
    move-exception p0

    move-object v4, p1

    goto :goto_70

    :catch_3b
    move-exception p0

    move-object v4, p1

    goto :goto_4b

    :catch_3e
    move-exception p0

    move-object v4, p1

    goto :goto_5b

    :catchall_41
    move-exception p0

    goto :goto_70

    :catch_43
    move-exception p0

    goto :goto_4b

    :catch_45
    move-exception p0

    goto :goto_5b

    :cond_47
    :goto_47
    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    goto :goto_68

    :goto_4b
    :try_start_4b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_57
    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_47

    :goto_5b
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_67
    .catchall {:try_start_4b .. :try_end_67} :catchall_41

    goto :goto_57

    :goto_68
    const-string p0, "Failed to get application signature certificate fingerprint."

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-array p0, v3, [B

    return-object p0

    :goto_70
    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static I(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, "com.huawei.hwid"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-object v0

    :cond_9
    const-string v1, "com.huawei.hms"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    return-object v1

    :cond_12
    const-string v1, "com.huawei.hwid.tv"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    return-object v1

    :cond_1b
    return-object v0
.end method

.method public static I(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "ApkUtil"

    const-string v1, "open app main page"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_15

    return v1

    :cond_15
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1e

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_1e
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    sget-object p1, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0

    :cond_2b
    return v1
.end method

.method public static S(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 5

    const-string v0, "ApkUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_11

    const-string p0, "pm is null"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :catchall_f
    move-exception p0

    goto :goto_18

    :cond_11
    const/16 v2, 0x80

    invoke-virtual {p0, p1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    return-object p0

    :goto_18
    const-string p1, "getApplicationInfo "

    invoke-static {p1, v0, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method public static V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .registers 6

    const-string v0, "ApkUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    return-object v1

    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_62

    invoke-static {p1}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-static {p1, v2}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_20

    return-object v1

    :cond_20
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_29

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :cond_29
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_3b

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, p2, v2}, Landroid/content/Intent;->setDataAndTypeAndNormalize(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    :cond_3b
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->Code(Ljava/util/List;)Z

    move-result p2

    if-nez p2, :cond_4c

    const-string p0, "parseAndCheckIntent, activity not exists or not exported."

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_4c
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_58

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/f;->Code()Z

    move-result p0
    :try_end_56
    .catch Ljava/net/URISyntaxException; {:try_start_3 .. :try_end_56} :catch_5f
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_56} :catch_59

    if-nez p0, :cond_62

    :cond_58
    return-object p1

    :catch_59
    const-string p0, "handle intent url fail"

    :goto_5b
    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_62

    :catch_5f
    const-string p0, "parseAndCheckIntent, parse uri fail"

    goto :goto_5b

    :cond_62
    :goto_62
    return-object v1
.end method

.method public static V(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;
    .registers 5

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    const-string v1, "ApkUtil"

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string v2, "getPackageInfo, packageName:%s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_13
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1b

    return-object v2

    :cond_1b
    if-eqz p0, :cond_33

    :try_start_1d
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_33

    const/16 v0, 0x80

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0
    :try_end_29
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1d .. :try_end_29} :catch_30
    .catchall {:try_start_1d .. :try_end_29} :catchall_2a

    return-object p0

    :catchall_2a
    const-string p0, "getPackageInfo Exception"

    :goto_2c
    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    :catch_30
    const-string p0, "getPackageInfo NameNotFoundException"

    goto :goto_2c

    :cond_33
    :goto_33
    return-object v2
.end method

.method public static V(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    return-object v2

    :cond_c
    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/f;->B(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcom/huawei/openalliance/ad/utils/f;->V:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/utils/f;->Code(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1f

    return-object v0

    :cond_1f
    return-object v2
.end method

.method public static V()Z
    .registers 4

    :try_start_0
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/utils/AdsCoreScopeUtil;

    const-string v1, "isScopePrime"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return v0

    :catchall_14
    const-string v0, "AdsCoreScopeUtil wrapper not found"

    const-string v1, "ApkUtil"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "is prime sdk: %s."

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3
.end method

.method public static Z(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5

    const-string v0, "getAppVersionCode fail"

    const-string v1, "ApkUtil"

    const/4 v2, 0x0

    :try_start_5
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-nez p0, :cond_c

    return v2

    :cond_c
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_e
    .catch Landroid/util/AndroidRuntimeException; {:try_start_5 .. :try_end_e} :catch_f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_e} :catch_f

    return p0

    :catch_f
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

###### Class com.huawei.openalliance.ad.constant.cu (com.huawei.openalliance.ad.constant.cu)
.class public Lcom/huawei/openalliance/ad/constant/cu;
.super Ljava/lang/Object;


# static fields
.field private static final B:Ljava/lang/String; = "com.huawei.fastapp.dev"

.field private static final C:[Ljava/lang/String;

.field private static final Code:Ljava/lang/String; = "WhiteListPkgList"

.field private static final D:Ljava/lang/String; = "com.huawei.browser"

.field private static final F:[Ljava/lang/String;

.field private static final I:[Ljava/lang/String;

.field private static final L:[Ljava/lang/String;

.field private static final S:Ljava/lang/String; = "com.hihonor.fastapp"

.field private static final V:Ljava/lang/String; = "com.huawei.appmarket"

.field private static final Z:Ljava/lang/String; = "com.huawei.fastapp"

.field private static final a:Ljava/lang/String; = "com.hicloud.browser"

.field private static final b:[Ljava/lang/String;

.field private static final c:Ljava/lang/String; = "com.android.browser"

.field private static final d:[Ljava/lang/String;

.field private static final e:Ljava/lang/String; = "com.hihonor.browser"

.field private static final f:[Ljava/lang/String;

.field private static final g:Ljava/util/Map;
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

.field private static final h:Ljava/lang/String; = "com.petal.litegames"

.field private static final i:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const-string v0, "ffe391e0ea186d0734ed601e4e70e3224b7309d48e2075bac46d8c667eae7212"

    const-string v1, "3baf59a2e5331c30675fab35ff5fff0d116142d3d4664f1c3cb804068b40614f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/constant/cu;->I:[Ljava/lang/String;

    const-string v1, "59321357AB0A6BACBE3D32665B0084DCBB709B1D234EC684431AAEC5A0F0B8B1"

    const-string v2, "b92825c2bd5d6d6d1e7f39eecd17843b7d9016f611136b75441bc6f4d3f00f05"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/huawei/openalliance/ad/constant/cu;->C:[Ljava/lang/String;

    const-string v3, "8f7dad6b598fa1d5f4c3164f7de6169ca173cf1c7e984e0fd5073ce632e4dbde"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/huawei/openalliance/ad/constant/cu;->F:[Ljava/lang/String;

    const-string v4, "1e3eee2a88a6df75fb4af56adc8373bb818f3cb90a4935c7821582b8cebb694c"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/huawei/openalliance/ad/constant/cu;->L:[Ljava/lang/String;

    const-string v6, "7d7408a30409cf10b80f4186267ee050e6b4ca50648abec8c2763cb51b901fa3"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcom/huawei/openalliance/ad/constant/cu;->b:[Ljava/lang/String;

    const-string v7, "bbe2ff269828a0d922498ee87f65afe769c27d62f489d5c19b9cc6c444c80811"

    const-string v8, "d8a4db56b7ebc39fe5f3004215f0e0decb43b9cfcbe9b2d948383fedd434e7d9"

    filled-new-array {v7, v8, v4}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/huawei/openalliance/ad/constant/cu;->d:[Ljava/lang/String;

    const-string v7, "22dcb04cfaa28f382b613794eba4441a8bcb1dbc8576776f1b1e6a457b00d449"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    sput-object v7, Lcom/huawei/openalliance/ad/constant/cu;->f:[Ljava/lang/String;

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    sput-object v8, Lcom/huawei/openalliance/ad/constant/cu;->g:Ljava/util/Map;

    const-string v9, "A9436644E0BD71FF512C63839F8AC27114399F36956958688555DFCC63257EDE"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    sput-object v9, Lcom/huawei/openalliance/ad/constant/cu;->i:[Ljava/lang/String;

    const-string v10, "com.hihonor.browser"

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v8, v10, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "com.android.browser"

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v8, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "com.huawei.browser"

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v8, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "com.huawei.appmarket"

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v8, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v2, "com.huawei.hwid"

    invoke-interface {v8, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "3517262215d8d3008cbf888750b6418edc4d562ac33ed6874e0d73aba667bc3c"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v2, "com.huawei.hwid.tv"

    invoke-interface {v8, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "e49d5c2c0e11b3b1b96ca56c6de2a14ec7dab5ccc3b5f300d03e5b4dba44f539"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v2, "com.huawei.hms"

    invoke-interface {v8, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.huawei.fastapp"

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v8, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.huawei.fastapp.dev"

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v8, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.hihonor.fastapp"

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v8, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.hicloud.browser"

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v8, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.petal.litegames"

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v8, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/constant/cu;->Code(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/constant/cu;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_b
    return v0
.end method

.method public static Code(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1a

    :cond_d
    sget-object v0, Lcom/huawei/openalliance/ad/constant/cu;->g:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/constant/cu;->Code(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1a
    :goto_1a
    const-string p0, "WhiteListPkgList"

    const-string p1, "inWhiteList invalid input"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static Code(Ljava/util/List;Ljava/lang/String;)Z
    .registers 3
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

    if-eqz p0, :cond_1a

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private static V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ec;->Code()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "WhiteListPkgList"

    const/4 v2, 0x0

    if-eqz v0, :cond_17

    const-string p0, "inTrustAppList trustAppList is empty"

    :goto_13
    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_17
    const-class v0, Lcom/huawei/openalliance/ad/beans/metadata/b;

    new-array v3, v2, [Ljava/lang/Class;

    invoke-static {p0, v0, v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/beans/metadata/b;

    if-nez p0, :cond_26

    const-string p0, "inTrustAppList toObjectNoException is null"

    goto :goto_13

    :cond_26
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/b;->Code()Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_2f

    const-string p0, "inTrustAppList map is null"

    goto :goto_13

    :cond_2f
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-nez p0, :cond_3a

    const-string p0, "inTrustAppList signList is null"

    goto :goto_13

    :cond_3a
    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/constant/cu;->Code(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

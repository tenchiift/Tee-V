###### Class com.huawei.hms.ads.jp (com.huawei.hms.ads.jp)
.class public final enum Lcom/huawei/hms/ads/jp;
.super Ljava/lang/Enum;


# static fields
.field public static final enum B:Lcom/huawei/hms/ads/jp;

.field public static final enum C:Lcom/huawei/hms/ads/jp;

.field public static final enum Code:Lcom/huawei/hms/ads/jp;

.field public static final enum D:Lcom/huawei/hms/ads/jp;

.field public static final enum F:Lcom/huawei/hms/ads/jp;

.field public static final enum I:Lcom/huawei/hms/ads/jp;

.field public static final enum S:Lcom/huawei/hms/ads/jp;

.field public static final enum V:Lcom/huawei/hms/ads/jp;

.field public static final enum Z:Lcom/huawei/hms/ads/jp;

.field private static final synthetic a:[Lcom/huawei/hms/ads/jp;


# instance fields
.field private L:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 20

    new-instance v0, Lcom/huawei/hms/ads/jp;

    const-string v1, "back"

    const-string v2, "BACK"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/huawei/hms/ads/jp;->Code:Lcom/huawei/hms/ads/jp;

    new-instance v1, Lcom/huawei/hms/ads/jp;

    const-string v2, "forward"

    const-string v4, "FORWARD"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lcom/huawei/hms/ads/jp;->V:Lcom/huawei/hms/ads/jp;

    new-instance v2, Lcom/huawei/hms/ads/jp;

    const-string v4, "savePage"

    const-string v6, "SAVE_PAGE"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lcom/huawei/hms/ads/jp;->I:Lcom/huawei/hms/ads/jp;

    new-instance v4, Lcom/huawei/hms/ads/jp;

    const-string v6, "refresh"

    const-string v8, "REFRESH"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lcom/huawei/hms/ads/jp;->Z:Lcom/huawei/hms/ads/jp;

    new-instance v6, Lcom/huawei/hms/ads/jp;

    const-string v8, "addTo"

    const-string v10, "ADD_TO"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lcom/huawei/hms/ads/jp;->B:Lcom/huawei/hms/ads/jp;

    new-instance v8, Lcom/huawei/hms/ads/jp;

    const-string v10, "findInPage"

    const-string v12, "FIND_IN_PAGE"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lcom/huawei/hms/ads/jp;->C:Lcom/huawei/hms/ads/jp;

    new-instance v10, Lcom/huawei/hms/ads/jp;

    const-string v12, "translate"

    const-string v14, "TRANSLATE"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lcom/huawei/hms/ads/jp;->S:Lcom/huawei/hms/ads/jp;

    new-instance v12, Lcom/huawei/hms/ads/jp;

    const-string v14, "openInBrowser"

    const/16 v16, 0x0

    const-string v3, "OPEN_IN_BROWSER"

    const/16 v17, 0x1

    const/4 v5, 0x7

    invoke-direct {v12, v3, v5, v14}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lcom/huawei/hms/ads/jp;->F:Lcom/huawei/hms/ads/jp;

    new-instance v3, Lcom/huawei/hms/ads/jp;

    const-string v14, "none"

    const/16 v18, 0x7

    const-string v5, "NONE"

    const/16 v19, 0x2

    const/16 v7, 0x8

    invoke-direct {v3, v5, v7, v14}, Lcom/huawei/hms/ads/jp;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lcom/huawei/hms/ads/jp;->D:Lcom/huawei/hms/ads/jp;

    const/16 v5, 0x9

    new-array v5, v5, [Lcom/huawei/hms/ads/jp;

    aput-object v0, v5, v16

    aput-object v1, v5, v17

    aput-object v2, v5, v19

    aput-object v4, v5, v9

    aput-object v6, v5, v11

    aput-object v8, v5, v13

    aput-object v10, v5, v15

    aput-object v12, v5, v18

    aput-object v3, v5, v7

    sput-object v5, Lcom/huawei/hms/ads/jp;->a:[Lcom/huawei/hms/ads/jp;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/huawei/hms/ads/jp;->L:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/hms/ads/jp;
    .registers 2

    const-class v0, Lcom/huawei/hms/ads/jp;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/hms/ads/jp;

    return-object p0
.end method

.method public static values()[Lcom/huawei/hms/ads/jp;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/jp;->a:[Lcom/huawei/hms/ads/jp;

    invoke-virtual {v0}, [Lcom/huawei/hms/ads/jp;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/hms/ads/jp;

    return-object v0
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jp;->L:Ljava/lang/String;

    return-object v0
.end method

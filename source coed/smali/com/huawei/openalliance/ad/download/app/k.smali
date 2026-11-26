###### Class com.huawei.openalliance.ad.download.app.k (com.huawei.openalliance.ad.download.app.k)
.class public final enum Lcom/huawei/openalliance/ad/download/app/k;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/download/app/k;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum B:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum C:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum Code:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum D:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum F:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum I:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum L:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum S:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum V:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum Z:Lcom/huawei/openalliance/ad/download/app/k;

.field public static final enum a:Lcom/huawei/openalliance/ad/download/app/k;

.field private static final synthetic b:[Lcom/huawei/openalliance/ad/download/app/k;


# direct methods
.method static constructor <clinit>()V
    .registers 23

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v1, "DOWNLOAD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v3, "WAITING_FOR_WIFI"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/download/app/k;->V:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v3, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v5, "WAITING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/download/app/k;->I:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v5, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v7, "DOWNLOADING"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v7, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v9, "PAUSE"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v9, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v11, "RESUME"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/huawei/openalliance/ad/download/app/k;->C:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v11, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v13, "DOWNLOADED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/huawei/openalliance/ad/download/app/k;->S:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v13, Lcom/huawei/openalliance/ad/download/app/k;

    const-string v15, "DOWNLOADFAILED"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/huawei/openalliance/ad/download/app/k;->F:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v15, Lcom/huawei/openalliance/ad/download/app/k;

    const/16 v17, 0x7

    const-string v2, "INSTALLING"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/huawei/openalliance/ad/download/app/k;->D:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v2, Lcom/huawei/openalliance/ad/download/app/k;

    const/16 v19, 0x8

    const-string v4, "INSTALL"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    new-instance v4, Lcom/huawei/openalliance/ad/download/app/k;

    const/16 v21, 0x9

    const-string v6, "INSTALLED"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Lcom/huawei/openalliance/ad/download/app/k;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    const/16 v6, 0xb

    new-array v6, v6, [Lcom/huawei/openalliance/ad/download/app/k;

    aput-object v0, v6, v16

    aput-object v1, v6, v18

    aput-object v3, v6, v20

    aput-object v5, v6, v22

    aput-object v7, v6, v10

    aput-object v9, v6, v12

    aput-object v11, v6, v14

    aput-object v13, v6, v17

    aput-object v15, v6, v19

    aput-object v2, v6, v21

    aput-object v4, v6, v8

    sput-object v6, Lcom/huawei/openalliance/ad/download/app/k;->b:[Lcom/huawei/openalliance/ad/download/app/k;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/app/k;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/download/app/k;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/download/app/k;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->b:[Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/download/app/k;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/download/app/k;

    return-object v0
.end method

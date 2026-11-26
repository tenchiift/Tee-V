###### Class com.huawei.openalliance.ad.ppskit.download.app.AppStatus (com.huawei.openalliance.ad.ppskit.download.app.AppStatus)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum DOWNLOADED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum DOWNLOADFAILED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum DOWNLOADING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum INSTALL:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum INSTALLING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum RESUME:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field public static final enum WAITING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 21

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v1, "DOWNLOAD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v3, "WAITING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->WAITING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v5, "DOWNLOADING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOADING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v7, "PAUSE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v9, "RESUME"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->RESUME:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v9, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v11, "DOWNLOADED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOADED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v11, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v13, "DOWNLOADFAILED"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOADFAILED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v13, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const-string v15, "INSTALLING"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v15, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/16 v17, 0x7

    const-string v2, "INSTALL"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALL:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/16 v19, 0x8

    const-string v4, "INSTALLED"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/16 v4, 0xa

    new-array v4, v4, [Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    aput-object v0, v4, v16

    aput-object v1, v4, v18

    aput-object v3, v4, v20

    aput-object v5, v4, v8

    aput-object v7, v4, v10

    aput-object v9, v4, v12

    aput-object v11, v4, v14

    aput-object v13, v4, v17

    aput-object v15, v4, v19

    aput-object v2, v4, v6

    sput-object v4, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->$VALUES:[Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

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

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->$VALUES:[Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object v0
.end method

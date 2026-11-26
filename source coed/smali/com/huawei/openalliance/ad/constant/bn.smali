###### Class com.huawei.openalliance.ad.constant.bn (com.huawei.openalliance.ad.constant.bn)
.class public Lcom/huawei/openalliance/ad/constant/bn;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "PlacementPlayState"


# instance fields
.field private final I:[B

.field private V:Lcom/huawei/openalliance/ad/constant/bn$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/constant/bn;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/constant/bn;->I:[B

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/constant/bn$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/constant/bn;->I:[B

    iput-object p1, p0, Lcom/huawei/openalliance/ad/constant/bn;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    return-void
.end method


# virtual methods
.method public Code()Lcom/huawei/openalliance/ad/constant/bn$a;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/constant/bn;->I:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/constant/bn;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public Code(Lcom/huawei/openalliance/ad/constant/bn$a;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/constant/bn;->I:[B

    monitor-enter v0

    :try_start_6
    const-string v1, "PlacementPlayState"

    const-string v2, "switch to state: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/constant/bn;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    monitor-exit v0

    return-void

    :catchall_17
    move-exception p1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_6 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public I(Lcom/huawei/openalliance/ad/constant/bn$a;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/constant/bn;->I:[B

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/constant/bn;->V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    monitor-exit v0

    return p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public V(Lcom/huawei/openalliance/ad/constant/bn$a;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/constant/bn;->I:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/constant/bn;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    if-ne p1, v1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    monitor-exit v0

    return p1

    :catchall_c
    move-exception p1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p1
.end method

###### Class com.huawei.openalliance.ad.constant.bn.a (com.huawei.openalliance.ad.constant.bn$a)
.class public final enum Lcom/huawei/openalliance/ad/constant/bn$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/constant/bn$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Code:Lcom/huawei/openalliance/ad/constant/bn$a;

.field public static final enum I:Lcom/huawei/openalliance/ad/constant/bn$a;

.field public static final enum V:Lcom/huawei/openalliance/ad/constant/bn$a;

.field private static final synthetic Z:[Lcom/huawei/openalliance/ad/constant/bn$a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/constant/bn$a;

    const-string v1, "SINGLE_INST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/constant/bn$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->Code:Lcom/huawei/openalliance/ad/constant/bn$a;

    new-instance v1, Lcom/huawei/openalliance/ad/constant/bn$a;

    const-string v3, "MAIN_VIEW"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/constant/bn$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/constant/bn$a;->V:Lcom/huawei/openalliance/ad/constant/bn$a;

    new-instance v3, Lcom/huawei/openalliance/ad/constant/bn$a;

    const-string v5, "BACKUP_VIEW"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/constant/bn$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/constant/bn$a;->I:Lcom/huawei/openalliance/ad/constant/bn$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/huawei/openalliance/ad/constant/bn$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/huawei/openalliance/ad/constant/bn$a;->Z:[Lcom/huawei/openalliance/ad/constant/bn$a;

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

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/constant/bn$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/constant/bn$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/constant/bn$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bn$a;->Z:[Lcom/huawei/openalliance/ad/constant/bn$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/constant/bn$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/constant/bn$a;

    return-object v0
.end method

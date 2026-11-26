###### Class com.huawei.openalliance.ad.ppskit.mi (com.huawei.openalliance.ad.ppskit.mi)
.class public Lcom/huawei/openalliance/ad/ppskit/mi;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "MediaState"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field private final c:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->c:[B

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$1;->a:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1a

    const/4 v3, 0x2

    if-eq v1, v3, :cond_1a

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1a

    const/4 v3, 0x4

    if-eq v1, v3, :cond_1a

    const/4 v2, 0x0

    :cond_1a
    monitor-exit v0

    return v2

    :catchall_1c
    move-exception v1

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw v1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    if-ne v1, p1, :cond_9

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

.method public b()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->c:[B

    monitor-enter v0

    :try_start_6
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    if-eq v1, v2, :cond_1e

    const-string v1, "MediaState"

    const-string v2, "switchToState: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    goto :goto_1e

    :catchall_1c
    move-exception p1

    goto :goto_20

    :cond_1e
    :goto_1e
    monitor-exit v0

    return-void

    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_6 .. :try_end_21} :catchall_1c

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->c:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mi;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mi$a;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.mi.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.mi$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/mi$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mi$a;->values()[Lcom/huawei/openalliance/ad/ppskit/mi$a;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->f:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->h:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mi.a (com.huawei.openalliance.ad.ppskit.mi$a)
.class public final enum Lcom/huawei/openalliance/ad/ppskit/mi$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/ppskit/mi$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum f:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum h:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field public static final enum i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

.field private static final synthetic k:[Lcom/huawei/openalliance/ad/ppskit/mi$a;


# instance fields
.field j:I


# direct methods
.method static constructor <clinit>()V
    .registers 19

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const/4 v1, -0x2

    const-string v2, "END"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const/4 v2, -0x1

    const-string v4, "ERROR"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const-string v4, "IDLE"

    const/4 v6, 0x2

    invoke-direct {v2, v4, v6, v3}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const-string v7, "INITIALIZED"

    const/4 v8, 0x3

    invoke-direct {v4, v7, v8, v5}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lcom/huawei/openalliance/ad/ppskit/mi$a;->d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const-string v9, "PREPARING"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10, v6}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lcom/huawei/openalliance/ad/ppskit/mi$a;->e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v9, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const-string v11, "PREPARED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12, v8}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v9, Lcom/huawei/openalliance/ad/ppskit/mi$a;->f:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v11, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const-string v13, "PLAYING"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14, v10}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v11, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v13, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const-string v15, "PAUSED"

    const/16 v16, 0x0

    const/4 v3, 0x7

    invoke-direct {v13, v15, v3, v12}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v13, Lcom/huawei/openalliance/ad/ppskit/mi$a;->h:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    new-instance v15, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const/16 v17, 0x7

    const-string v3, "PLAYBACK_COMPLETED"

    const/16 v18, 0x1

    const/16 v5, 0x8

    invoke-direct {v15, v3, v5, v14}, Lcom/huawei/openalliance/ad/ppskit/mi$a;-><init>(Ljava/lang/String;II)V

    sput-object v15, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    const/16 v3, 0x9

    new-array v3, v3, [Lcom/huawei/openalliance/ad/ppskit/mi$a;

    aput-object v0, v3, v16

    aput-object v1, v3, v18

    aput-object v2, v3, v6

    aput-object v4, v3, v8

    aput-object v7, v3, v10

    aput-object v9, v3, v12

    aput-object v11, v3, v14

    aput-object v13, v3, v17

    aput-object v15, v3, v5

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->k:[Lcom/huawei/openalliance/ad/ppskit/mi$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->j:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mi$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/mi$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/mi$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->k:[Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/mi$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/mi$a;

    return-object v0
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->j:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->j:I

    const-string v2, ")"

    invoke-static {v0, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

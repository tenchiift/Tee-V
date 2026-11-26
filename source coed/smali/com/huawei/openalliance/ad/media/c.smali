###### Class com.huawei.openalliance.ad.media.c (com.huawei.openalliance.ad.media.c)
.class public Lcom/huawei/openalliance/ad/media/c;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "MediaState"


# instance fields
.field private final I:[B

.field private V:Lcom/huawei/openalliance/ad/media/e;


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/c;->V:Lcom/huawei/openalliance/ad/media/e;

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/c;->I:[B

    return-void
.end method


# virtual methods
.method public Code()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/c;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/media/c$1;->Code:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/c;->V:Lcom/huawei/openalliance/ad/media/e;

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

.method public Code(Lcom/huawei/openalliance/ad/media/e;)Z
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/c;->I:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/c;->V:Lcom/huawei/openalliance/ad/media/e;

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

.method public I(Lcom/huawei/openalliance/ad/media/e;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/c;->I:[B

    monitor-enter v0

    :try_start_6
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/c;->V:Lcom/huawei/openalliance/ad/media/e;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    if-eq v1, v2, :cond_1e

    const-string v1, "MediaState"

    const-string v2, "switchToState: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/c;->V:Lcom/huawei/openalliance/ad/media/e;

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

.method public V()I
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/c;->I:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/c;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/media/e;->Code()I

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

.method public V(Lcom/huawei/openalliance/ad/media/e;)Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/c;->I:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/c;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/media/e;->toString()Ljava/lang/String;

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

###### Class com.huawei.openalliance.ad.media.c.AnonymousClass1 (com.huawei.openalliance.ad.media.c$1)
.class synthetic Lcom/huawei/openalliance/ad/media/c$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic Code:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/media/e;->values()[Lcom/huawei/openalliance/ad/media/e;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/media/c$1;->Code:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->C:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/media/c$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/media/c$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->F:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/media/c$1;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.u (com.huawei.openalliance.ad.ppskit.download.u)
.class Lcom/huawei/openalliance/ad/ppskit/download/u;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DownloadWorker.SpeedAdjuster"

.field private static final b:I = 0x64

.field private static final c:I = 0x1

.field private static final d:J = 0x1d4c0L

.field private static final e:I = 0x1e

.field private static final f:I = 0x400

.field private static final g:I = 0xa


# instance fields
.field private final h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

.field private final i:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/e;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/u;->i:I

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/u$a;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->f()Z

    move-result v1

    iput-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->b:Z

    if-eqz v1, :cond_16

    const/16 p2, 0x64

    :cond_16
    iput p2, v0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->g()I

    move-result p1

    iput p1, v0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->c:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->d:J

    const-wide/16 p1, 0x0

    iput-wide p1, v0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/download/u$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    return-object v0
.end method

.method public a(I)V
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    iget-wide v2, v1, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    move/from16 v4, p1

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    iget-boolean v1, v1, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->b:Z

    if-eqz v1, :cond_df

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    iget-wide v4, v3, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->d:J

    sub-long v4, v1, v4

    const-wide/16 v6, 0xa

    cmp-long v8, v4, v6

    if-ltz v8, :cond_df

    iget-wide v6, v3, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v3, v8, v9

    const/4 v3, 0x1

    aput-object v6, v8, v3

    const-string v6, "DownloadWorker.SpeedAdjuster"

    const-string v10, "totalReadLengthDuringCheckPoints: %d checkDuration: %d"

    invoke-static {v6, v10, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v8, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    iput-wide v1, v8, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->d:J

    iget-wide v1, v8, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    const-wide/32 v10, 0x186a0

    mul-long v1, v1, v10

    div-long/2addr v1, v4

    const-wide/16 v10, 0x64

    div-long/2addr v1, v10

    iget v8, v8, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->c:I

    int-to-long v12, v8

    sub-long v12, v1, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(J)J

    move-result-wide v12

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget-object v14, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    iget v14, v14, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->c:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    const/16 p1, 0x2

    iget-object v7, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    iget v7, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v16, 0x0

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v8, v9, v16

    aput-object v14, v9, v3

    aput-object v15, v9, p1

    const/4 v8, 0x3

    aput-object v7, v9, v8

    const-string v7, "current speed: %d target speed: %d diff: %d maxReadDSize: %d"

    invoke-static {v6, v7, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 v7, 0x400

    cmp-long v9, v12, v7

    if-lez v9, :cond_c8

    iget-object v7, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    iget v8, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->c:I

    int-to-long v8, v8

    cmp-long v14, v1, v8

    if-lez v14, :cond_bb

    iget v8, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    if-gt v8, v3, :cond_b1

    mul-long v4, v4, v12

    mul-long v4, v4, v10

    div-long/2addr v4, v1

    div-long/2addr v4, v10

    const-wide/32 v1, 0x1d4c0

    cmp-long v7, v4, v1

    if-lez v7, :cond_a0

    move-wide v4, v1

    :cond_a0
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v1, v2, v16

    const-string v1, "sleep time: %d"

    invoke-static {v6, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_ad
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_b0
    .catch Ljava/lang/InterruptedException; {:try_start_ad .. :try_end_b0} :catch_c8

    goto :goto_c8

    :cond_b1
    add-int/lit8 v8, v8, -0x1e

    iput v8, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    if-ge v8, v3, :cond_b8

    const/4 v8, 0x1

    :cond_b8
    iput v8, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    goto :goto_c8

    :cond_bb
    iget v1, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    add-int/lit8 v1, v1, 0x1e

    iput v1, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    iget v2, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->i:I

    if-le v1, v2, :cond_c6

    move v1, v2

    :cond_c6
    iput v1, v7, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    :catch_c8
    :cond_c8
    :goto_c8
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    iget v1, v1, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v1, v2, v16

    const-string v1, "max read size: %d"

    invoke-static {v6, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/download/u;->h:Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    :cond_df
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.u.a (com.huawei.openalliance.ad.ppskit.download.u$a)
.class Lcom/huawei/openalliance/ad/ppskit/download/u$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field a:I

.field b:Z

.field c:I

.field d:J

.field e:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->d:J

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->b:Z

    return-void
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->c:I

    return-void
.end method

.method public b(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    return-void
.end method

.method public b()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->b:Z

    return v0
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->c:I

    return v0
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->d:J

    return-wide v0
.end method

.method public e()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->e:J

    return-wide v0
.end method

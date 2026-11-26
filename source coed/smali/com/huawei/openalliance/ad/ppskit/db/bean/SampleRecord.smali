###### Class com.huawei.openalliance.ad.ppskit.db.bean.SampleRecord (com.huawei.openalliance.ad.ppskit.db.bean.SampleRecord)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;
.super Lcom/huawei/openalliance/ad/ppskit/db/bean/a;


# static fields
.field public static final TIME:Ljava/lang/String; = "time"

.field public static final TYPE:Ljava/lang/String; = "type"


# instance fields
.field private encrypted:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/b;
        a = "eptS"
    .end annotation
.end field

.field private metaDataJsonStr:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/b;
        a = "metaData"
    .end annotation
.end field

.field private time:J

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->time:J

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->encrypted:I

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->encrypted:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->time:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->type:Ljava/lang/String;

    return-void
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->time:J

    return-wide v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->metaDataJsonStr:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->type:Ljava/lang/String;

    return-object v0
.end method

.method public d()Z
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->encrypted:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->encrypted:I

    return v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->metaDataJsonStr:Ljava/lang/String;

    return-object v0
.end method

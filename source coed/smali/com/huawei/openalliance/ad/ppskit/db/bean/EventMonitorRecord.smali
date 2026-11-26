###### Class com.huawei.openalliance.ad.ppskit.db.bean.EventMonitorRecord (com.huawei.openalliance.ad.ppskit.db.bean.EventMonitorRecord)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;
.super Lcom/huawei/openalliance/ad/ppskit/db/bean/a;


# static fields
.field public static final ADD_TIME:Ljava/lang/String; = "addTime"

.field public static final AD_TYPE:Ljava/lang/String; = "adType"

.field public static final EVENT_ID:Ljava/lang/String; = "eventId"


# instance fields
.field private _id:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/e;
    .end annotation
.end field

.field private adType:I

.field private addTime:J

.field private eventId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->adType:I

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->_id:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->adType:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->addTime:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->_id:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->adType:I

    return v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->eventId:Ljava/lang/String;

    return-void
.end method

.method public c()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->addTime:J

    return-wide v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventMonitorRecord;->eventId:Ljava/lang/String;

    return-object v0
.end method

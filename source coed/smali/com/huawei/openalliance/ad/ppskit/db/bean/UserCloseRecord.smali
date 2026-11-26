###### Class com.huawei.openalliance.ad.ppskit.db.bean.UserCloseRecord (com.huawei.openalliance.ad.ppskit.db.bean.UserCloseRecord)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;
.super Lcom/huawei/openalliance/ad/ppskit/db/bean/a;


# static fields
.field public static final APP_PKG_NAME:Ljava/lang/String; = "appPkgName"

.field public static final TIME_STAMP:Ljava/lang/String; = "timeStamp"


# instance fields
.field private appPkgName:Ljava/lang/String;

.field private time:Ljava/lang/String;

.field private timeStamp:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->timeStamp:J

    return-wide v0
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->timeStamp:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->time:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->time:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->appPkgName:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->appPkgName:Ljava/lang/String;

    return-object v0
.end method

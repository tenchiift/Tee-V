###### Class com.huawei.openalliance.ad.ppskit.na (com.huawei.openalliance.ad.ppskit.na)
.class public Lcom/huawei/openalliance/ad/ppskit/na;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/io/OutputStream;

.field private final c:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/io/OutputStream;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/na;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/na;->b:Ljava/io/OutputStream;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/na;->c:J

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/na;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/io/OutputStream;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/na;->b:Ljava/io/OutputStream;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/na;->a:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/io/OutputStream;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/na;->b:Ljava/io/OutputStream;

    return-object v0
.end method

.method public c()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/na;->c:J

    return-wide v0
.end method

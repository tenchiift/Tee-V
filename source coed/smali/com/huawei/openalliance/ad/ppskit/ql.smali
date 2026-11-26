###### Class com.huawei.openalliance.ad.ppskit.ql (com.huawei.openalliance.ad.ppskit.ql)
.class public Lcom/huawei/openalliance/ad/ppskit/ql;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field private static a:Z


# instance fields
.field private final b:Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.publisher.AdSessionStatePublisher"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/ql;->a:Z

    return-void
.end method

.method public constructor <init>(Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ql;->b:Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    return-void
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/ql;->a:Z

    return v0
.end method


# virtual methods
.method public b()Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ql;->b:Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    return-object v0
.end method

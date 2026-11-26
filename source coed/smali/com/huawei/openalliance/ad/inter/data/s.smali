###### Class com.huawei.openalliance.ad.inter.data.s (com.huawei.openalliance.ad.inter.data.s)
.class public Lcom/huawei/openalliance/ad/inter/data/s;
.super Ljava/lang/Object;


# instance fields
.field private final Code:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private I:Ljava/lang/String;

.field private final V:I

.field private Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/Set;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/s;->Code:Ljava/util/Set;

    iput p2, p0, Lcom/huawei/openalliance/ad/inter/data/s;->V:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/inter/data/s;->I:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/inter/data/s;->Z:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final Code()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/s;->Code:Ljava/util/Set;

    return-object v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/s;->I:Ljava/lang/String;

    return-object v0
.end method

.method public final V()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/s;->V:I

    return v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/s;->Z:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.inter.data.MaterialClickInfo (com.huawei.openalliance.ad.inter.data.MaterialClickInfo)
.class public Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    }
.end annotation


# instance fields
.field private clickX:Ljava/lang/Integer;

.field private clickY:Ljava/lang/Integer;

.field private creativeSize:Ljava/lang/String;

.field private density:Ljava/lang/Float;

.field private sld:Ljava/lang/Integer;

.field private upX:Ljava/lang/Integer;

.field private upY:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->V(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->I(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Z(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->B(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->C(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->S(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public B()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    return-object v0
.end method

.method public C()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    return-object v0
.end method

.method public Code()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    return-object v0
.end method

.method public Code(Ljava/lang/Float;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    return-void
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    return-object v0
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    return-void
.end method

.method public S()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    return-object v0
.end method

.method public V()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    return-object v0
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    return-void
.end method

.method public Z()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MaterialClickInfo{clickX="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", clickY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", creativeSize=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', sld="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", density="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", upX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", upY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.inter.data.MaterialClickInfo.a (com.huawei.openalliance.ad.inter.data.MaterialClickInfo$a)
.class public final Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private B:Ljava/lang/Integer;

.field private C:Ljava/lang/Integer;

.field private Code:Ljava/lang/Integer;

.field private I:Ljava/lang/String;

.field private S:Ljava/lang/Float;

.field private V:Ljava/lang/Integer;

.field private Z:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Float;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->S:Ljava/lang/Float;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->B:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->I:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->C:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->V:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Z:Ljava/lang/Integer;

    return-object p0
.end method


# virtual methods
.method public B(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->C:Ljava/lang/Integer;

    return-object p0
.end method

.method public Code(Ljava/lang/Float;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->S:Ljava/lang/Float;

    return-object p0
.end method

.method public Code(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code:Ljava/lang/Integer;

    return-object p0
.end method

.method public Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->I:Ljava/lang/String;

    return-object p0
.end method

.method public Code()Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;-><init>(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;)V

    return-object v0
.end method

.method public I(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Z:Ljava/lang/Integer;

    return-object p0
.end method

.method public V(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->V:Ljava/lang/Integer;

    return-object p0
.end method

.method public Z(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->B:Ljava/lang/Integer;

    return-object p0
.end method

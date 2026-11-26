###### Class com.huawei.hms.ads.ep (com.huawei.hms.ads.ep)
.class public Lcom/huawei/hms/ads/ep;
.super Ljava/lang/Object;


# static fields
.field public static final Code:Ljava/lang/String; = "true"

.field private static final I:Ljava/lang/String; = "LinkedAdConfiguration"

.field public static final V:Ljava/lang/String; = "false"


# instance fields
.field private B:Ljava/lang/String;

.field private C:I

.field private D:Z

.field private F:Z

.field private S:Ljava/lang/String;

.field private Z:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/hms/ads/ep;->Z:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/hms/ads/ep;->B:Ljava/lang/String;

    iput v0, p0, Lcom/huawei/hms/ads/ep;->C:I

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/hms/ads/ep;->S:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ep;->F:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ep;->D:Z

    return-void
.end method


# virtual methods
.method public B()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/ep;->Z:I

    return v0
.end method

.method public C()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ep;->B:Ljava/lang/String;

    return-object v0
.end method

.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/ep;->C:I

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/ep;->C:I

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ep;->S:Ljava/lang/String;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ep;->F:Z

    return-void
.end method

.method public I()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ep;->F:Z

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ep;->S:Ljava/lang/String;

    return-object v0
.end method

.method public V(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "LinkedAdConfiguration"

    const-string v2, "setLinkedVideoMode %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/hms/ads/ep;->Z:I

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ep;->B:Ljava/lang/String;

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ep;->D:Z

    return-void
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ep;->D:Z

    return v0
.end method

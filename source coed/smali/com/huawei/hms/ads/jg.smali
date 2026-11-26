###### Class com.huawei.hms.ads.jg (com.huawei.hms.ads.jg)
.class public Lcom/huawei/hms/ads/jg;
.super Ljava/lang/Object;


# instance fields
.field B:Ljava/lang/Long;

.field C:Ljava/lang/Boolean;

.field Code:Ljava/lang/Long;

.field F:Ljava/lang/String;

.field I:Ljava/lang/Integer;

.field S:Ljava/lang/String;

.field V:Ljava/lang/Integer;

.field Z:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public B()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->B:Ljava/lang/Long;

    return-object v0
.end method

.method public C()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->C:Ljava/lang/Boolean;

    return-object v0
.end method

.method public Code()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->Code:Ljava/lang/Long;

    return-object v0
.end method

.method public Code(Ljava/lang/Boolean;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->C:Ljava/lang/Boolean;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->V:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->Code:Ljava/lang/Long;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->Z:Ljava/lang/String;

    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->F:Ljava/lang/String;

    return-object v0
.end method

.method public I()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->I:Ljava/lang/Integer;

    return-object v0
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->F:Ljava/lang/String;

    return-void
.end method

.method public S()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->S:Ljava/lang/String;

    return-object v0
.end method

.method public V()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->V:Ljava/lang/Integer;

    return-object v0
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->I:Ljava/lang/Integer;

    return-void
.end method

.method public V(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->B:Ljava/lang/Long;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg;->S:Ljava/lang/String;

    return-void
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jg;->Z:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.hms.ads.jg.a (com.huawei.hms.ads.jg$a)
.class public final Lcom/huawei/hms/ads/jg$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field B:Ljava/lang/Long;

.field C:Ljava/lang/Boolean;

.field Code:Ljava/lang/Long;

.field F:Ljava/lang/String;

.field I:Ljava/lang/Integer;

.field S:Ljava/lang/String;

.field V:Ljava/lang/Integer;

.field Z:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->C:Ljava/lang/Boolean;

    return-object p0
.end method

.method public Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->V:Ljava/lang/Integer;

    return-object p0
.end method

.method public Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->Code:Ljava/lang/Long;

    return-object p0
.end method

.method public Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->Z:Ljava/lang/String;

    return-object p0
.end method

.method public Code()Lcom/huawei/hms/ads/jg;
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/jg;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jg;-><init>()V

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->Code:Ljava/lang/Long;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->Code:Ljava/lang/Long;

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->V:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->V:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->I:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->I:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->B:Ljava/lang/Long;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->B:Ljava/lang/Long;

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->Z:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->Z:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->C:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->C:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->S:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->S:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/hms/ads/jg$a;->F:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/hms/ads/jg;->F:Ljava/lang/String;

    return-object v0
.end method

.method public I(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->F:Ljava/lang/String;

    return-object p0
.end method

.method public V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->I:Ljava/lang/Integer;

    return-object p0
.end method

.method public V(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->B:Ljava/lang/Long;

    return-object p0
.end method

.method public V(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jg$a;->S:Ljava/lang/String;

    return-object p0
.end method

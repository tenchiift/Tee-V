###### Class com.huawei.openalliance.ad.uriaction.RequestMsgBuilder (com.huawei.openalliance.ad.uriaction.RequestMsgBuilder)
.class public Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;
    }
.end annotation


# static fields
.field private static final FA_VERSION:Ljava/lang/String; = "2.0"


# instance fields
.field private abilityInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/fadata/PPSAbilityResult;",
            ">;"
        }
    .end annotation
.end field

.field private callerInfo:Lcom/huawei/hag/abilitykit/entities/CallerInfo;

.field private version:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hag/abilitykit/entities/CallerInfo;

    invoke-direct {v0}, Lcom/huawei/hag/abilitykit/entities/CallerInfo;-><init>()V

    const-string v1, "2.0"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;->version:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->Code(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hag/abilitykit/entities/CallerInfo;->setPackageName(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->V(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hag/abilitykit/entities/CallerInfo;->setBusinessPkgName(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;->callerInfo:Lcom/huawei/hag/abilitykit/entities/CallerInfo;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->I(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;->abilityInfos:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;-><init>(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.uriaction.RequestMsgBuilder.AnonymousClass1 (com.huawei.openalliance.ad.uriaction.RequestMsgBuilder$1)
.class synthetic Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.uriaction.RequestMsgBuilder.a (com.huawei.openalliance.ad.uriaction.RequestMsgBuilder$a)
.class public Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private I:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/fadata/PPSAbilityResult;",
            ">;"
        }
    .end annotation
.end field

.field private V:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->Code:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->V:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->I:Ljava/util/List;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->I:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->V:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/fadata/PPSAbilityDataContent;)Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/fadata/PPSAbilityData;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/fadata/PPSAbilityData;-><init>()V

    const-string v1, "FA_BASICE_INFO"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/fadata/PPSAbilityData;->Code(Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    new-array v3, v2, [Lcom/huawei/openalliance/ad/fadata/PPSAbilityDataContent;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/fadata/PPSAbilityData;->Code(Ljava/util/List;)V

    new-instance p1, Lcom/huawei/openalliance/ad/fadata/PPSAbilityResult;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/fadata/PPSAbilityResult;-><init>()V

    const-string v1, "1"

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/fadata/PPSAbilityResult;->Code(Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    new-array v2, v2, [Lcom/huawei/openalliance/ad/fadata/PPSAbilityData;

    aput-object v0, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/fadata/PPSAbilityResult;->Code(Ljava/util/ArrayList;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->I:Ljava/util/List;

    invoke-interface {v0, v4, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-object p0
.end method

.method public Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public Code()Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder;-><init>(Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$1;)V

    return-object v0
.end method

.method public V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/RequestMsgBuilder$a;->V:Ljava/lang/String;

    return-object p0
.end method

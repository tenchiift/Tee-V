###### Class com.huawei.hms.ads.j (com.huawei.hms.ads.j)
.class public Lcom/huawei/hms/ads/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/q;


# static fields
.field private static final Code:Ljava/lang/String; = "AdRequestMediator"


# instance fields
.field private B:Ljava/lang/String;

.field private C:Ljava/lang/String;

.field private D:Ljava/lang/String;

.field private F:Ljava/lang/String;

.field private I:I

.field private L:Lcom/huawei/hms/ads/App;

.field private S:Z

.field private final V:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private Z:Landroid/location/Location;

.field private a:Lcom/huawei/hms/ads/RequestOptions$Builder;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/lang/String;

.field private d:Lcom/huawei/hms/ads/data/SearchInfo;

.field private e:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->V:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public B()Landroid/location/Location;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->Z:Landroid/location/Location;

    return-object v0
.end method

.method public B(Ljava/lang/Integer;)V
    .registers 4

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid value setTagForUnderAgeOfPromise: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdRequestMediator"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2a
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_35

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_35
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForUnderAgeOfPromise(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public B(Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p1, "AdRequestMediator"

    const-string v0, "Invalid value passed to setAppLang"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_19

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_19
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppLang(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public C()Lcom/huawei/hms/ads/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->build()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public C(Ljava/lang/Integer;)V
    .registers 4

    const/4 v0, 0x1

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid value passed to setSupportFa: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdRequestMediator"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_23
    iget-object v1, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v1, :cond_2e

    new-instance v1, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v1}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v1, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_2e
    if-nez p1, :cond_37

    iget-object p1, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSupportFa(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void

    :cond_37
    iget-object v1, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_40

    goto :goto_41

    :cond_40
    const/4 v0, 0x0

    :goto_41
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSupportFa(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public C(Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p1, "AdRequestMediator"

    const-string v0, "Invalid value passed to setAppCountry"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_19

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_19
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAppCountry(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->B:Ljava/lang/String;

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/j;->I:I

    return-void
.end method

.method public Code(Landroid/location/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/j;->Z:Landroid/location/Location;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/App;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p1, "AdRequestMediator"

    const-string v0, "Invalid appInfo"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_15

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_15
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setApp(Lcom/huawei/hms/ads/App;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/data/SearchInfo;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_b

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_b
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSearchInfo(Lcom/huawei/hms/ads/data/SearchInfo;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 4

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid value setTagForChildProtection: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdRequestMediator"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2a
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_35

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_35
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setTagForChildProtection(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->V:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/j;->b:Ljava/util/List;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/j;->S:Z

    return-void
.end method

.method public Code(Landroid/content/Context;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->D:Ljava/lang/String;

    return-object v0
.end method

.method public D(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_b

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_b
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setSearchTerm(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->F:Ljava/lang/String;

    return-object v0
.end method

.method public F(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/j;->F:Ljava/lang/String;

    return-void
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/j;->I:I

    return v0
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 4

    if-eqz p1, :cond_23

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_23

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid value passed to setHwNonPersonalizedAd: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdRequestMediator"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_23
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_2e

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_2e
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setHwNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/j;->B:Ljava/lang/String;

    return-void
.end method

.method public I(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/j;->e:Z

    return-void
.end method

.method public L()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->b:Ljava/util/List;

    return-object v0
.end method

.method public L(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_b

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_b
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setConsent(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public S(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_46

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    const-string v0, "W"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "PI"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "J"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "A"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "Invalid value  setAdContentClassification: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdRequestMediator"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_36
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_41

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_41
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setAdContentClassification(Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_46
    return-void
.end method

.method public S()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/j;->S:Z

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->C:Ljava/lang/String;

    return-object v0
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 4

    if-eqz p1, :cond_23

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_23

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid value passed to setNonPersonalizedAd: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdRequestMediator"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_23
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_2e

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_2e
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/j;->D:Ljava/lang/String;

    return-void
.end method

.method public V(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_b

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_b
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setRequestLocation(Ljava/lang/Boolean;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public Z()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->V:Ljava/util/HashSet;

    return-object v0
.end method

.method public Z(Ljava/lang/Integer;)V
    .registers 4

    if-eqz p1, :cond_23

    const/4 v0, 0x1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v0, v1, :cond_23

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid value passed to setThirdNonPersonalizedAd: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdRequestMediator"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_23
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    if-nez v0, :cond_2e

    new-instance v0, Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/RequestOptions$Builder;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    :cond_2e
    iget-object v0, p0, Lcom/huawei/hms/ads/j;->a:Lcom/huawei/hms/ads/RequestOptions$Builder;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/RequestOptions$Builder;->setThirdNonPersonalizedAd(Ljava/lang/Integer;)Lcom/huawei/hms/ads/RequestOptions$Builder;

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/j;->C:Ljava/lang/String;

    return-void
.end method

.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/j;->c:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/j;->c:Ljava/lang/String;

    return-void
.end method

.method public b()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/j;->e:Z

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.KeyValue (com.ctc.wstx.shaded.msv_core.verifier.identity.KeyValue)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;
.super Ljava/lang/Object;


# instance fields
.field public final locator:Lorg/xml/sax/Locator;

.field public final values:[Ljava/lang/Object;


# direct methods
.method public constructor <init>([Ljava/lang/Object;Lorg/xml/sax/Locator;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->values:[Ljava/lang/Object;

    if-nez p2, :cond_b

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->locator:Lorg/xml/sax/Locator;

    return-void

    :cond_b
    new-instance p1, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {p1, p2}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->locator:Lorg/xml/sax/Locator;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->values:[Ljava/lang/Object;

    array-length v0, v0

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->values:[Ljava/lang/Object;

    array-length v2, v2

    if-eq v0, v2, :cond_11

    return v1

    :cond_11
    const/4 v0, 0x0

    :goto_12
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->values:[Ljava/lang/Object;

    array-length v3, v2

    if-ge v0, v3, :cond_27

    aget-object v2, v2, v0

    iget-object v3, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->values:[Ljava/lang/Object;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_24

    return v1

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_27
    const/4 p1, 0x1

    return p1
.end method

.method public hashCode()I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->values:[Ljava/lang/Object;

    array-length v3, v2

    if-ge v0, v3, :cond_11

    aget-object v2, v2, v0

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_11
    return v1
.end method

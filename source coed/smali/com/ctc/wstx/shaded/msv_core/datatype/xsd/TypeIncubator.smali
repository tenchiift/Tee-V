###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.TypeIncubator (com.ctc.wstx.shaded.msv_core.datatype.xsd.TypeIncubator)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;
.super Ljava/lang/Object;


# static fields
.field private static final exclusiveFacetPairs:[[Ljava/lang/String;


# instance fields
.field private final baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

.field private final impl:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v0, 0x4

    new-array v0, v0, [[Ljava/lang/String;

    const-string v1, "minLength"

    const-string v2, "length"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v0, v3

    const-string v1, "maxLength"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "maxInclusive"

    const-string v2, "maxExclusive"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "minInclusive"

    const-string v2, "minExclusive"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->exclusiveFacetPairs:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    move-object v0, p1

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    if-eqz p1, :cond_12

    return-void

    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private static checkRangeConsistency(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v1

    if-eqz v0, :cond_2d

    if-eqz v1, :cond_2d

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->getConcreteType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Comparator;

    move-object v3, v0

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->limitValue:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->limitValue:Ljava/lang/Object;

    invoke-interface {v2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_24

    goto :goto_2d

    :cond_24
    invoke-interface {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->displayName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0, p1, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->reportFacetInconsistency(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    move-result-object p0

    throw p0

    :cond_2d
    :goto_2d
    return-void
.end method

.method private contains(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private static isRepeatable(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "enumeration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "pattern"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private static isValueFacet(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "enumeration"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "maxExclusive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "minExclusive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "maxInclusive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "minInclusive"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p0, 0x0

    return p0

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    return p0
.end method

.method private static reportFacetInconsistency(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
    .registers 8

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    new-instance p0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p1, "InconsistentFacets.1"

    invoke-static {p1, p2, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_1a
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "InconsistentFacets.2"

    if-eqz v0, :cond_30

    new-instance p0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    invoke-virtual {p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->displayName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p2, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_30
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    new-instance p0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->displayName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p4, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_44
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method


# virtual methods
.method public add(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    return-void
.end method

.method public addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ErrorType;

    if-eqz v1, :cond_8

    goto/16 :goto_8f

    :cond_8
    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->isFacetApplicable(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x2

    if-eq v0, v1, :cond_90

    const/4 v1, -0x1

    if-eq v0, v1, :cond_8f

    if-nez v0, :cond_89

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isValueFacet(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p2, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p4

    if-eqz p4, :cond_24

    move-object p2, p4

    goto :goto_36

    :cond_24
    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->displayName()Ljava/lang/String;

    move-result-object p3

    const-string p4, "EnumerationFacet.InvalidValueForThisType"

    invoke-static {p4, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_36
    :goto_36
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isRepeatable(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_6a

    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {p4, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_4d

    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;

    goto :goto_5d

    :cond_4d
    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    invoke-direct {v0, v1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;-><init>(Ljava/lang/Object;Z)V

    invoke-interface {p4, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v0

    :goto_5d
    iget-object p4, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->value:Ljava/lang/Object;

    check-cast p4, Ljava/util/Vector;

    invoke-virtual {p4, p2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    iget-boolean p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->fixed:Z

    or-int/2addr p2, p3

    iput-boolean p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->fixed:Z

    return-void

    :cond_6a
    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {p4, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_7d

    iget-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;

    invoke-direct {v0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;-><init>(Ljava/lang/Object;Z)V

    invoke-interface {p4, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_7d
    new-instance p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p3, "BadTypeException.DuplicateFacet"

    invoke-static {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_89
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_8f
    :goto_8f
    return-void

    :cond_90
    new-instance p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p3, "BadTypeException.NotApplicableFacet"

    invoke-static {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public derive(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, ""

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object p1

    return-object p1
.end method

.method public derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ErrorType;

    if-eqz v1, :cond_7

    return-object v0

    :cond_7
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->isFinal(I)Z

    move-result v0

    if-nez v0, :cond_18a

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_24

    if-nez p1, :cond_1c

    if-nez p2, :cond_1c

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    return-object p1

    :cond_1c
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-direct {v0, p1, p2, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FinalComponent;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;I)V

    return-object v0

    :cond_24
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    const/4 v0, 0x0

    :goto_27
    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->exclusiveFacetPairs:[[Ljava/lang/String;

    array-length v4, v3

    if-ge v0, v4, :cond_56

    aget-object v4, v3, v0

    aget-object v4, v4, v2

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_53

    aget-object v4, v3, v0

    aget-object v4, v4, v1

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_41

    goto :goto_53

    :cond_41
    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    aget-object p2, v3, v0

    aget-object v0, p2, v2

    aget-object p2, p2, v1

    const-string v1, "XAndYAreExclusive"

    invoke-static {v1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_53
    :goto_53
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_56
    const-string v0, "totalDigits"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_71

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getPositiveInteger(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v8

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;IZ)V

    move-object v6, v5

    move-object v5, v4

    move-object v7, v3

    goto :goto_75

    :cond_71
    move-object v5, p1

    move-object p1, v6

    move-object v6, p2

    move-object v7, p1

    :goto_75
    const-string p1, "fractionDigits"

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8b

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getNonNegativeInteger(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v9

    invoke-direct/range {v4 .. v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;IZ)V

    move-object v7, v4

    :cond_8b
    const-string p2, "minInclusive"

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a1

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinInclusiveFacet;

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getFacet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v9

    invoke-direct/range {v4 .. v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinInclusiveFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Object;Z)V

    move-object v7, v4

    :cond_a1
    const-string v1, "maxInclusive"

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b7

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxInclusiveFacet;

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getFacet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v9

    invoke-direct/range {v4 .. v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxInclusiveFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Object;Z)V

    move-object v7, v4

    :cond_b7
    const-string v2, "minExclusive"

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_cd

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinExclusiveFacet;

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getFacet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v9

    invoke-direct/range {v4 .. v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinExclusiveFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Object;Z)V

    move-object v7, v4

    :cond_cd
    const-string v3, "maxExclusive"

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e3

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxExclusiveFacet;

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getFacet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v9

    invoke-direct/range {v4 .. v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxExclusiveFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/Object;Z)V

    move-object v7, v4

    :cond_e3
    const-string v4, "length"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f1

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LengthFacet;

    invoke-direct {v4, v5, v6, v7, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LengthFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;)V

    move-object v7, v4

    :cond_f1
    const-string v10, "minLength"

    invoke-direct {p0, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_ff

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;

    invoke-direct {v4, v5, v6, v7, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;)V

    move-object v7, v4

    :cond_ff
    const-string v11, "maxLength"

    invoke-direct {p0, v11}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10d

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;

    invoke-direct {v4, v5, v6, v7, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;)V

    move-object v7, v4

    :cond_10d
    const-string v4, "whiteSpace"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11b

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceFacet;

    invoke-direct {v4, v5, v6, v7, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;)V

    move-object v7, v4

    :cond_11b
    const-string v4, "pattern"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_129

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;

    invoke-direct {v4, v5, v6, v7, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;)V

    move-object v7, v4

    :cond_129
    const-string v4, "enumeration"

    invoke-direct {p0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->contains(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_141

    move-object v8, v4

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;

    move-object v9, v8

    invoke-virtual {p0, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getVector(Ljava/lang/String;)Ljava/util/Vector;

    move-result-object v8

    invoke-virtual {p0, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v9

    invoke-direct/range {v4 .. v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/util/Collection;Z)V

    move-object v7, v4

    :cond_141
    invoke-virtual {v7, v11}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v4

    invoke-virtual {v7, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v5

    if-eqz v4, :cond_15f

    if-eqz v5, :cond_15f

    move-object v8, v4

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;

    iget v8, v8, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;->maxLength:I

    move-object v9, v5

    check-cast v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;

    iget v9, v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MinLengthFacet;->minLength:I

    if-lt v8, v9, :cond_15a

    goto :goto_15f

    :cond_15a
    invoke-static {v6, v4, v11, v5, v10}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->reportFacetInconsistency(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    move-result-object p1

    throw p1

    :cond_15f
    :goto_15f
    invoke-virtual {v7, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v4

    invoke-virtual {v7, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object v5

    if-eqz v4, :cond_17d

    if-eqz v5, :cond_17d

    move-object v8, v4

    check-cast v8, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;

    iget v8, v8, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FractionDigitsFacet;->scale:I

    move-object v9, v5

    check-cast v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;

    iget v9, v9, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->precision:I

    if-gt v8, v9, :cond_178

    goto :goto_17d

    :cond_178
    invoke-static {v6, v4, p1, v5, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->reportFacetInconsistency(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    move-result-object p1

    throw p1

    :cond_17d
    :goto_17d
    invoke-static {v7, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->checkRangeConsistency(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->checkRangeConsistency(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, p2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->checkRangeConsistency(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->checkRangeConsistency(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Ljava/lang/String;)V

    return-object v7

    :cond_18a
    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->displayName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "BadTypeException.InvalidBaseType"

    invoke-static {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public dump(Ljava/io/PrintStream;)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->value:Ljava/lang/Object;

    instance-of v3, v3, Ljava/util/Vector;

    if-eqz v3, :cond_5b

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " :"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->value:Ljava/lang/Object;

    check-cast v1, Ljava/util/Vector;

    const/4 v2, 0x0

    :goto_3d
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    :cond_5b
    const-string v3, " : "

    invoke-static {v1, v3}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->value:Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_a

    :cond_6e
    return-void
.end method

.method public getFacet(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->value:Ljava/lang/Object;

    return-object p1
.end method

.method public getFacetNames()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, ""

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1e

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1e
    invoke-static {v1}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_c

    :cond_30
    return-object v1
.end method

.method public getNonNegativeInteger(Ljava/lang/String;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getFacet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_a} :catch_d

    if-ltz v0, :cond_d

    return v0

    :catch_d
    :cond_d
    new-instance v0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string v1, "BadTypeException.FacetMustBeNonNegativeInteger"

    invoke-static {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getPositiveInteger(Ljava/lang/String;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getFacet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_a} :catch_d

    if-lez v0, :cond_22

    return v0

    :catch_d
    :try_start_d
    new-instance v0, Ljava/math/BigInteger;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getFacet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/math/BigInteger;->signum()I

    move-result v0
    :try_end_1c
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_1c} :catch_22

    if-lez v0, :cond_22

    const p1, 0x7fffffff

    return p1

    :catch_22
    :cond_22
    new-instance v0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string v1, "BadTypeException.FacetMustBePositiveInteger"

    invoke-static {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getVector(Ljava/lang/String;)Ljava/util/Vector;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->value:Ljava/lang/Object;

    check-cast p1, Ljava/util/Vector;

    return-object p1
.end method

.method public isEmpty()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isFixed(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;

    iget-boolean p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->fixed:Z

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.TypeIncubator.FacetInfo (com.ctc.wstx.shaded.msv_core.datatype.xsd.TypeIncubator$FacetInfo)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FacetInfo"
.end annotation


# instance fields
.field public fixed:Z

.field public value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->value:Ljava/lang/Object;

    iput-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator$FacetInfo;->fixed:Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.MaxLengthFacet (com.ctc.wstx.shaded.msv_core.datatype.xsd.MaxLengthFacet)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithValueConstraintFacet;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final maxLength:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;IZ)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v4, "maxLength"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithValueConstraintFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Z)V

    iput p4, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;->maxLength:I

    const-string p1, "maxLength"

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object p2

    if-eqz p2, :cond_2c

    move-object p3, p2

    check-cast p3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;

    iget p3, p3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;->maxLength:I

    if-lt p3, p4, :cond_1c

    goto :goto_2c

    :cond_1c
    new-instance p3, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p4, "LoosenedFacet"

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->displayName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p4, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p3

    :cond_2c
    :goto_2c
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, "maxLength"

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getNonNegativeInteger(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;IZ)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_16

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->concreteType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Discrete;

    invoke-interface {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Discrete;->countLength(Ljava/lang/Object;)I

    move-result p2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;->maxLength:I

    if-le p2, v0, :cond_15

    goto :goto_16

    :cond_15
    return-object p1

    :cond_16
    :goto_16
    const/4 p1, 0x0

    return-object p1
.end method

.method public diagnoseByFacet(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->concreteType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2e

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->concreteType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Discrete;

    invoke-interface {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Discrete;->countLength(Ljava/lang/Object;)I

    move-result p1

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;->maxLength:I

    if-gt p1, p2, :cond_15

    return-void

    :cond_15
    new-instance p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance p1, Ljava/lang/Integer;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/MaxLengthFacet;->maxLength:I

    invoke-direct {p1, v1}, Ljava/lang/Integer;-><init>(I)V

    const-string v1, "DataTypeErrorDiagnosis.MaxLength"

    invoke-static {v1, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    invoke-direct {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(ILjava/lang/String;)V

    throw p2

    :cond_2e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

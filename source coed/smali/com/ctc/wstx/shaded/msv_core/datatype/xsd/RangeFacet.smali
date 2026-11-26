###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.RangeFacet (com.ctc.wstx.shaded.msv_core.datatype.xsd.RangeFacet)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithValueConstraintFacet;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final limitValue:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Ljava/lang/Object;Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithValueConstraintFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Z)V

    iput-object p5, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->limitValue:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_a

    return-object p2

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->concreteType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Comparator;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->limitValue:Ljava/lang/Object;

    invoke-interface {v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->rangeCheck(I)Z

    move-result v0

    if-nez v0, :cond_1b

    return-object p2

    :cond_1b
    return-object p1
.end method

.method public diagnoseByFacet(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_7

    return-void

    :cond_7
    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->facetName:Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/RangeFacet;->limitValue:Ljava/lang/Object;

    const-string v1, "DataTypeErrorDiagnosis.OutOfRange"

    invoke-static {v1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, -0x1

    invoke-direct {p1, v0, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public abstract rangeCheck(I)Z
.end method

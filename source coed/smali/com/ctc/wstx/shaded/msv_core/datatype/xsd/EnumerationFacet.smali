###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.EnumerationFacet (com.ctc.wstx.shaded.msv_core.datatype.xsd.EnumerationFacet)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithValueConstraintFacet;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final values:Ljava/util/Set;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/util/Collection;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v4, "enumeration"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithValueConstraintFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Z)V

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, p4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;->values:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_12

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;->values:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_11

    goto :goto_12

    :cond_11
    return-object p1

    :cond_12
    :goto_12
    const/4 p1, 0x0

    return-object p1
.end method

.method public diagnoseByFacet(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_7

    return-void

    :cond_7
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;->values:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    const/4 p2, 0x4

    const/4 v0, -0x1

    if-gt p1, p2, :cond_6a

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EnumerationFacet;->values:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object p1

    const/4 p2, 0x0

    aget-object v1, p1, p2

    instance-of v2, v1, Ljava/lang/String;

    if-nez v2, :cond_22

    instance-of v1, v1, Ljava/lang/Number;

    if-eqz v1, :cond_6a

    :cond_22
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p2, p1, p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    :goto_3a
    array-length v3, p1

    if-ge v1, v3, :cond_56

    const-string v3, "/\""

    invoke-static {p2, v3}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    aget-object v3, p1, v1

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    :cond_56
    const-string p1, "("

    const-string v1, ")"

    invoke-static {p1, p2, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string v1, "DataTypeErrorDiagnosis.Enumeration.Arg"

    invoke-static {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(ILjava/lang/String;)V

    throw p2

    :cond_6a
    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p2, "DataTypeErrorDiagnosis.Enumeration"

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

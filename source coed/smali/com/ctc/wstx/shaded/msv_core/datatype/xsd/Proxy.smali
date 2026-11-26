###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.Proxy (com.ctc.wstx.shaded.msv_core.datatype.xsd.Proxy)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    .registers 5

    iget-object v0, p3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->whiteSpace:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    return-void
.end method


# virtual methods
.method public _checkValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_checkValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    return-void
.end method

.method public _createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z

    move-result p1

    return p1
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public displayName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->displayName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    return-object v0
.end method

.method public getConcreteType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getConcreteType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;

    move-result-object v0

    return-object v0
.end method

.method public getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object p1

    return-object p1
.end method

.method public getIdType()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getIdType()I

    move-result v0

    return v0
.end method

.method public getJavaObjectType()Ljava/lang/Class;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/DatabindableDatatype;->getJavaObjectType()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public getVariety()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->getVariety()I

    move-result v0

    return v0
.end method

.method public isContextDependent()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->isContextDependent()Z

    move-result v0

    return v0
.end method

.method public isFacetApplicable(Ljava/lang/String;)I
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->isFacetApplicable(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public isFinal(I)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;->isFinal(I)Z

    move-result p1

    return p1
.end method

.method public serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;->baseType:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/DatabindableDatatype;->serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

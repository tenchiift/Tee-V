###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.BuiltinAtomicType (com.ctc.wstx.shaded.msv_core.datatype.xsd.BuiltinAtomicType)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theCollapse:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;)V
    .registers 4

    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-direct {p0, v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ConcreteType;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;)V

    return-void
.end method


# virtual methods
.method public final displayName()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getVariety()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public readResolve()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/ObjectStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    :try_start_6
    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0
    :try_end_a
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_6 .. :try_end_a} :catch_b

    return-object v0

    :catch_b
    :cond_b
    return-object p0
.end method

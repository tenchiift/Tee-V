###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithValueConstraintFacet (com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithValueConstraintFacet)
.class abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithValueConstraintFacet;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;


# static fields
.field private static final serialVersionUID:J = 0x22a7526fcac78a54L


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public final checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->_createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final needValueCheck()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

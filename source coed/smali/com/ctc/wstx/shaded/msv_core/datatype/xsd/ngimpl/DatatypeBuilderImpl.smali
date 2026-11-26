###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.ngimpl.DatatypeBuilderImpl (com.ctc.wstx.shaded.msv_core.datatype.xsd.ngimpl.DatatypeBuilderImpl)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DatatypeBuilderImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;


# instance fields
.field private incubator:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DatatypeBuilderImpl;->incubator:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    return-void
.end method


# virtual methods
.method public addParameter(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, "enumeration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DatatypeBuilderImpl;->incubator:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    const-string p2, "pattern"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DatatypeBuilderImpl;->incubator:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DatatypeBuilderImpl;->incubator:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    :cond_24
    return-void

    :cond_25
    new-instance p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p3, "BadTypeException.NotApplicableFacet"

    invoke-static {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public createDatatype()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ngimpl/DatatypeBuilderImpl;->incubator:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v0

    return-object v0
.end method

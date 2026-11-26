###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.TotalDigitsFacet (com.ctc.wstx.shaded.msv_core.datatype.xsd.TotalDigitsFacet)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithLexicalConstraintFacet;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final precision:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;IZ)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v4, "totalDigits"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithLexicalConstraintFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Z)V

    iput p4, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->precision:I

    const-string p1, "totalDigits"

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getFacetObject(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithFacet;

    move-result-object p2

    if-eqz p2, :cond_2c

    move-object p3, p2

    check-cast p3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;

    iget p3, p3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->precision:I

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

.method public static countPrecision(Ljava/lang/String;)I
    .registers 12

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    :goto_b
    if-ge v3, v0, :cond_38

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x2e

    if-ne v8, v9, :cond_17

    const/4 v6, 0x0

    const/4 v7, 0x1

    :cond_17
    const/16 v9, 0x39

    if-eqz v6, :cond_25

    const/16 v10, 0x31

    if-gt v10, v8, :cond_35

    if-gt v8, v9, :cond_35

    add-int/lit8 v4, v4, 0x1

    const/4 v6, 0x0

    goto :goto_35

    :cond_25
    const/16 v10, 0x30

    if-eqz v7, :cond_2e

    if-ne v8, v10, :cond_2e

    add-int/lit8 v5, v5, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v5, 0x0

    :goto_2f
    if-gt v10, v8, :cond_35

    if-gt v8, v9, :cond_35

    add-int/lit8 v4, v4, 0x1

    :cond_35
    :goto_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_38
    sub-int/2addr v4, v5

    return v4
.end method


# virtual methods
.method public checkLexicalConstraint(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->countPrecision(Ljava/lang/String;)I

    move-result p1

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->precision:I

    if-gt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public diagnoseByFacet(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->countPrecision(Ljava/lang/String;)I

    move-result p1

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->precision:I

    if-gt p1, p2, :cond_9

    return-void

    :cond_9
    new-instance p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    new-instance p1, Ljava/lang/Integer;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TotalDigitsFacet;->precision:I

    invoke-direct {p1, v1}, Ljava/lang/Integer;-><init>(I)V

    const-string v1, "DataTypeErrorDiagnosis.TooMuchPrecision"

    invoke-static {v1, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, -0x1

    invoke-direct {p2, v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(ILjava/lang/String;)V

    throw p2
.end method

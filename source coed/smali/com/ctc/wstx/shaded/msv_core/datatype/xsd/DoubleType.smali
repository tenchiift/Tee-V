###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.DoubleType (com.ctc.wstx.shaded.msv_core.datatype.xsd.DoubleType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FloatingNumberType;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "double"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FloatingNumberType;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static load(Ljava/lang/String;)Ljava/lang/Double;
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "NaN"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    new-instance p0, Ljava/lang/Double;

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-direct {p0, v1, v2}, Ljava/lang/Double;-><init>(D)V

    return-object p0

    :cond_11
    const-string v1, "INF"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    new-instance p0, Ljava/lang/Double;

    const-wide/high16 v1, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-direct {p0, v1, v2}, Ljava/lang/Double;-><init>(D)V

    return-object p0

    :cond_21
    const-string v1, "-INF"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    new-instance p0, Ljava/lang/Double;

    const-wide/high16 v1, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    invoke-direct {p0, v1, v2}, Ljava/lang/Double;-><init>(D)V

    return-object p0

    :cond_31
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_58

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FloatingNumberType;->isDigitOrPeriodOrSign(C)Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FloatingNumberType;->isDigitOrPeriodOrSign(C)Z

    move-result v1

    if-nez v1, :cond_53

    goto :goto_58

    :cond_53
    invoke-static {p0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p0
    :try_end_57
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_57} :catch_58

    return-object p0

    :catch_58
    :cond_58
    :goto_58
    return-object v0
.end method

.method public static save(Ljava/lang/Double;)Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_d

    const-string p0, "NaN"

    return-object p0

    :cond_d
    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double v4, v0, v2

    if-nez v4, :cond_16

    const-string p0, "INF"

    return-object p0

    :cond_16
    const-wide/high16 v2, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpl-double v4, v0, v2

    if-nez v4, :cond_1f

    const-string p0, "-INF"

    return-object p0

    :cond_1f
    invoke-virtual {p0}, Ljava/lang/Double;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;->load(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, Ljava/lang/Double;

    if-eqz p2, :cond_b

    check-cast p1, Ljava/lang/Double;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;->save(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;

    return-object v0
.end method

.method public getJavaObjectType()Ljava/lang/Class;
    .registers 2

    const-class v0, Ljava/lang/Double;

    return-object v0
.end method

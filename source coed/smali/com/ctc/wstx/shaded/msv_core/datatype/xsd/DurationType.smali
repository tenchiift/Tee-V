###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.DurationType (com.ctc.wstx.shaded.msv_core.datatype.xsd.DurationType)
.class public final Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Comparator;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "duration"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    :try_start_0
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    return-object p2

    :catch_6
    const/4 p1, 0x0

    return-object p1
.end method

.method public checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 3

    :try_start_0
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigTimeDurationValueType;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_7

    const/4 p1, 0x1

    return p1

    :catch_7
    const/4 p1, 0x0

    return p1
.end method

.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;

    invoke-interface {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;->compare(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;)I

    move-result p1

    return p1
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;

    if-eqz p2, :cond_9

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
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

    const-class v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/ITimeDurationValueType;

    return-object v0
.end method

.method public final isFacetApplicable(Ljava/lang/String;)I
    .registers 3

    const-string v0, "pattern"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "enumeration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "whiteSpace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "maxInclusive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "maxExclusive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "minInclusive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "minExclusive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    goto :goto_3b

    :cond_39
    const/4 p1, -0x2

    return p1

    :cond_3b
    :goto_3b
    const/4 p1, 0x0

    return p1
.end method

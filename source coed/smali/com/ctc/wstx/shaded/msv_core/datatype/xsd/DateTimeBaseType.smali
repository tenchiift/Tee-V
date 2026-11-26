###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.DateTimeBaseType (com.ctc.wstx.shaded.msv_core.datatype.xsd.DateTimeBaseType)
.class abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Comparator;


# static fields
.field private static final serialVersionUID:J = 0x14571a4033a5b4e5L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final _createJavaObject(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;->getFormat()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->parse(Ljava/lang/String;Ljava/lang/String;)Ljava/util/GregorianCalendar;

    move-result-object p1

    return-object p1
.end method

.method public final _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;->getFormat()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->parse(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    const/4 p1, 0x0

    return-object p1
.end method

.method public final checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;->getFormat()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->parse(Ljava/lang/String;Ljava/lang/String;)Ljava/util/GregorianCalendar;
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_7} :catch_9

    const/4 p1, 0x1

    return p1

    :catch_9
    const/4 p1, 0x0

    return p1
.end method

.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-interface {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->compare(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;)I

    move-result p1

    return p1
.end method

.method public final convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    if-eqz p2, :cond_f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;->getFormat()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->format(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;

    return-object v0
.end method

.method public abstract getFormat()Ljava/lang/String;
.end method

.method public getJavaObjectType()Ljava/lang/Class;
    .registers 2

    const-class v0, Ljava/util/Calendar;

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

.method public final serializeJavaObject(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, Ljava/util/Calendar;

    if-eqz p2, :cond_f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeBaseType;->getFormat()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Ljava/util/Calendar;

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;->format(Ljava/lang/String;Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

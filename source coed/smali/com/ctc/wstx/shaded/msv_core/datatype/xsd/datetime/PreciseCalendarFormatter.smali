###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.PreciseCalendarFormatter (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.PreciseCalendarFormatter)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;


# static fields
.field private static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;-><init>()V

    return-void
.end method

.method public static format(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;)Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->doFormat(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private formatTwoDigits(Ljava/lang/Integer;ILjava/lang/StringBuffer;)V
    .registers 4

    if-nez p1, :cond_8

    const-string p1, "00"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void

    :cond_8
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p1, p2

    invoke-virtual {p0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    return-void
.end method

.method private formatTwoDigits(Ljava/lang/Integer;Ljava/lang/StringBuffer;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->formatTwoDigits(Ljava/lang/Integer;ILjava/lang/StringBuffer;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic doFormat(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->doFormat(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public formatDays(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 4

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->getDay()Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->formatTwoDigits(Ljava/lang/Integer;ILjava/lang/StringBuffer;)V

    return-void
.end method

.method public formatHours(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 3

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->getHour()Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->formatTwoDigits(Ljava/lang/Integer;Ljava/lang/StringBuffer;)V

    return-void
.end method

.method public formatMinutes(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 3

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->getMinute()Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->formatTwoDigits(Ljava/lang/Integer;Ljava/lang/StringBuffer;)V

    return-void
.end method

.method public formatMonth(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 4

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->getMonth()Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarFormatter;->formatTwoDigits(Ljava/lang/Integer;ILjava/lang/StringBuffer;)V

    return-void
.end method

.method public formatSeconds(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 7

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->getSecond()Ljava/math/BigDecimal;

    move-result-object p1

    if-nez p1, :cond_12

    const-string p1, "00"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void

    :cond_12
    :goto_12
    invoke-virtual {p1}, Ljava/math/BigDecimal;->scale()I

    move-result v0

    const-string v1, "0"

    if-lez v0, :cond_2a

    invoke-virtual {p1}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/math/BigDecimal;->movePointLeft(I)Ljava/math/BigDecimal;

    move-result-object p1

    goto :goto_12

    :cond_2a
    invoke-virtual {p1}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/math/BigDecimal;

    const-string v3, "10"

    invoke-direct {v2, v3}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/math/BigDecimal;->compareTo(Ljava/math/BigDecimal;)I

    move-result p1

    if-gez p1, :cond_3f

    invoke-static {v1, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3f
    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public formatYear(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 5

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;->getBigValue()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->getYear()Ljava/math/BigInteger;

    move-result-object p1

    if-nez p1, :cond_12

    const-string p1, "0000"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void

    :cond_12
    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-gtz v0, :cond_2c

    const/16 v0, 0x2d

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    sget-object v0, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_30

    :cond_2c
    invoke-virtual {p1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_3e

    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_30

    :cond_3e
    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public toCalendar(Ljava/lang/Object;)Ljava/util/Calendar;
    .registers 2

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;->toCalendar()Ljava/util/Calendar;

    move-result-object p1

    return-object p1
.end method

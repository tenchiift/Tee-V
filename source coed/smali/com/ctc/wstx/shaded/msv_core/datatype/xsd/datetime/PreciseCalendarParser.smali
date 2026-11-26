###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.PreciseCalendarParser (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.PreciseCalendarParser)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;


# instance fields
.field private day:Ljava/lang/Integer;

.field private hour:Ljava/lang/Integer;

.field private minute:Ljava/lang/Integer;

.field private month:Ljava/lang/Integer;

.field private second:Ljava/math/BigDecimal;

.field private timeZone:Ljava/util/TimeZone;

.field private year:Ljava/math/BigInteger;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private createCalendar()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;
    .registers 9

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->year:Ljava/math/BigInteger;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->month:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->day:Ljava/lang/Integer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->hour:Ljava/lang/Integer;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->minute:Ljava/lang/Integer;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->second:Ljava/math/BigDecimal;

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->timeZone:Ljava/util/TimeZone;

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;-><init>(Ljava/math/BigInteger;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/math/BigDecimal;Ljava/util/TimeZone;)V

    return-object v0
.end method

.method public static parse(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->parse()V

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->createCalendar()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic parse()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parse()V

    return-void
.end method

.method public parseFractionSeconds()V
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    const/4 v1, 0x1

    const v2, 0x7fffffff

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseBigInteger(II)Ljava/math/BigInteger;

    move-result-object v1

    new-instance v2, Ljava/math/BigDecimal;

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    sub-int/2addr v3, v0

    invoke-direct {v2, v1, v3}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;I)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->second:Ljava/math/BigDecimal;

    if-nez v0, :cond_19

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->second:Ljava/math/BigDecimal;

    return-void

    :cond_19
    invoke-virtual {v0, v2}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->second:Ljava/math/BigDecimal;

    return-void
.end method

.method public setDay(I)V
    .registers 3

    new-instance v0, Ljava/lang/Integer;

    add-int/lit8 p1, p1, -0x1

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->day:Ljava/lang/Integer;

    return-void
.end method

.method public setHours(I)V
    .registers 3

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->hour:Ljava/lang/Integer;

    return-void
.end method

.method public setMinutes(I)V
    .registers 3

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->minute:Ljava/lang/Integer;

    return-void
.end method

.method public setMonth(I)V
    .registers 3

    new-instance v0, Ljava/lang/Integer;

    add-int/lit8 p1, p1, -0x1

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->month:Ljava/lang/Integer;

    return-void
.end method

.method public setSeconds(I)V
    .registers 5

    new-instance v0, Ljava/math/BigDecimal;

    int-to-long v1, p1

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->second:Ljava/math/BigDecimal;

    if-nez p1, :cond_11

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->second:Ljava/math/BigDecimal;

    return-void

    :cond_11
    invoke-virtual {p1, v0}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->second:Ljava/math/BigDecimal;

    return-void
.end method

.method public setTimeZone(Ljava/util/TimeZone;)V
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->MISSING:Ljava/util/TimeZone;

    if-ne p1, v0, :cond_5

    const/4 p1, 0x0

    :cond_5
    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->timeZone:Ljava/util/TimeZone;

    return-void
.end method

.method public setYear(I)V
    .registers 4

    int-to-long v0, p1

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/PreciseCalendarParser;->year:Ljava/math/BigInteger;

    return-void
.end method

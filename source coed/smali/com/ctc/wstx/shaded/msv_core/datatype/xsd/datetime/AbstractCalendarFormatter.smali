###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarFormatter)
.class abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private formatTimeZone(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 5

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->toCalendar(Ljava/lang/Object;)Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_f

    :cond_b
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->MISSING:Ljava/util/TimeZone;

    if-ne v0, v1, :cond_10

    :goto_f
    return-void

    :cond_10
    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->ZERO:Ljava/util/TimeZone;

    if-ne v0, v1, :cond_1a

    const/16 p1, 0x5a

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void

    :cond_1a
    invoke-virtual {p1}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result p1

    if-eqz p1, :cond_35

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result p1

    invoke-virtual {v0}, Ljava/util/TimeZone;->useDaylightTime()Z

    move-result v0

    if-eqz v0, :cond_32

    const v0, 0x36ee80

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    :goto_33
    add-int/2addr p1, v0

    goto :goto_39

    :cond_35
    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result p1

    :goto_39
    if-ltz p1, :cond_41

    const/16 v0, 0x2b

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_48

    :cond_41
    const/16 v0, 0x2d

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    mul-int/lit8 p1, p1, -0x1

    :goto_48
    const v0, 0xea60

    div-int/2addr p1, v0

    div-int/lit8 v0, p1, 0x3c

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    const/16 v0, 0x3a

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    rem-int/lit8 p1, p1, 0x3c

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    return-void
.end method


# virtual methods
.method public doFormat(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_5f

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x25

    if-eq v4, v5, :cond_1b

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move v2, v3

    goto :goto_a

    :cond_1b
    add-int/lit8 v2, v2, 0x2

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x44

    if-eq v3, v4, :cond_5b

    const/16 v4, 0x4d

    if-eq v3, v4, :cond_57

    const/16 v4, 0x59

    if-eq v3, v4, :cond_53

    const/16 v4, 0x68

    if-eq v3, v4, :cond_4f

    const/16 v4, 0x6d

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x73

    if-eq v3, v4, :cond_47

    const/16 v4, 0x7a

    if-ne v3, v4, :cond_41

    invoke-direct {p0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTimeZone(Ljava/lang/Object;Ljava/lang/StringBuffer;)V

    goto :goto_a

    :cond_41
    new-instance p1, Ljava/lang/InternalError;

    invoke-direct {p1}, Ljava/lang/InternalError;-><init>()V

    throw p1

    :cond_47
    invoke-virtual {p0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatSeconds(Ljava/lang/Object;Ljava/lang/StringBuffer;)V

    goto :goto_a

    :cond_4b
    invoke-virtual {p0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatMinutes(Ljava/lang/Object;Ljava/lang/StringBuffer;)V

    goto :goto_a

    :cond_4f
    invoke-virtual {p0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatHours(Ljava/lang/Object;Ljava/lang/StringBuffer;)V

    goto :goto_a

    :cond_53
    invoke-virtual {p0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatYear(Ljava/lang/Object;Ljava/lang/StringBuffer;)V

    goto :goto_a

    :cond_57
    invoke-virtual {p0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatMonth(Ljava/lang/Object;Ljava/lang/StringBuffer;)V

    goto :goto_a

    :cond_5b
    invoke-virtual {p0, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatDays(Ljava/lang/Object;Ljava/lang/StringBuffer;)V

    goto :goto_a

    :cond_5f
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract formatDays(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
.end method

.method public abstract formatHours(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
.end method

.method public abstract formatMinutes(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
.end method

.method public abstract formatMonth(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
.end method

.method public abstract formatSeconds(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
.end method

.method public final formatTwoDigits(ILjava/lang/StringBuffer;)V
    .registers 4

    const/16 v0, 0xa

    if-ge p1, v0, :cond_9

    const/16 v0, 0x30

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_9
    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    return-void
.end method

.method public abstract formatYear(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
.end method

.method public abstract toCalendar(Ljava/lang/Object;)Ljava/util/Calendar;
.end method

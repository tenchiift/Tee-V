###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.CalendarParser (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.CalendarParser)
.class public final Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;


# instance fields
.field private final cal:Ljava/util/GregorianCalendar;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/util/GregorianCalendar;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2}, Ljava/util/GregorianCalendar;-><init>(III)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->clear(I)V

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->clear(I)V

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->clear(I)V

    return-void
.end method

.method public static parse(Ljava/lang/String;Ljava/lang/String;)Ljava/util/GregorianCalendar;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->parse()V

    iget-object p0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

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
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v1

    const/16 v2, 0xe

    invoke-virtual {v0, v2, v1}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->skipDigits()V

    return-void
.end method

.method public setDay(I)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

.method public setHours(I)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    const/16 v1, 0xb

    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

.method public setMinutes(I)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    const/16 v1, 0xc

    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

.method public setMonth(I)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    add-int/lit8 p1, p1, -0x1

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

.method public setSeconds(I)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    const/16 v1, 0xd

    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

.method public setTimeZone(Ljava/util/TimeZone;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    invoke-virtual {v0, p1}, Ljava/util/GregorianCalendar;->setTimeZone(Ljava/util/TimeZone;)V

    return-void
.end method

.method public setYear(I)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarParser;->cal:Ljava/util/GregorianCalendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    return-void
.end method

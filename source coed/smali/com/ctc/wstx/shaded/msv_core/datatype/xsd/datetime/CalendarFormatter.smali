###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.CalendarFormatter (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.CalendarFormatter)
.class public final Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;


# static fields
.field private static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;-><init>()V

    return-void
.end method

.method public static format(Ljava/lang/String;Ljava/util/Calendar;)Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/CalendarFormatter;->doFormat(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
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

    check-cast p1, Ljava/util/Calendar;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    return-void
.end method

.method public formatHours(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 4

    check-cast p1, Ljava/util/Calendar;

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    return-void
.end method

.method public formatMinutes(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 4

    check-cast p1, Ljava/util/Calendar;

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    return-void
.end method

.method public formatMonth(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 4

    check-cast p1, Ljava/util/Calendar;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    return-void
.end method

.method public formatSeconds(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 5

    check-cast p1, Ljava/util/Calendar;

    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarFormatter;->formatTwoDigits(ILjava/lang/StringBuffer;)V

    const/16 v0, 0xe

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->isSet(I)Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-eqz p1, :cond_33

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    :goto_1d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_2b

    const-string v0, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1d

    :cond_2b
    const/16 v0, 0x2e

    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_33
    return-void
.end method

.method public formatYear(Ljava/lang/Object;Ljava/lang/StringBuffer;)V
    .registers 6

    check-cast p1, Ljava/util/Calendar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    if-gtz p1, :cond_10

    rsub-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_10
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_14
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_22

    const-string v1, "0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_22
    if-gtz p1, :cond_2a

    const-string p1, "-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2a
    invoke-virtual {p2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public toCalendar(Ljava/lang/Object;)Ljava/util/Calendar;
    .registers 2

    check-cast p1, Ljava/util/Calendar;

    return-object p1
.end method

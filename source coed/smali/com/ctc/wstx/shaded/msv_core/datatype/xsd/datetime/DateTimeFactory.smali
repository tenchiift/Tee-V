###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.DateTimeFactory (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.DateTimeFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/DateTimeFactory;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFromDate(Ljava/lang/Number;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/util/TimeZone;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;
    .registers 11

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v6, p3

    invoke-static/range {v0 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/DateTimeFactory;->createFromDateTime(Ljava/lang/Number;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Number;Ljava/util/TimeZone;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    move-result-object p0

    return-object p0
.end method

.method public static createFromDateTime(Ljava/lang/Number;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Number;Ljava/util/TimeZone;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;
    .registers 15

    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_e

    new-instance v0, Ljava/math/BigInteger;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    move-object p0, v0

    :cond_e
    if-eqz p5, :cond_35

    instance-of v0, p5, Ljava/lang/Integer;

    const/4 v1, 0x3

    if-eqz v0, :cond_24

    new-instance v0, Ljava/math/BigDecimal;

    invoke-virtual {p5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-direct {v0, p5}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/math/BigDecimal;->movePointLeft(I)Ljava/math/BigDecimal;

    move-result-object p5

    :goto_22
    move-object v6, p5

    goto :goto_37

    :cond_24
    instance-of v0, p5, Ljava/math/BigDecimal;

    if-eqz v0, :cond_2f

    check-cast p5, Ljava/math/BigDecimal;

    invoke-virtual {p5, v1}, Ljava/math/BigDecimal;->movePointLeft(I)Ljava/math/BigDecimal;

    move-result-object p5

    goto :goto_22

    :cond_2f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    :cond_35
    const/4 p5, 0x0

    goto :goto_22

    :goto_37
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;

    move-object v1, p0

    check-cast v1, Ljava/math/BigInteger;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/BigDateTimeValueType;-><init>(Ljava/math/BigInteger;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/math/BigDecimal;Ljava/util/TimeZone;)V

    return-object v0
.end method

.method public static createFromTime(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Number;Ljava/util/TimeZone;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;
    .registers 11

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v0, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v0 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/DateTimeFactory;->createFromDateTime(Ljava/lang/Number;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Number;Ljava/util/TimeZone;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/IDateTimeValueType;

    move-result-object p0

    return-object p0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarParser (com.ctc.wstx.shaded.msv_core.datatype.xsd.datetime.AbstractCalendarParser)
.class abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;
.super Ljava/lang/Object;


# instance fields
.field private fidx:I

.field private final flen:I

.field private final format:Ljava/lang/String;

.field private final value:Ljava/lang/String;

.field protected vidx:I

.field private final vlen:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->format:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->flen:I

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vlen:I

    return-void
.end method

.method private static isDigit(C)Z
    .registers 2

    const/16 v0, 0x30

    if-gt v0, p0, :cond_a

    const/16 v0, 0x39

    if-gt p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private peek()C
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vlen:I

    if-ne v0, v1, :cond_a

    const v0, 0xffff

    return v0

    :cond_a
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0
.end method

.method private read()C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vlen:I

    if-eq v0, v1, :cond_11

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private skip(C)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->read()C

    move-result v0

    if-ne v0, p1, :cond_7

    return-void

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public parse()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    :cond_0
    :goto_0
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->fidx:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->flen:I

    if-ge v0, v1, :cond_ef

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->format:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->fidx:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x25

    if-eq v0, v1, :cond_18

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->skip(C)V

    goto :goto_0

    :cond_18
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->format:Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->fidx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->fidx:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x44

    const/4 v2, 0x2

    if-eq v0, v1, :cond_e6

    const/16 v1, 0x4d

    if-eq v0, v1, :cond_dd

    const/16 v1, 0x59

    const/4 v3, -0x1

    const/16 v4, 0x2d

    const/4 v5, 0x1

    if-eq v0, v1, :cond_c1

    const/16 v1, 0x68

    if-eq v0, v1, :cond_b8

    const/16 v1, 0x6d

    if-eq v0, v1, :cond_af

    const/16 v1, 0x73

    if-eq v0, v1, :cond_96

    const/16 v1, 0x7a

    if-ne v0, v1, :cond_90

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->peek()C

    move-result v0

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_58

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->ZERO:Ljava/util/TimeZone;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setTimeZone(Ljava/util/TimeZone;)V

    goto :goto_0

    :cond_58
    const/16 v1, 0x2b

    if-eq v0, v1, :cond_65

    if-ne v0, v4, :cond_5f

    goto :goto_65

    :cond_5f
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/TimeZone;->MISSING:Ljava/util/TimeZone;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setTimeZone(Ljava/util/TimeZone;)V

    goto :goto_0

    :cond_65
    :goto_65
    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    invoke-virtual {p0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v4

    const/16 v6, 0x3a

    invoke-direct {p0, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->skip(C)V

    invoke-virtual {p0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v2

    new-instance v6, Ljava/util/SimpleTimeZone;

    mul-int/lit8 v4, v4, 0x3c

    add-int/2addr v4, v2

    if-ne v0, v1, :cond_7f

    const/4 v3, 0x1

    :cond_7f
    mul-int v4, v4, v3

    const v0, 0xea60

    mul-int v4, v4, v0

    const-string v0, ""

    invoke-direct {v6, v4, v0}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setTimeZone(Ljava/util/TimeZone;)V

    goto/16 :goto_0

    :cond_90
    new-instance v0, Ljava/lang/InternalError;

    invoke-direct {v0}, Ljava/lang/InternalError;-><init>()V

    throw v0

    :cond_96
    invoke-virtual {p0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setSeconds(I)V

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->peek()C

    move-result v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseFractionSeconds()V

    goto/16 :goto_0

    :cond_af
    invoke-virtual {p0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setMinutes(I)V

    goto/16 :goto_0

    :cond_b8
    invoke-virtual {p0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setHours(I)V

    goto/16 :goto_0

    :cond_c1
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->peek()C

    move-result v0

    if-ne v0, v4, :cond_cd

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    goto :goto_ce

    :cond_cd
    const/4 v3, 0x1

    :goto_ce
    const/4 v0, 0x4

    const v1, 0x7fffffff

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v0

    mul-int v3, v3, v0

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setYear(I)V

    goto/16 :goto_0

    :cond_dd
    invoke-virtual {p0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setMonth(I)V

    goto/16 :goto_0

    :cond_e6
    invoke-virtual {p0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->parseInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->setDay(I)V

    goto/16 :goto_0

    :cond_ef
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vlen:I

    if-ne v0, v1, :cond_f6

    return-void

    :cond_f6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final parseBigInteger(II)Ljava/math/BigInteger;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    :goto_2
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->peek()C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_17

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    sub-int v2, v1, v0

    if-gt v2, p2, :cond_17

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    goto :goto_2

    :cond_17
    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    sub-int/2addr p2, v0

    if-lt p2, p1, :cond_2a

    new-instance p1, Ljava/math/BigInteger;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_2a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract parseFractionSeconds()V
.end method

.method public final parseInt(II)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    :goto_2
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->peek()C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_17

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    sub-int v2, v1, v0

    if-ge v2, p2, :cond_17

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    goto :goto_2

    :cond_17
    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    sub-int v1, p2, v0

    if-lt v1, p1, :cond_28

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->value:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract setDay(I)V
.end method

.method public abstract setHours(I)V
.end method

.method public abstract setMinutes(I)V
.end method

.method public abstract setMonth(I)V
.end method

.method public abstract setSeconds(I)V
.end method

.method public abstract setTimeZone(Ljava/util/TimeZone;)V
.end method

.method public abstract setYear(I)V
.end method

.method public final skipDigits()V
    .registers 2

    :goto_0
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->peek()C

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_11

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/datetime/AbstractCalendarParser;->vidx:I

    goto :goto_0

    :cond_11
    return-void
.end method

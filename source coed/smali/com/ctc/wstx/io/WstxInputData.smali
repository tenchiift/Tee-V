###### Class com.ctc.wstx.io.WstxInputData (com.ctc.wstx.io.WstxInputData)
.class public Lcom/ctc/wstx/io/WstxInputData;
.super Ljava/lang/Object;


# static fields
.field private static final ASCII_NAME_CHARS:[Z

.field private static final ASCII_NAME_START_CHARS:[Z

.field public static final CHAR_NULL:C = '\u0000'

.field public static final CHAR_SPACE:C = ' '

.field public static final INT_NULL:C = '\u0000'

.field public static final INT_SPACE:C = ' '

.field public static final MAX_UNICODE_CHAR:I = 0x10ffff


# instance fields
.field protected mCurrInputProcessed:J

.field protected mCurrInputRow:I

.field protected mCurrInputRowStart:I

.field protected mInputBuffer:[C

.field protected mInputEnd:I

.field protected mInputPtr:I

.field protected mXml11:Z


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/16 v0, 0x80

    new-array v1, v0, [Z

    sput-object v1, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_START_CHARS:[Z

    const/16 v2, 0x61

    const/16 v3, 0x7a

    invoke-static {v2, v3}, Lj$/util/stream/IntStream$-CC;->rangeClosed(II)Lj$/util/stream/IntStream;

    move-result-object v4

    new-instance v5, Lcom/ctc/wstx/io/a;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-interface {v4, v5}, Lj$/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    const/16 v4, 0x41

    const/16 v5, 0x5a

    invoke-static {v4, v5}, Lj$/util/stream/IntStream$-CC;->rangeClosed(II)Lj$/util/stream/IntStream;

    move-result-object v6

    new-instance v7, Lcom/ctc/wstx/io/b;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    invoke-interface {v6, v7}, Lj$/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    const/16 v6, 0x5f

    const/4 v7, 0x1

    aput-boolean v7, v1, v6

    new-array v0, v0, [Z

    sput-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_CHARS:[Z

    invoke-static {v2, v3}, Lj$/util/stream/IntStream$-CC;->rangeClosed(II)Lj$/util/stream/IntStream;

    move-result-object v1

    new-instance v2, Lcom/ctc/wstx/io/c;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v2}, Lj$/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    invoke-static {v4, v5}, Lj$/util/stream/IntStream$-CC;->rangeClosed(II)Lj$/util/stream/IntStream;

    move-result-object v1

    new-instance v2, Lcom/ctc/wstx/io/d;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v2}, Lj$/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    const/16 v1, 0x30

    const/16 v2, 0x39

    invoke-static {v1, v2}, Lj$/util/stream/IntStream$-CC;->rangeClosed(II)Lj$/util/stream/IntStream;

    move-result-object v1

    new-instance v2, Lcom/ctc/wstx/io/e;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-interface {v1, v2}, Lj$/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    const/16 v1, 0x2e

    aput-boolean v7, v0, v1

    const/16 v1, 0x2d

    aput-boolean v7, v0, v1

    aput-boolean v7, v0, v6

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    const/4 v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return-void
.end method

.method public static synthetic a(I)V
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/io/WstxInputData;->lambda$static$3(I)V

    return-void
.end method

.method public static synthetic b(I)V
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/io/WstxInputData;->lambda$static$0(I)V

    return-void
.end method

.method public static synthetic c(I)V
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/io/WstxInputData;->lambda$static$2(I)V

    return-void
.end method

.method public static synthetic d(I)V
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/io/WstxInputData;->lambda$static$1(I)V

    return-void
.end method

.method public static synthetic e(I)V
    .registers 1

    invoke-static {p0}, Lcom/ctc/wstx/io/WstxInputData;->lambda$static$4(I)V

    return-void
.end method

.method public static final findIllegalNameChar(Ljava/lang/String;ZZ)I
    .registers 14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ge v0, v2, :cond_9

    return v1

    :cond_9
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x5f

    const/16 v6, 0x5a

    const/16 v7, 0x3a

    const/16 v8, 0x41

    const/16 v9, 0x61

    const/16 v10, 0x7a

    if-gt v4, v10, :cond_2a

    if-ge v4, v9, :cond_3a

    if-ge v4, v8, :cond_25

    if-ne v4, v7, :cond_24

    if-eqz p1, :cond_3a

    :cond_24
    return v3

    :cond_25
    if-le v4, v6, :cond_3a

    if-eq v4, v5, :cond_3a

    return v3

    :cond_2a
    if-eqz p2, :cond_33

    invoke-static {v4}, Lcom/ctc/wstx/util/XmlChars;->is11NameStartChar(C)Z

    move-result v4

    if-nez v4, :cond_3a

    return v3

    :cond_33
    invoke-static {v4}, Lcom/ctc/wstx/util/XmlChars;->is10NameStartChar(C)Z

    move-result v4

    if-nez v4, :cond_3a

    return v3

    :cond_3a
    :goto_3a
    if-ge v2, v0, :cond_76

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-gt v3, v10, :cond_63

    if-lt v3, v9, :cond_45

    goto :goto_72

    :cond_45
    if-gt v3, v6, :cond_60

    if-lt v3, v8, :cond_4a

    goto :goto_72

    :cond_4a
    const/16 v4, 0x30

    if-lt v3, v4, :cond_52

    const/16 v4, 0x39

    if-le v3, v4, :cond_72

    :cond_52
    const/16 v4, 0x2e

    if-eq v3, v4, :cond_72

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_5b

    goto :goto_72

    :cond_5b
    if-ne v3, v7, :cond_75

    if-nez p1, :cond_75

    goto :goto_72

    :cond_60
    if-ne v3, v5, :cond_75

    goto :goto_72

    :cond_63
    if-eqz p2, :cond_6c

    invoke-static {v3}, Lcom/ctc/wstx/util/XmlChars;->is11NameChar(C)Z

    move-result v3

    if-eqz v3, :cond_75

    goto :goto_72

    :cond_6c
    invoke-static {v3}, Lcom/ctc/wstx/util/XmlChars;->is10NameChar(C)Z

    move-result v3

    if-eqz v3, :cond_75

    :cond_72
    :goto_72
    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_75
    return v2

    :cond_76
    return v1
.end method

.method public static final findIllegalNmtokenChar(Ljava/lang/String;ZZ)I
    .registers 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    :goto_5
    if-ge v1, v0, :cond_4d

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x7a

    if-gt v2, v3, :cond_3a

    const/16 v3, 0x61

    if-lt v2, v3, :cond_14

    goto :goto_49

    :cond_14
    const/16 v3, 0x5a

    if-gt v2, v3, :cond_35

    const/16 v3, 0x41

    if-lt v2, v3, :cond_1d

    goto :goto_49

    :cond_1d
    const/16 v3, 0x30

    if-lt v2, v3, :cond_25

    const/16 v3, 0x39

    if-le v2, v3, :cond_49

    :cond_25
    const/16 v3, 0x2e

    if-eq v2, v3, :cond_49

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_2e

    goto :goto_49

    :cond_2e
    const/16 v3, 0x3a

    if-ne v2, v3, :cond_4c

    if-nez p1, :cond_4c

    goto :goto_49

    :cond_35
    const/16 v3, 0x5f

    if-ne v2, v3, :cond_4c

    goto :goto_49

    :cond_3a
    if-eqz p2, :cond_43

    invoke-static {v2}, Lcom/ctc/wstx/util/XmlChars;->is11NameChar(C)Z

    move-result v2

    if-eqz v2, :cond_4c

    goto :goto_49

    :cond_43
    invoke-static {v2}, Lcom/ctc/wstx/util/XmlChars;->is10NameChar(C)Z

    move-result v2

    if-eqz v2, :cond_4c

    :cond_49
    :goto_49
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_4c
    return v1

    :cond_4d
    const/4 p0, -0x1

    return p0
.end method

.method public static getCharDesc(C)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v0

    const-string v1, ")"

    if-eqz v0, :cond_f

    const-string v0, "(CTRL-CHAR, code "

    invoke-static {p0, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const/16 v0, 0xff

    const-string v2, "\' (code "

    const-string v3, "\'"

    if-le p0, v0, :cond_39

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / 0x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final isNameChar(CZZ)Z
    .registers 5

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_33

    const/16 p2, 0x61

    const/4 v0, 0x1

    if-lt p0, p2, :cond_a

    return v0

    :cond_a
    const/16 p2, 0x5a

    const/4 v1, 0x0

    if-gt p0, p2, :cond_2d

    const/16 p2, 0x41

    if-lt p0, p2, :cond_14

    return v0

    :cond_14
    const/16 p2, 0x30

    if-lt p0, p2, :cond_1c

    const/16 p2, 0x39

    if-le p0, p2, :cond_2c

    :cond_1c
    const/16 p2, 0x2e

    if-eq p0, p2, :cond_2c

    const/16 p2, 0x2d

    if-eq p0, p2, :cond_2c

    const/16 p2, 0x3a

    if-ne p0, p2, :cond_2b

    if-nez p1, :cond_2b

    goto :goto_2c

    :cond_2b
    return v1

    :cond_2c
    :goto_2c
    return v0

    :cond_2d
    const/16 p1, 0x5f

    if-ne p0, p1, :cond_32

    return v0

    :cond_32
    return v1

    :cond_33
    if-eqz p2, :cond_3a

    invoke-static {p0}, Lcom/ctc/wstx/util/XmlChars;->is11NameChar(C)Z

    move-result p0

    return p0

    :cond_3a
    invoke-static {p0}, Lcom/ctc/wstx/util/XmlChars;->is10NameChar(C)Z

    move-result p0

    return p0
.end method

.method public static final isNameStartChar(CZZ)Z
    .registers 5

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_22

    const/16 p2, 0x61

    const/4 v0, 0x1

    if-lt p0, p2, :cond_a

    return v0

    :cond_a
    const/16 p2, 0x41

    const/4 v1, 0x0

    if-ge p0, p2, :cond_17

    const/16 p2, 0x3a

    if-ne p0, p2, :cond_16

    if-nez p1, :cond_16

    return v0

    :cond_16
    return v1

    :cond_17
    const/16 p1, 0x5a

    if-le p0, p1, :cond_21

    const/16 p1, 0x5f

    if-ne p0, p1, :cond_20

    goto :goto_21

    :cond_20
    return v1

    :cond_21
    :goto_21
    return v0

    :cond_22
    if-eqz p2, :cond_29

    invoke-static {p0}, Lcom/ctc/wstx/util/XmlChars;->is11NameStartChar(C)Z

    move-result p0

    return p0

    :cond_29
    invoke-static {p0}, Lcom/ctc/wstx/util/XmlChars;->is10NameStartChar(C)Z

    move-result p0

    return p0
.end method

.method public static final isSpaceChar(C)Z
    .registers 2

    const/16 v0, 0x20

    if-gt p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic lambda$static$0(I)V
    .registers 3

    sget-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_START_CHARS:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p0

    return-void
.end method

.method private static synthetic lambda$static$1(I)V
    .registers 3

    sget-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_START_CHARS:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p0

    return-void
.end method

.method private static synthetic lambda$static$2(I)V
    .registers 3

    sget-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_CHARS:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p0

    return-void
.end method

.method private static synthetic lambda$static$3(I)V
    .registers 3

    sget-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_CHARS:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p0

    return-void
.end method

.method private static synthetic lambda$static$4(I)V
    .registers 3

    sget-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_CHARS:[Z

    const/4 v1, 0x1

    aput-boolean v1, v0, p0

    return-void
.end method


# virtual methods
.method public copyBufferStateFrom(Lcom/ctc/wstx/io/WstxInputData;)V
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iput-object v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget-wide v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iput-wide v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget p1, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    iput p1, p0, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return-void
.end method

.method public final isNameChar(C)Z
    .registers 3

    const/16 v0, 0x80

    if-ge p1, v0, :cond_9

    sget-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_CHARS:[Z

    aget-boolean p1, v0, p1

    return p1

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    if-eqz v0, :cond_12

    invoke-static {p1}, Lcom/ctc/wstx/util/XmlChars;->is11NameChar(C)Z

    move-result p1

    return p1

    :cond_12
    invoke-static {p1}, Lcom/ctc/wstx/util/XmlChars;->is10NameChar(C)Z

    move-result p1

    return p1
.end method

.method public final isNameStartChar(C)Z
    .registers 3

    const/16 v0, 0x80

    if-ge p1, v0, :cond_9

    sget-object v0, Lcom/ctc/wstx/io/WstxInputData;->ASCII_NAME_START_CHARS:[Z

    aget-boolean p1, v0, p1

    return p1

    :cond_9
    iget-boolean v0, p0, Lcom/ctc/wstx/io/WstxInputData;->mXml11:Z

    if-eqz v0, :cond_12

    invoke-static {p1}, Lcom/ctc/wstx/util/XmlChars;->is11NameStartChar(C)Z

    move-result p1

    return p1

    :cond_12
    invoke-static {p1}, Lcom/ctc/wstx/util/XmlChars;->is10NameStartChar(C)Z

    move-result p1

    return p1
.end method

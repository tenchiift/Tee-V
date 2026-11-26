###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.AnyURIType (com.ctc.wstx.shaded.msv_core.datatype.xsd.AnyURIType)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Discrete;


# static fields
.field private static final isUric:[Z

.field static final regexp:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->createUricMap()[Z

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->isUric:[Z

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->createRegExp()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->regexp:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const-string v0, "anyURI"

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BuiltinAtomicType;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private static appendByte(Ljava/lang/StringBuffer;I)V
    .registers 3

    const/16 v0, 0x25

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    div-int/lit8 v0, p1, 0x10

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendHex(Ljava/lang/StringBuffer;I)V

    rem-int/lit8 p1, p1, 0x10

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendHex(Ljava/lang/StringBuffer;I)V

    return-void
.end method

.method private static appendEscaped(Ljava/lang/StringBuffer;C)V
    .registers 3

    const/16 v0, 0x7f

    if-ge p1, v0, :cond_8

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    return-void

    :cond_8
    const/16 v0, 0x7ff

    if-ge p1, v0, :cond_1b

    shr-int/lit8 v0, p1, 0x6

    add-int/lit16 v0, v0, 0xc0

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    rem-int/lit8 p1, p1, 0x40

    add-int/lit16 p1, p1, 0x80

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    return-void

    :cond_1b
    const v0, 0xffff

    if-ge p1, v0, :cond_37

    shr-int/lit8 v0, p1, 0xc

    add-int/lit16 v0, v0, 0xe0

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    shr-int/lit8 v0, p1, 0x6

    rem-int/lit8 v0, v0, 0x40

    add-int/lit16 v0, v0, 0x80

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    rem-int/lit8 p1, p1, 0x40

    add-int/lit16 p1, p1, 0x80

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    :cond_37
    return-void
.end method

.method private static appendEscaped(Ljava/lang/StringBuffer;CC)V
    .registers 3

    and-int/lit16 p1, p1, 0x3ff

    shl-int/lit8 p1, p1, 0xa

    and-int/lit16 p2, p2, 0x3ff

    add-int/2addr p1, p2

    shr-int/lit8 p2, p1, 0x12

    add-int/lit16 p2, p2, 0xf0

    invoke-static {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    shr-int/lit8 p2, p1, 0xc

    rem-int/lit8 p2, p2, 0x40

    add-int/lit16 p2, p2, 0x80

    invoke-static {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    shr-int/lit8 p2, p1, 0x6

    rem-int/lit8 p2, p2, 0x40

    add-int/lit16 p2, p2, 0x80

    invoke-static {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    rem-int/lit8 p1, p1, 0x40

    add-int/lit16 p1, p1, 0x80

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendByte(Ljava/lang/StringBuffer;I)V

    return-void
.end method

.method private static appendHex(Ljava/lang/StringBuffer;I)V
    .registers 3

    const/16 v0, 0xa

    if-ge p1, v0, :cond_b

    add-int/lit8 p1, p1, 0x30

    int-to-char p1, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void

    :cond_b
    add-int/lit8 p1, p1, 0x37

    int-to-char p1, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void
.end method

.method public static createRegExp()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;
    .registers 11

    const-string v0, "("

    const-string v1, "(([0-9a-zA-Z]|[\\-_\\.!~\\*\'\\(\\)])|%[0-9a-fA-F]{2}|[:@&=\\+$,])*"

    const-string v2, "(;"

    const-string v3, ")*)"

    invoke-static {v0, v1, v2, v1, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "(/"

    invoke-static {v0, v1, v2, v1, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "(:[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3})?)|(::[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}))"

    const-string v3, "(("

    const-string v4, "(([0-9a-fA-F]{1,4}(:[0-9a-fA-F]{1,4})*(::([0-9a-fA-F]{1,4}(:[0-9a-fA-F]{1,4})*)?)?)|(::([0-9a-fA-F]{1,4}(:[0-9a-fA-F]{1,4})*)?))"

    invoke-static {v3, v4, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "\\["

    const-string v5, "\\]"

    invoke-static {v4, v2, v5}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "((([0-9a-zA-Z]([0-9A-Za-z\\-]*[0-9a-zA-Z])?\\.)*[a-zA-Z]([0-9A-Za-z\\-]*[0-9a-zA-Z])?(\\.)?)|([0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,3})|("

    const-string v5, "))"

    invoke-static {v4, v2, v5}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "(:[0-9]*)?"

    invoke-static {v2, v4}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "(((([0-9a-zA-Z]|[\\-_\\.!~\\*\'\\(\\)])|%[0-9a-fA-F]{2}|[;:&=\\+$,])*@)?"

    const-string v6, ")?"

    invoke-static {v4, v2, v6}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, ")|((([0-9a-zA-Z]|[\\-_\\.!~\\*\'\\(\\)])|%[0-9a-fA-F]{2}|[$,;:@&=\\+])+))"

    invoke-static {v3, v2, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/"

    invoke-static {v4, v1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "(([0-9a-zA-Z]|[\\-_\\.!~\\*\'\\(\\)])|%[0-9a-fA-F]{2}|[;@&=\\+$,])+("

    invoke-static {v4, v1, v6}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "//"

    invoke-static {v7, v2, v0, v1, v6}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, ")|("

    const-string v8, "))(\\?"

    invoke-static {v3, v2, v7, v1, v8}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "([;/\\?:@&=\\+$,\\[\\]]|([0-9a-zA-Z]|[\\-_\\.!~\\*\'\\(\\)])|%[0-9a-fA-F]{2})*"

    invoke-static {v9, v10, v6}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v2, v7, v1, v7}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v1, v4, v8, v10, v6}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[a-zA-Z][A-Za-z0-9\\+\\-\\.]*:(("

    const-string v3, "(([0-9a-zA-Z]|[\\-_\\.!~\\*\'\\(\\)])|%[0-9a-fA-F]{2}|[;\\?:@&=\\+$,])(([;/\\?:@&=\\+$,\\[\\]]|([0-9a-zA-Z]|[\\-_\\.!~\\*\'\\(\\)])|%[0-9a-fA-F]{2}))*"

    invoke-static {v2, v9, v7, v3, v5}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "|"

    const-string v4, ")?(#"

    invoke-static {v0, v2, v3, v1, v4}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v0, v10, v6}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :try_start_7c
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;->createFactory()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;->compile(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    move-result-object v0
    :try_end_84
    .catch Ljava/text/ParseException; {:try_start_7c .. :try_end_84} :catch_85

    return-object v0

    :catch_85
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

.method private static createUricMap()[Z
    .registers 7

    const/16 v0, 0x80

    new-array v0, v0, [Z

    const/16 v1, 0x61

    :goto_6
    const/16 v2, 0x7a

    const/4 v3, 0x1

    if-gt v1, v2, :cond_10

    aput-boolean v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_10
    const/16 v1, 0x41

    :goto_12
    const/16 v2, 0x5a

    if-gt v1, v2, :cond_1b

    aput-boolean v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_1b
    const/16 v1, 0x30

    :goto_1d
    const/16 v2, 0x39

    if-gt v1, v2, :cond_26

    aput-boolean v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_26
    const/16 v1, 0xd

    new-array v2, v1, [C

    fill-array-data v2, :array_4a

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_2f
    if-ge v5, v1, :cond_38

    aget-char v6, v2, v5

    aput-boolean v3, v0, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_2f

    :cond_38
    const/16 v1, 0xa

    new-array v2, v1, [C

    fill-array-data v2, :array_5c

    :goto_3f
    if-ge v4, v1, :cond_48

    aget-char v5, v2, v4

    aput-boolean v3, v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_48
    return-object v0

    nop

    :array_4a
    .array-data 2
        0x2ds
        0x5fs
        0x2es
        0x21s
        0x7es
        0x2as
        0x27s
        0x28s
        0x29s
        0x23s
        0x25s
        0x5bs
        0x5ds
    .end array-data

    nop

    :array_5c
    .array-data 2
        0x3bs
        0x2fs
        0x3fs
        0x3as
        0x40s
        0x26s
        0x3ds
        0x2bs
        0x24s
        0x2cs
    .end array-data
.end method

.method public static escape(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v1, 0x0

    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3c

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x80

    if-ge v2, v3, :cond_22

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->isUric:[Z

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_39

    :cond_22
    const v3, 0xd800

    if-gt v3, v2, :cond_36

    const v3, 0xdc00

    if-ge v2, v3, :cond_36

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v0, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendEscaped(Ljava/lang/StringBuffer;CC)V

    goto :goto_39

    :cond_36
    invoke-static {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->appendEscaped(Ljava/lang/StringBuffer;C)V

    :goto_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_3c
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    return-object p0
.end method


# virtual methods
.method public _createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;
    .registers 4

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->regexp:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;->matches(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_d

    const/4 p1, 0x0

    :cond_d
    return-object p1
.end method

.method public checkFormat(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z
    .registers 3

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->regexp:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;->matches(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public convertToLexicalValue(Ljava/lang/Object;Lcom/ctc/wstx/shaded/msv_core/datatype/SerializationContext;)Ljava/lang/String;
    .registers 3

    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_7

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final countLength(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnicodeUtil;->countLength(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getBaseType()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;

    return-object v0
.end method

.method public getJavaObjectType()Ljava/lang/Class;
    .registers 2

    const-class v0, Ljava/lang/String;

    return-object v0
.end method

.method public final isFacetApplicable(Ljava/lang/String;)I
    .registers 3

    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "minLength"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "maxLength"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "pattern"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "whiteSpace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "enumeration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_33

    :cond_31
    const/4 p1, -0x2

    return p1

    :cond_33
    :goto_33
    const/4 p1, 0x0

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser (com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;
.super Ljava/lang/Object;


# static fields
.field protected static final S_INBRACKETS:I = 0x1

.field protected static final S_INXBRACKETS:I = 0x2

.field protected static final S_NORMAL:I = 0x0

.field static final T_BACKSOLIDUS:I = 0xa

.field static final T_CARET:I = 0xb

.field static final T_CHAR:I = 0x0

.field static final T_COMMENT:I = 0x15

.field static final T_CONDITION:I = 0x17

.field static final T_DOLLAR:I = 0xc

.field static final T_DOT:I = 0x8

.field static final T_EOF:I = 0x1

.field static final T_INDEPENDENT:I = 0x12

.field static final T_LBRACKET:I = 0x9

.field static final T_LOOKAHEAD:I = 0xe

.field static final T_LOOKBEHIND:I = 0x10

.field static final T_LPAREN:I = 0x6

.field static final T_LPAREN2:I = 0xd

.field static final T_MODIFIERS:I = 0x16

.field static final T_NEGATIVELOOKAHEAD:I = 0xf

.field static final T_NEGATIVELOOKBEHIND:I = 0x11

.field static final T_OR:I = 0x2

.field static final T_PLUS:I = 0x4

.field static final T_POSIX_CHARCLASS_START:I = 0x14

.field static final T_QUESTION:I = 0x5

.field static final T_RPAREN:I = 0x7

.field static final T_SET_OPERATIONS:I = 0x13

.field static final T_STAR:I = 0x3

.field static final T_XMLSCHEMA_CC_SUBTRACTION:I = 0x18


# instance fields
.field chardata:I

.field context:I

.field hasBackReferences:Z

.field nexttoken:I

.field offset:I

.field options:I

.field parennumber:I

.field references:Ljava/util/Vector;

.field regex:Ljava/lang/String;

.field regexlen:I

.field resources:Ljava/util/ResourceBundle;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->context:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parennumber:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->setLocale(Ljava/util/Locale;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Locale;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->context:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parennumber:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->setLocale(Ljava/util/Locale;)V

    return-void
.end method

.method private static final hexChar(I)I
    .registers 4

    const/4 v0, -0x1

    const/16 v1, 0x30

    if-ge p0, v1, :cond_6

    return v0

    :cond_6
    const/16 v2, 0x66

    if-le p0, v2, :cond_b

    return v0

    :cond_b
    const/16 v2, 0x39

    if-gt p0, v2, :cond_11

    sub-int/2addr p0, v1

    return p0

    :cond_11
    const/16 v1, 0x41

    if-ge p0, v1, :cond_16

    return v0

    :cond_16
    const/16 v1, 0x46

    if-gt p0, v1, :cond_1d

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_1d
    const/16 v1, 0x61

    if-ge p0, v1, :cond_22

    return v0

    :cond_22
    add-int/lit8 p0, p0, -0x57

    return p0
.end method

.method private final isSet(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->options:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public checkQuestion(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge p1, v0, :cond_10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v0, 0x3f

    if-ne p1, v0, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public decodeEscaped()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_20d

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v2, 0x41

    if-eq v0, v2, :cond_202

    const/16 v2, 0x5a

    if-eq v0, v2, :cond_202

    const/16 v2, 0x6e

    if-eq v0, v2, :cond_201

    const/16 v1, 0x72

    if-eq v0, v1, :cond_1fe

    const/16 v1, 0x78

    const v2, 0x10ffff

    const-string v3, "parser.descape.1"

    if-eq v0, v1, :cond_167

    const/16 v1, 0x7a

    if-eq v0, v1, :cond_202

    const/16 v1, 0x65

    if-eq v0, v1, :cond_164

    const/16 v1, 0x66

    if-eq v0, v1, :cond_161

    packed-switch v0, :pswitch_data_218

    return v0

    :pswitch_33
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    if-nez v0, :cond_e3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v0

    if-ltz v0, :cond_e3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_da

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_da

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_d1

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_d1

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_c8

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_c8

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_bf

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_bf

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_b6

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_b6

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    if-gt v0, v2, :cond_ab

    return v0

    :cond_ab
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.descappe.4"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_b6
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_bf
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_c8
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_d1
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_da
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_e3
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :pswitch_ec
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    if-nez v0, :cond_155

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v0

    if-ltz v0, :cond_155

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_14c

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_14c

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_143

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_143

    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_13a

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_13a

    :goto_136
    mul-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    return v0

    :cond_13a
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_143
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_14c
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_155
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :pswitch_15e
    const/16 v0, 0x9

    return v0

    :cond_161
    const/16 v0, 0xc

    return v0

    :cond_164
    const/16 v0, 0x1b

    return v0

    :cond_167
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    if-nez v0, :cond_1f5

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v1, 0x7b

    if-ne v0, v1, :cond_1c2

    const/4 v0, 0x0

    :goto_177
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_1b9

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-gez v1, :cond_1a7

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v3, 0x7d

    if-ne v1, v3, :cond_19c

    if-gt v0, v2, :cond_191

    return v0

    :cond_191
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.descape.4"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_19c
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.descape.3"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_1a7
    mul-int/lit8 v4, v0, 0x10

    if-gt v0, v4, :cond_1ae

    add-int v0, v4, v1

    goto :goto_177

    :cond_1ae
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.descape.2"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_1b9
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_1c2
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    if-nez v0, :cond_1ec

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v0

    if-ltz v0, :cond_1ec

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-nez v1, :cond_1e3

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hexChar(I)I

    move-result v1

    if-ltz v1, :cond_1e3

    goto/16 :goto_136

    :cond_1e3
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_1ec
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_1f5
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_1fe
    const/16 v0, 0xd

    return v0

    :cond_201
    return v1

    :cond_202
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x2

    const-string v1, "parser.descape.5"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_20d
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.next.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :pswitch_data_218
    .packed-switch 0x74
        :pswitch_15e
        :pswitch_ec
        :pswitch_33
    .end packed-switch
.end method

.method public final ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->resources:Ljava/util/ResourceBundle;

    invoke-virtual {v1, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;-><init>(Ljava/lang/String;I)V

    return-object v0
.end method

.method public getTokenForShorthand(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 8

    const/16 v0, 0x44

    const-string v1, "Nd"

    const/4 v2, 0x0

    const/16 v3, 0x20

    if-eq p1, v0, :cond_82

    const/16 v0, 0x53

    const-string v4, "IsSpace"

    if-eq p1, v0, :cond_74

    const/16 v0, 0x57

    const-string v5, "IsWord"

    if-eq p1, v0, :cond_66

    const/16 v0, 0x64

    const/4 v2, 0x1

    if-eq p1, v0, :cond_58

    const/16 v0, 0x73

    if-eq p1, v0, :cond_4a

    const/16 v0, 0x77

    if-ne p1, v0, :cond_30

    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_2d

    invoke-static {v5, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    return-object p1

    :cond_2d
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_30
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal Error: shorthands: \\u"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x10

    invoke-static {p1, v2}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4a
    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_55

    invoke-static {v4, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    return-object p1

    :cond_55
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_58
    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_63

    invoke-static {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    return-object p1

    :cond_63
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_66
    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_71

    invoke-static {v5, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    return-object p1

    :cond_71
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_74
    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_7f

    invoke-static {v4, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    return-object p1

    :cond_7f
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1

    :cond_82
    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_8d

    invoke-static {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    return-object p1

    :cond_8d
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object p1
.end method

.method public final next()V
    .registers 13

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    const/4 v2, 0x1

    if-lt v0, v1, :cond_d

    const/4 v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->nexttoken:I

    return-void

    :cond_d
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->context:I

    const/16 v3, 0x3a

    const-string v4, "parser.next.1"

    const/16 v5, 0xa

    const/16 v6, 0x5c

    const/16 v7, 0x2d

    const/4 v8, 0x0

    const/16 v9, 0x5b

    if-ne v1, v2, :cond_ab

    const/16 v1, 0x200

    if-eq v0, v7, :cond_8d

    if-eq v0, v9, :cond_4c

    if-eq v0, v6, :cond_33

    goto :goto_68

    :cond_33
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v0, v1, :cond_46

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    goto :goto_a8

    :cond_46
    sub-int/2addr v0, v2

    invoke-virtual {p0, v4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_4c
    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result v1

    if-nez v1, :cond_68

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v1, v4, :cond_68

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_68

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    const/16 v5, 0x14

    goto :goto_a8

    :cond_68
    :goto_68
    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v1

    if-eqz v1, :cond_8b

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v1, v3, :cond_8b

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result v3

    if-eqz v3, :cond_8b

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    :cond_8b
    const/4 v5, 0x0

    goto :goto_a8

    :cond_8d
    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result v0

    if-eqz v0, :cond_8b

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v0, v1, :cond_8b

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v9, :cond_8b

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    const/16 v5, 0x18

    :goto_a8
    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->nexttoken:I

    return-void

    :cond_ab
    const/16 v1, 0x2e

    if-eq v0, v1, :cond_1b8

    const/16 v1, 0x3f

    if-eq v0, v1, :cond_1b6

    const/16 v10, 0x5e

    if-eq v0, v10, :cond_1b3

    const/16 v10, 0x7c

    const/4 v11, 0x2

    if-eq v0, v10, :cond_1b1

    if-eq v0, v9, :cond_1ae

    if-eq v0, v6, :cond_195

    const/4 v5, 0x3

    packed-switch v0, :pswitch_data_1be

    const/4 v5, 0x0

    goto/16 :goto_1ba

    :pswitch_c7
    const/4 v5, 0x4

    goto/16 :goto_1ba

    :pswitch_ca
    const/4 v5, 0x7

    goto/16 :goto_1ba

    :pswitch_cd
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-lt v0, v4, :cond_d4

    goto :goto_dc

    :cond_d4
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-eq v0, v1, :cond_df

    :goto_dc
    const/4 v5, 0x6

    goto/16 :goto_1ba

    :cond_df
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    const-string v6, "parser.next.2"

    if-ge v1, v4, :cond_190

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/2addr v0, v11

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x21

    if-eq v0, v1, :cond_18d

    const/16 v4, 0x23

    if-eq v0, v4, :cond_16a

    if-eq v0, v3, :cond_167

    if-eq v0, v9, :cond_164

    packed-switch v0, :pswitch_data_1ca

    if-eq v0, v7, :cond_126

    const/16 v1, 0x61

    if-gt v1, v0, :cond_10d

    const/16 v1, 0x7a

    if-le v0, v1, :cond_126

    :cond_10d
    const/16 v1, 0x41

    if-gt v1, v0, :cond_116

    const/16 v1, 0x5a

    if-gt v0, v1, :cond_116

    goto :goto_126

    :cond_116
    const/16 v1, 0x28

    if-ne v0, v1, :cond_11e

    const/16 v5, 0x17

    goto/16 :goto_1ba

    :cond_11e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v11

    invoke-virtual {p0, v6, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_126
    :goto_126
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    const/16 v5, 0x16

    goto/16 :goto_1ba

    :pswitch_12f
    const/16 v5, 0x12

    goto/16 :goto_1ba

    :pswitch_133
    const/16 v5, 0xe

    goto/16 :goto_1ba

    :pswitch_137
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v0, v2, :cond_15e

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x3d

    if-ne v0, v2, :cond_14f

    const/16 v5, 0x10

    goto/16 :goto_1ba

    :cond_14f
    if-ne v0, v1, :cond_154

    const/16 v5, 0x11

    goto :goto_1ba

    :cond_154
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v5

    const-string v1, "parser.next.3"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_15e
    sub-int/2addr v0, v5

    invoke-virtual {p0, v6, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_164
    const/16 v5, 0x13

    goto :goto_1ba

    :cond_167
    const/16 v5, 0xd

    goto :goto_1ba

    :cond_16a
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    const/16 v4, 0x29

    if-ge v1, v3, :cond_17e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v4, :cond_16a

    :cond_17e
    if-ne v0, v4, :cond_183

    const/16 v5, 0x15

    goto :goto_1ba

    :cond_183
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v2

    const-string v1, "parser.next.4"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_18d
    const/16 v5, 0xf

    goto :goto_1ba

    :cond_190
    invoke-virtual {p0, v6, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_195
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v0, v1, :cond_1a8

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    goto :goto_1ba

    :cond_1a8
    sub-int/2addr v0, v2

    invoke-virtual {p0, v4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_1ae
    const/16 v5, 0x9

    goto :goto_1ba

    :cond_1b1
    const/4 v5, 0x2

    goto :goto_1ba

    :cond_1b3
    const/16 v5, 0xb

    goto :goto_1ba

    :cond_1b6
    const/4 v5, 0x5

    goto :goto_1ba

    :cond_1b8
    const/16 v5, 0x8

    :goto_1ba
    :pswitch_1ba
    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->nexttoken:I

    return-void

    nop

    :pswitch_data_1be
    .packed-switch 0x28
        :pswitch_cd
        :pswitch_ca
        :pswitch_1ba
        :pswitch_c7
    .end packed-switch

    :pswitch_data_1ca
    .packed-switch 0x3c
        :pswitch_137
        :pswitch_133
        :pswitch_12f
    .end packed-switch
.end method

.method public declared-synchronized parse(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->options:I

    const/4 p2, 0x0

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->setContext(I)V

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parennumber:I

    iput-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hasBackReferences:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->stripExtendedComment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    goto :goto_23

    :catchall_21
    move-exception p1

    goto :goto_6c

    :cond_23
    :goto_23
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ne v0, v1, :cond_65

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    if-eqz v0, :cond_63

    :goto_3c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge p2, v0, :cond_5e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    invoke-virtual {v0, p2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parennumber:I

    iget v2, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;->refNumber:I

    if-le v1, v2, :cond_55

    add-int/lit8 p2, p2, 0x1

    goto :goto_3c

    :cond_55
    const-string p1, "parser.parse.2"

    iget p2, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;->position:I

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object p1

    throw p1

    :cond_5e
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    invoke-virtual {p2}, Ljava/util/Vector;->removeAllElements()V
    :try_end_63
    .catchall {:try_start_1 .. :try_end_63} :catchall_21

    :cond_63
    monitor-exit p0

    return-object p1

    :cond_65
    :try_start_65
    const-string p1, "parser.parse.1"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object p1

    throw p1

    :goto_6c
    monitor-exit p0
    :try_end_6d
    .catchall {:try_start_65 .. :try_end_6d} :catchall_21

    throw p1
.end method

.method public parseAtom()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    const-string v1, "parser.atom.4"

    const/4 v2, 0x1

    if-eqz v0, :cond_e0

    const/4 v3, 0x6

    if-eq v0, v3, :cond_db

    const/16 v3, 0xd

    if-eq v0, v3, :cond_d6

    const/16 v3, 0x12

    if-eq v0, v3, :cond_d1

    const/16 v3, 0x13

    if-eq v0, v3, :cond_cc

    const/16 v3, 0x16

    if-eq v0, v3, :cond_c7

    const/16 v3, 0x17

    if-eq v0, v3, :cond_c2

    packed-switch v0, :pswitch_data_130

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :pswitch_2b
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v1, 0x43

    if-eq v0, v1, :cond_b2

    const/16 v1, 0x44

    if-eq v0, v1, :cond_aa

    const/16 v1, 0x49

    if-eq v0, v1, :cond_a5

    const/16 v1, 0x50

    if-eq v0, v1, :cond_92

    const/16 v1, 0x53

    if-eq v0, v1, :cond_aa

    const/16 v1, 0x69

    if-eq v0, v1, :cond_8d

    const/16 v1, 0x6e

    if-eq v0, v1, :cond_77

    const/16 v1, 0x70

    if-eq v0, v1, :cond_92

    const/16 v1, 0x57

    if-eq v0, v1, :cond_aa

    const/16 v1, 0x58

    if-eq v0, v1, :cond_72

    packed-switch v0, :pswitch_data_13a

    packed-switch v0, :pswitch_data_150

    packed-switch v0, :pswitch_data_15e

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    goto :goto_9a

    :pswitch_63
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_g()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_68
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_c()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_6d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBackreference()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_72
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_X()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_77
    :pswitch_77
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->decodeEscaped()I

    move-result v0

    const/high16 v1, 0x10000

    if-ge v0, v1, :cond_84

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    goto :goto_9a

    :cond_84
    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->decomposeToSurrogates(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createString(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;

    move-result-object v0

    goto :goto_9a

    :cond_8d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_i()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_92
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_pP(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    if-eqz v0, :cond_9e

    :goto_9a
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_9e
    const-string v0, "parser.atom.5"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_a5
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_I()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_aa
    :pswitch_aa
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->getTokenForShorthand(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_b2
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_C()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_b7
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseCharacterClass(Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    return-object v0

    :pswitch_bc
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_dot:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0

    :cond_c2
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processCondition()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_c7
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processModifiers()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_cc
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseSetOperations()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    return-object v0

    :cond_d1
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processIndependent()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_d6
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processParen2()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_db
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processParen()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_e0
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v3, 0x5d

    if-eq v0, v3, :cond_128

    const/16 v3, 0x7b

    if-eq v0, v3, :cond_128

    const/16 v3, 0x7d

    if-eq v0, v3, :cond_128

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v3

    if-eqz v3, :cond_127

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v3

    if-nez v3, :cond_127

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result v3

    if-eqz v3, :cond_127

    int-to-char v0, v1

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    int-to-char v1, v1

    const/4 v3, 0x2

    new-array v3, v3, [C

    const/4 v4, 0x0

    aput-char v0, v3, v4

    aput-char v1, v3, v2

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/String;-><init>([C)V

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createString(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createParen(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    :cond_127
    return-object v0

    :cond_128
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :pswitch_data_130
    .packed-switch 0x8
        :pswitch_bc
        :pswitch_b7
        :pswitch_2b
    .end packed-switch

    :pswitch_data_13a
    .packed-switch 0x31
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
        :pswitch_6d
    .end packed-switch

    :pswitch_data_150
    .packed-switch 0x63
        :pswitch_68
        :pswitch_aa
        :pswitch_77
        :pswitch_77
        :pswitch_63
    .end packed-switch

    :pswitch_data_15e
    .packed-switch 0x72
        :pswitch_77
        :pswitch_aa
        :pswitch_77
        :pswitch_77
        :pswitch_77
        :pswitch_aa
        :pswitch_77
    .end packed-switch
.end method

.method public parseCharacterClass(Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->setContext(I)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v2

    const/16 v3, 0x5e

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-nez v2, :cond_31

    iget v2, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    if-ne v2, v3, :cond_31

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    if-eqz p1, :cond_22

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createNRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    :goto_20
    const/4 v6, 0x1

    goto :goto_36

    :cond_22
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v5

    const v2, 0x10ffff

    invoke-virtual {v5, v4, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    goto :goto_20

    :cond_31
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    const/4 v6, 0x0

    :goto_36
    const/4 v7, 0x1

    :goto_37
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v8

    const-string v9, "parser.cc.2"

    if-eq v8, v1, :cond_16a

    const/16 v10, 0x5d

    if-nez v8, :cond_4b

    iget v11, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    if-ne v11, v10, :cond_4b

    if-nez v7, :cond_4b

    goto/16 :goto_16a

    :cond_4b
    iget v7, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v11, 0xa

    if-ne v8, v11, :cond_ac

    const/16 v8, 0x43

    if-eq v7, v8, :cond_a5

    const/16 v8, 0x44

    if-eq v7, v8, :cond_9d

    const/16 v8, 0x49

    if-eq v7, v8, :cond_a5

    const/16 v8, 0x50

    if-eq v7, v8, :cond_88

    const/16 v8, 0x53

    if-eq v7, v8, :cond_9d

    const/16 v8, 0x57

    if-eq v7, v8, :cond_9d

    const/16 v8, 0x69

    if-eq v7, v8, :cond_a5

    const/16 v8, 0x70

    if-eq v7, v8, :cond_88

    const/16 v8, 0x73

    if-eq v7, v8, :cond_9d

    const/16 v8, 0x77

    if-eq v7, v8, :cond_9d

    const/16 v8, 0x63

    if-eq v7, v8, :cond_a5

    const/16 v8, 0x64

    if-eq v7, v8, :cond_9d

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->decodeEscaped()I

    move-result v7

    :cond_85
    const/4 v8, 0x0

    goto/16 :goto_10f

    :cond_88
    iget v8, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v0, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_pP(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v12

    if-eqz v12, :cond_96

    invoke-virtual {v2, v12}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    :goto_93
    const/4 v8, 0x1

    goto/16 :goto_10f

    :cond_96
    const-string v1, "parser.atom.5"

    invoke-virtual {v0, v1, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v1

    throw v1

    :cond_9d
    invoke-virtual {v0, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->getTokenForShorthand(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_93

    :cond_a5
    invoke-virtual {v0, v2, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processCIinCharacterClass(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result v7

    if-gez v7, :cond_85

    goto :goto_93

    :cond_ac
    const/16 v12, 0x14

    if-ne v8, v12, :cond_85

    iget-object v8, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    const/16 v12, 0x3a

    iget v13, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v8, v12, v13}, Ljava/lang/String;->indexOf(II)I

    move-result v8

    const-string v12, "parser.cc.1"

    if-ltz v8, :cond_108

    iget-object v13, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    iget v14, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v13, v14}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-ne v13, v3, :cond_cf

    iget v13, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/2addr v13, v1

    iput v13, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    const/4 v13, 0x0

    goto :goto_d0

    :cond_cf
    const/4 v13, 0x1

    :goto_d0
    iget-object v14, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    iget v15, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v14, v15, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0x200

    invoke-direct {v0, v15}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result v15

    invoke-static {v14, v13, v15}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;ZZ)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v13

    if-eqz v13, :cond_ff

    invoke-virtual {v2, v13}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    add-int/lit8 v13, v8, 0x1

    iget v14, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v13, v14, :cond_fa

    iget-object v14, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v14, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-ne v13, v10, :cond_fa

    add-int/lit8 v8, v8, 0x2

    iput v8, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    goto :goto_93

    :cond_fa
    invoke-virtual {v0, v12, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v1

    throw v1

    :cond_ff
    const-string v1, "parser.cc.3"

    iget v2, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v1

    throw v1

    :cond_108
    iget v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v0, v12, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v1

    throw v1

    :goto_10f
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    if-nez v8, :cond_150

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v8

    if-nez v8, :cond_14d

    iget v8, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v12, 0x2d

    if-eq v8, v12, :cond_121

    goto :goto_14d

    :cond_121
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v8

    if-eq v8, v1, :cond_146

    if-nez v8, :cond_137

    iget v9, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    if-ne v9, v10, :cond_137

    invoke-virtual {v2, v7, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    invoke-virtual {v2, v12, v12}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    goto :goto_150

    :cond_137
    iget v9, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    if-ne v8, v11, :cond_13f

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->decodeEscaped()I

    move-result v9

    :cond_13f
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {v2, v7, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    goto :goto_150

    :cond_146
    iget v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v0, v9, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v1

    throw v1

    :cond_14d
    :goto_14d
    invoke-virtual {v2, v7, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :cond_150
    :goto_150
    const/16 v7, 0x400

    invoke-direct {v0, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result v7

    if-eqz v7, :cond_167

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v7

    if-nez v7, :cond_167

    iget v7, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v8, 0x2c

    if-ne v7, v8, :cond_167

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    :cond_167
    const/4 v7, 0x0

    goto/16 :goto_37

    :cond_16a
    :goto_16a
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v3

    if-eq v3, v1, :cond_185

    if-nez p1, :cond_178

    if-eqz v6, :cond_178

    invoke-virtual {v5, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->subtractRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    move-object v2, v5

    :cond_178
    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->setContext(I)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v2

    :cond_185
    iget v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v0, v9, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v1

    throw v1
.end method

.method public parseFactor()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    packed-switch v0, :pswitch_data_15c

    :pswitch_7
    goto :goto_4c

    :pswitch_8
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createEmpty()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_10
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processNegativelookbehind()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_15
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processLookbehind()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_1a
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processNegativelookahead()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_1f
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processLookahead()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_24
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processDollar()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_29
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processCaret()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :pswitch_2e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v1, 0x3c

    if-eq v0, v1, :cond_156

    const/16 v1, 0x3e

    if-eq v0, v1, :cond_151

    const/16 v1, 0x5a

    if-eq v0, v1, :cond_14c

    const/16 v1, 0x62

    if-eq v0, v1, :cond_147

    const/16 v1, 0x7a

    if-eq v0, v1, :cond_142

    const/16 v1, 0x41

    if-eq v0, v1, :cond_13d

    const/16 v1, 0x42

    if-eq v0, v1, :cond_138

    :goto_4c
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseAtom()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-eqz v1, :cond_70

    const/4 v2, 0x3

    if-eq v1, v2, :cond_6b

    const/4 v2, 0x4

    if-eq v1, v2, :cond_66

    const/4 v2, 0x5

    if-eq v1, v2, :cond_61

    goto/16 :goto_137

    :cond_61
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processQuestion(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_66
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processPlus(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_6b
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processStar(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_70
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v2, 0x7b

    if-ne v1, v2, :cond_137

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v1, v2, :cond_137

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x30

    if-lt v1, v2, :cond_12e

    const/16 v4, 0x39

    if-gt v1, v4, :cond_12e

    add-int/lit8 v5, v1, -0x30

    :goto_8e
    iget v6, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    const-string v7, "parser.quantifier.5"

    if-ge v3, v6, :cond_b0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-lt v1, v2, :cond_af

    if-gt v1, v4, :cond_af

    mul-int/lit8 v5, v5, 0xa

    add-int/2addr v5, v1

    sub-int/2addr v5, v2

    if-ltz v5, :cond_a8

    move v3, v6

    goto :goto_8e

    :cond_a8
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v7, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_af
    move v3, v6

    :cond_b0
    const/16 v6, 0x2c

    if-ne v1, v6, :cond_101

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v3, v1, :cond_f8

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-lt v1, v2, :cond_f4

    if-gt v1, v4, :cond_f4

    add-int/lit8 v3, v1, -0x30

    :goto_c6
    iget v8, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v6, v8, :cond_e6

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v8, v6, 0x1

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-lt v1, v2, :cond_e5

    if-gt v1, v4, :cond_e5

    mul-int/lit8 v3, v3, 0xa

    add-int/2addr v3, v1

    sub-int/2addr v3, v2

    if-ltz v3, :cond_de

    move v6, v8

    goto :goto_c6

    :cond_de
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v7, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_e5
    move v6, v8

    :cond_e6
    if-gt v5, v3, :cond_eb

    move v2, v3

    move v3, v6

    goto :goto_102

    :cond_eb
    const-string v0, "parser.quantifier.4"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_f4
    const/4 v3, -0x1

    move v3, v6

    const/4 v2, -0x1

    goto :goto_102

    :cond_f8
    const-string v0, "parser.quantifier.3"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_101
    move v2, v5

    :goto_102
    const/16 v4, 0x7d

    if-ne v1, v4, :cond_125

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->checkQuestion(I)Z

    move-result v1

    if-eqz v1, :cond_115

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createNGClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object v0

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    goto :goto_11b

    :cond_115
    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object v0

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    :goto_11b
    invoke-virtual {v0, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->setMin(I)V

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;->setMax(I)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_125
    const-string v0, "parser.quantifier.2"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_12e
    const-string v0, "parser.quantifier.1"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_137
    :goto_137
    return-object v0

    :cond_138
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_B()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_13d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_A()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_142
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_z()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_147
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_b()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_14c
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_Z()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_151
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_gt()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    :cond_156
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->processBacksolidus_lt()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_15c
    .packed-switch 0xa
        :pswitch_2e
        :pswitch_29
        :pswitch_24
        :pswitch_7
        :pswitch_1f
        :pswitch_1a
        :pswitch_15
        :pswitch_10
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method public parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseTerm()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    const/4 v1, 0x0

    :goto_5
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_21

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    if-nez v1, :cond_19

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createUnion()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    move-object v0, v1

    :cond_19
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseTerm()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_5

    :cond_21
    return-object v0
.end method

.method public parseSetOperations()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseCharacterClass(Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    :goto_5
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v2

    const/4 v3, 0x7

    if-eq v2, v3, :cond_5a

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/4 v4, 0x4

    const/16 v5, 0x26

    const/16 v6, 0x2d

    if-nez v2, :cond_19

    if-eq v3, v6, :cond_1b

    if-eq v3, v5, :cond_1b

    :cond_19
    if-ne v2, v4, :cond_4f

    :cond_1b
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v7

    const/16 v8, 0x9

    if-ne v7, v8, :cond_44

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseCharacterClass(Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v7

    if-ne v2, v4, :cond_30

    invoke-virtual {v1, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_5

    :cond_30
    if-ne v3, v6, :cond_36

    invoke-virtual {v1, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->subtractRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_5

    :cond_36
    if-ne v3, v5, :cond_3c

    invoke-virtual {v1, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->intersectRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_5

    :cond_3c
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "ASSERT"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_44
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.ope.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_4f
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.ope.2"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_5a
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v1
.end method

.method public parseTerm()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_30

    const/4 v2, 0x7

    if-eq v0, v2, :cond_30

    const/4 v3, 0x1

    if-ne v0, v3, :cond_e

    goto :goto_30

    :cond_e
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseFactor()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    const/4 v4, 0x0

    :goto_13
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v5

    if-eq v5, v1, :cond_2f

    if-eq v5, v2, :cond_2f

    if-eq v5, v3, :cond_2f

    if-nez v4, :cond_27

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createConcat()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    move-object v0, v4

    :cond_27
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseFactor()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    goto :goto_13

    :cond_2f
    return-object v0

    :cond_30
    :goto_30
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createEmpty()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0
.end method

.method public processBackreference()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    add-int/lit8 v0, v0, -0x30

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createBackReference(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$StringToken;

    move-result-object v1

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hasBackReferences:Z

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    if-nez v2, :cond_16

    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    :cond_16
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v4, v4, -0x2

    invoke-direct {v3, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;-><init>(II)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v1
.end method

.method public processBacksolidus_A()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_stringbeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processBacksolidus_B()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_wordedge:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processBacksolidus_C()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    const-string v0, "parser.process.1"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processBacksolidus_I()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    const-string v0, "parser.process.1"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processBacksolidus_X()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getCombiningCharacterSequence()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0
.end method

.method public processBacksolidus_Z()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_stringend2:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processBacksolidus_b()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordedge:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processBacksolidus_c()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v0, v1, :cond_21

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const v1, 0xffe0

    and-int/2addr v1, v0

    const/16 v2, 0x40

    if-ne v1, v2, :cond_21

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sub-int/2addr v0, v2

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    return-object v0

    :cond_21
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.atom.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processBacksolidus_g()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getGraphemePattern()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    return-object v0
.end method

.method public processBacksolidus_gt()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processBacksolidus_i()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    const/16 v0, 0x69

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$CharToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0
.end method

.method public processBacksolidus_lt()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordbeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processBacksolidus_pP(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_40

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->chardata:I

    const/16 v2, 0x7b

    if-ne v0, v2, :cond_40

    const/16 v0, 0x70

    if-ne p1, v0, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    const/16 v3, 0x7d

    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-ltz v2, :cond_37

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v3, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/2addr v2, v1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    const/16 v1, 0x200

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->isSet(I)Z

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;ZZ)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    return-object p1

    :cond_37
    const-string p1, "parser.atom.3"

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object p1

    throw p1

    :cond_40
    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr p1, v1

    const-string v0, "parser.atom.2"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object p1

    throw p1
.end method

.method public processBacksolidus_z()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_stringend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processCIinCharacterClass(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->decodeEscaped()I

    move-result p1

    return p1
.end method

.method public processCaret()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_linebeginning:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processCondition()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v1, v0, 0x1

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v1, v2, :cond_c1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x31

    const/4 v2, 0x7

    const/4 v3, 0x0

    const-string v4, "parser.factor.1"

    const/4 v5, 0x1

    if-gt v1, v0, :cond_53

    const/16 v1, 0x39

    if-gt v0, v1, :cond_53

    add-int/lit8 v0, v0, -0x30

    iput-boolean v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hasBackReferences:Z

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    if-nez v1, :cond_2a

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    :cond_2a
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->references:Ljava/util/Vector;

    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;

    iget v7, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-direct {v6, v0, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;-><init>(II)V

    invoke-virtual {v1, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/2addr v1, v5

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v6, 0x29

    if-ne v1, v6, :cond_4c

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/2addr v1, v5

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    move-object v1, v3

    goto :goto_7e

    :cond_4c
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_53
    const/16 v1, 0x3f

    if-ne v0, v1, :cond_5c

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    :cond_5c
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseFactor()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    iget v1, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/16 v6, 0x8

    if-eq v1, v6, :cond_75

    packed-switch v1, :pswitch_data_c8

    const-string v0, "parser.factor.5"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_75
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    if-ne v1, v2, :cond_b9

    :pswitch_7b
    const/4 v1, -0x1

    move-object v1, v0

    const/4 v0, -0x1

    :goto_7e
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v6

    iget v7, v6, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_a3

    invoke-virtual {v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v3

    if-ne v3, v8, :cond_9a

    invoke-virtual {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v3

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v6

    goto :goto_a3

    :cond_9a
    const-string v0, "parser.factor.6"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_a3
    :goto_a3
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v7

    if-ne v7, v2, :cond_b1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {v0, v1, v6, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createCondition(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;

    move-result-object v0

    return-object v0

    :cond_b1
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v5

    invoke-virtual {p0, v4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_b9
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    sub-int/2addr v0, v5

    invoke-virtual {p0, v4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_c1
    const-string v1, "parser.factor.4"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :pswitch_data_c8
    .packed-switch 0x14
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
    .end packed-switch
.end method

.method public processDollar()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_lineend:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    return-object v0
.end method

.method public processIndependent()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    const/16 v0, 0x18

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_18
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processLookahead()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    const/16 v0, 0x14

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_18
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processLookbehind()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    const/16 v0, 0x16

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_18
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processModifiers()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v2, 0x0

    :goto_3
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v3, v4, :cond_1e

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->getOptionValue(I)I

    move-result v3

    if-nez v3, :cond_16

    goto :goto_1e

    :cond_16
    or-int/2addr v2, v3

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    goto :goto_3

    :cond_1e
    :goto_1e
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    const-string v5, "parser.factor.2"

    if-ge v3, v4, :cond_a1

    const/16 v4, 0x2d

    if-ne v1, v4, :cond_57

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    :goto_2e
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v3, v4, :cond_49

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regex:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->getOptionValue(I)I

    move-result v3

    if-nez v3, :cond_41

    goto :goto_49

    :cond_41
    or-int/2addr v0, v3

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    goto :goto_2e

    :cond_49
    :goto_49
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->regexlen:I

    if-ge v3, v4, :cond_50

    goto :goto_57

    :cond_50
    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0, v5, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_57
    :goto_57
    const/16 v3, 0x3a

    if-ne v1, v3, :cond_82

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createModifierGroup(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;II)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_77

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_77
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_82
    const/16 v3, 0x29

    if-ne v1, v3, :cond_98

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createModifierGroup(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;II)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;

    move-result-object v0

    return-object v0

    :cond_98
    const-string v0, "parser.factor.3"

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0

    :cond_a1
    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0, v5, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processNegativelookahead()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    const/16 v0, 0x15

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_18
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processNegativelookbehind()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    const/16 v0, 0x17

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_18

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_18
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processParen()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parennumber:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parennumber:I

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createParen(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_1c

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_1c
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processParen2()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parseRegex()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createParen(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ParenToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_17

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    return-object v0

    :cond_17
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->offset:I

    add-int/lit8 v0, v0, -0x1

    const-string v1, "parser.factor.1"

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->ex(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;

    move-result-object v0

    throw v0
.end method

.method public processPlus(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_16

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createNGClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createConcat(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;

    move-result-object p1

    return-object p1

    :cond_16
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createConcat(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConcatToken;

    move-result-object p1

    return-object p1
.end method

.method public processQuestion(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createUnion()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1c

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createEmpty()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-object v0

    :cond_1c
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createEmpty()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$UnionToken;->addChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-object v0
.end method

.method public processStar(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->read()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_12

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->next()V

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createNGClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object p1

    return-object p1

    :cond_12
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createClosure(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ClosureToken;

    move-result-object p1

    return-object p1
.end method

.method public final read()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->nexttoken:I

    return v0
.end method

.method public final setContext(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->context:I

    return-void
.end method

.method public setLocale(Ljava/util/Locale;)V
    .registers 5

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".message"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->resources:Ljava/util/ResourceBundle;
    :try_end_23
    .catch Ljava/util/MissingResourceException; {:try_start_0 .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p1

    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Installation Problem???  Couldn\'t load messages: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser.ReferencePosition (com.ctc.wstx.shaded.msv_core.datatype.regexp.RegexParser$ReferencePosition)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReferencePosition"
.end annotation


# instance fields
.field position:I

.field refNumber:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;->refNumber:I

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser$ReferencePosition;->position:I

    return-void
.end method

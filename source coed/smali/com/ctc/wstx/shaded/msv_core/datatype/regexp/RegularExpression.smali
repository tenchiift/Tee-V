###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression (com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field static final CARRIAGE_RETURN:I = 0xd

.field static final DEBUG:Z = false

.field static final EXTENDED_COMMENT:I = 0x10

.field static final IGNORE_CASE:I = 0x2

.field static final LINE_FEED:I = 0xa

.field static final LINE_SEPARATOR:I = 0x2028

.field static final MULTIPLE_LINES:I = 0x8

.field static final PARAGRAPH_SEPARATOR:I = 0x2029

.field static final PROHIBIT_FIXED_STRING_OPTIMIZATION:I = 0x100

.field static final PROHIBIT_HEAD_CHARACTER_OPTIMIZATION:I = 0x80

.field static final SINGLE_LINE:I = 0x4

.field static final SPECIAL_COMMA:I = 0x400

.field static final UNICODE_WORD_BOUNDARY:I = 0x40

.field static final USE_UNICODE_CATEGORY:I = 0x20

.field private static final WT_IGNORE:I = 0x0

.field private static final WT_LETTER:I = 0x1

.field private static final WT_OTHER:I = 0x2

.field static final XMLSCHEMA_MODE:I = 0x200


# instance fields
.field transient context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

.field transient firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

.field transient fixedString:Ljava/lang/String;

.field transient fixedStringOnly:Z

.field transient fixedStringOptions:I

.field transient fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

.field hasBackReferences:Z

.field transient minlength:I

.field nofparen:I

.field transient numberOfClosures:I

.field transient operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

.field options:I

.field regex:Ljava/lang/String;

.field tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->hasBackReferences:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOnly:Z

    invoke-virtual {p0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->setPattern(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;IZI)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOnly:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    iput p5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    iput-boolean p4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->hasBackReferences:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->hasBackReferences:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOnly:Z

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->setPattern(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    .registers 13

    iget v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_1de

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_1fc

    new-instance p2, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unknown token type: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :pswitch_21
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;

    iget v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->refNumber:I

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-nez v1, :cond_2b

    move-object v1, v3

    goto :goto_2f

    :cond_2b
    invoke-direct {p0, v1, v3, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v1

    :goto_2f
    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-direct {p0, v2, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ConditionToken;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-nez p1, :cond_3a

    goto :goto_3e

    :cond_3a
    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    :goto_3e
    invoke-static {p2, v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createCondition(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;

    move-result-object p1

    return-object p1

    :pswitch_43
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-direct {p0, v0, v3, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p3

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->getOptions()I

    move-result v0

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$ModifierToken;->getOptionsMask()I

    move-result p1

    invoke-static {p2, p3, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createModifier(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;II)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ModifierOp;

    move-result-object p1

    return-object p1

    :pswitch_5a
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    invoke-direct {p0, p1, v3, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createIndependent(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    return-object p1

    :pswitch_67
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    invoke-direct {p0, p1, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    const/16 p3, 0x17

    invoke-static {p3, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    return-object p1

    :pswitch_76
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    invoke-direct {p0, p1, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    const/16 p3, 0x16

    invoke-static {p3, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    return-object p1

    :pswitch_85
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    invoke-direct {p0, p1, v3, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    const/16 p3, 0x15

    invoke-static {p3, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    return-object p1

    :pswitch_94
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    invoke-direct {p0, p1, v3, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    const/16 p3, 0x14

    invoke-static {p3, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createLook(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    return-object p1

    :pswitch_a3
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getReferenceNumber()I

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createBackReference(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    move-result-object p1

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object p1

    :pswitch_ae
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createDot()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object p1

    :pswitch_b5
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createString(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$StringOp;

    move-result-object p1

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object p1

    :pswitch_c0
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChar()I

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createAnchor(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    move-result-object p1

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object p1

    :pswitch_cb
    return-object p2

    :pswitch_cc
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getParenNumber()I

    move-result v0

    if-nez v0, :cond_db

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    return-object p1

    :cond_db
    if-eqz p3, :cond_f7

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getParenNumber()I

    move-result v0

    invoke-static {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createCapture(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    move-result-object p2

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getParenNumber()I

    move-result p1

    neg-int p1, p1

    invoke-static {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createCapture(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    move-result-object p1

    return-object p1

    :cond_f7
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getParenNumber()I

    move-result v0

    neg-int v0, v0

    invoke-static {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createCapture(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    move-result-object p2

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getParenNumber()I

    move-result p1

    invoke-static {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createCapture(ILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    move-result-object p1

    return-object p1

    :pswitch_111
    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createRange(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$RangeOp;

    move-result-object p1

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object p1

    :pswitch_118
    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMin()I

    move-result v3

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMax()I

    move-result v4

    if-ltz v3, :cond_132

    if-ne v3, v4, :cond_132

    :goto_128
    if-ge v2, v3, :cond_131

    invoke-direct {p0, v0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2

    add-int/lit8 v2, v2, 0x1

    goto :goto_128

    :cond_131
    return-object p2

    :cond_132
    if-lez v3, :cond_137

    if-lez v4, :cond_137

    sub-int/2addr v4, v3

    :cond_137
    const/16 v5, 0x9

    if-lez v4, :cond_157

    move-object v7, p2

    const/4 v6, 0x0

    :goto_13d
    if-ge v6, v4, :cond_181

    iget v8, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-ne v8, v5, :cond_145

    const/4 v8, 0x1

    goto :goto_146

    :cond_145
    const/4 v8, 0x0

    :goto_146
    invoke-static {v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createQuestion(Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object v8

    iput-object p2, v8, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    invoke-direct {p0, v0, v7, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v7

    invoke-virtual {v8, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;->setChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V

    add-int/lit8 v6, v6, 0x1

    move-object v7, v8

    goto :goto_13d

    :cond_157
    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-ne p1, v5, :cond_161

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createNonGreedyClosure()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    :goto_15f
    move-object v7, p1

    goto :goto_178

    :cond_161
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMinLength()I

    move-result p1

    if-nez p1, :cond_172

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->numberOfClosures:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->numberOfClosures:I

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createClosure(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    goto :goto_15f

    :cond_172
    const/4 p1, -0x1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createClosure(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;

    move-result-object p1

    goto :goto_15f

    :goto_178
    iput-object p2, v7, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    invoke-direct {p0, v0, v7, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    invoke-virtual {v7, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ChildOp;->setChild(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V

    :cond_181
    if-lez v3, :cond_18c

    :goto_183
    if-ge v2, v3, :cond_18c

    invoke-direct {p0, v0, v7, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_183

    :cond_18c
    return-object v7

    :pswitch_18d
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createUnion(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;

    move-result-object v0

    :goto_195
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result v1

    if-ge v2, v1, :cond_1a9

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v1

    invoke-direct {p0, v1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$UnionOp;->addElement(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_195

    :cond_1a9
    return-object v0

    :pswitch_1aa
    if-nez p3, :cond_1bf

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result p3

    sub-int/2addr p3, v1

    :goto_1b1
    if-ltz p3, :cond_1be

    invoke-virtual {p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object v0

    invoke-direct {p0, v0, p2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2

    add-int/lit8 p3, p3, -0x1

    goto :goto_1b1

    :cond_1be
    return-object p2

    :cond_1bf
    :goto_1bf
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->size()I

    move-result p3

    if-ge v2, p3, :cond_1d2

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChild(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p3

    :try_start_1c9
    invoke-direct {p0, p3, p2, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2
    :try_end_1cd
    .catchall {:try_start_1c9 .. :try_end_1cd} :catchall_1d0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1bf

    :catchall_1d0
    move-exception p1

    throw p1

    :cond_1d2
    return-object p2

    :pswitch_1d3
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getChar()I

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->createChar(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$CharOp;

    move-result-object p1

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    return-object p1

    :pswitch_data_1de
    .packed-switch 0x0
        :pswitch_1d3
        :pswitch_1aa
        :pswitch_18d
        :pswitch_118
        :pswitch_111
        :pswitch_111
        :pswitch_cc
        :pswitch_cb
        :pswitch_c0
        :pswitch_118
        :pswitch_b5
        :pswitch_ae
        :pswitch_a3
    .end packed-switch

    :pswitch_data_1fc
    .packed-switch 0x14
        :pswitch_94
        :pswitch_85
        :pswitch_76
        :pswitch_67
        :pswitch_5a
        :pswitch_43
        :pswitch_21
    .end packed-switch
.end method

.method private declared-synchronized compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_13

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x0

    :try_start_8
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->numberOfClosures:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_13

    monitor-exit p0

    return-void

    :catchall_13
    move-exception p1

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw p1
.end method

.method private static final getPreviousWordType(Ljava/lang/String;IIII)I
    .registers 6

    add-int/lit8 p3, p3, -0x1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/lang/String;IIII)I

    move-result v0

    :goto_6
    if-nez v0, :cond_f

    add-int/lit8 p3, p3, -0x1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/lang/String;IIII)I

    move-result v0

    goto :goto_6

    :cond_f
    return v0
.end method

.method private static final getPreviousWordType(Ljava/text/CharacterIterator;IIII)I
    .registers 6

    add-int/lit8 p3, p3, -0x1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/text/CharacterIterator;IIII)I

    move-result v0

    :goto_6
    if-nez v0, :cond_f

    add-int/lit8 p3, p3, -0x1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/text/CharacterIterator;IIII)I

    move-result v0

    goto :goto_6

    :cond_f
    return v0
.end method

.method private static final getPreviousWordType([CIIII)I
    .registers 6

    add-int/lit8 p3, p3, -0x1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType([CIIII)I

    move-result v0

    :goto_6
    if-nez v0, :cond_f

    add-int/lit8 p3, p3, -0x1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType([CIIII)I

    move-result v0

    goto :goto_6

    :cond_f
    return v0
.end method

.method private static final getWordType(Ljava/lang/String;IIII)I
    .registers 5

    if-lt p3, p1, :cond_e

    if-lt p3, p2, :cond_5

    goto :goto_e

    :cond_5
    invoke-virtual {p0, p3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType0(CI)I

    move-result p0

    return p0

    :cond_e
    :goto_e
    const/4 p0, 0x2

    return p0
.end method

.method private static final getWordType(Ljava/text/CharacterIterator;IIII)I
    .registers 5

    if-lt p3, p1, :cond_e

    if-lt p3, p2, :cond_5

    goto :goto_e

    :cond_5
    invoke-interface {p0, p3}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p0

    invoke-static {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType0(CI)I

    move-result p0

    return p0

    :cond_e
    :goto_e
    const/4 p0, 0x2

    return p0
.end method

.method private static final getWordType([CIIII)I
    .registers 5

    if-lt p3, p1, :cond_c

    if-lt p3, p2, :cond_5

    goto :goto_c

    :cond_5
    aget-char p0, p0, p3

    invoke-static {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType0(CI)I

    move-result p0

    return p0

    :cond_c
    :goto_c
    const/4 p0, 0x2

    return p0
.end method

.method private static final getWordType0(CI)I
    .registers 6

    const/16 v0, 0x40

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-nez v0, :cond_28

    const/16 v0, 0x20

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_20

    const-string p1, "IsWord"

    invoke-static {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getRange(Ljava/lang/String;Z)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p0

    if-eqz p0, :cond_1f

    return v2

    :cond_1f
    return v1

    :cond_20
    invoke-static {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isWordChar(I)Z

    move-result p0

    if-eqz p0, :cond_27

    return v2

    :cond_27
    return v1

    :cond_28
    invoke-static {p0}, Ljava/lang/Character;->getType(C)I

    move-result p1

    const/16 v0, 0xf

    const/4 v3, 0x0

    if-eq p1, v0, :cond_3b

    const/16 p0, 0x10

    if-eq p1, p0, :cond_3a

    packed-switch p1, :pswitch_data_40

    return v1

    :pswitch_39
    return v2

    :cond_3a
    :pswitch_3a
    return v3

    :cond_3b
    packed-switch p0, :pswitch_data_5a

    return v3

    :pswitch_3f
    return v1

    :pswitch_data_40
    .packed-switch 0x1
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_3a
        :pswitch_3a
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
    .end packed-switch

    :pswitch_data_5a
    .packed-switch 0x9
        :pswitch_3f
        :pswitch_3f
        :pswitch_3f
        :pswitch_3f
        :pswitch_3f
    .end packed-switch
.end method

.method private static final isEOLChar(I)Z
    .registers 2

    const/16 v0, 0xa

    if-eq p0, v0, :cond_13

    const/16 v0, 0xd

    if-eq p0, v0, :cond_13

    const/16 v0, 0x2028

    if-eq p0, v0, :cond_13

    const/16 v0, 0x2029

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private static final isSet(II)Z
    .registers 2

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private static final isWordChar(I)Z
    .registers 4

    const/16 v0, 0x5f

    const/4 v1, 0x1

    if-ne p0, v0, :cond_6

    return v1

    :cond_6
    const/16 v0, 0x30

    const/4 v2, 0x0

    if-ge p0, v0, :cond_c

    return v2

    :cond_c
    const/16 v0, 0x7a

    if-le p0, v0, :cond_11

    return v2

    :cond_11
    const/16 v0, 0x39

    if-gt p0, v0, :cond_16

    return v1

    :cond_16
    const/16 v0, 0x41

    if-ge p0, v0, :cond_1b

    return v2

    :cond_1b
    const/16 v0, 0x5a

    if-gt p0, v0, :cond_20

    return v1

    :cond_20
    const/16 v0, 0x61

    if-ge p0, v0, :cond_25

    return v2

    :cond_25
    return v1
.end method

.method private matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I
    .registers 16

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->charTarget:[C

    move v4, p3

    :goto_3
    const/4 p3, -0x1

    if-nez p2, :cond_14

    const/16 p2, 0x200

    invoke-static {p5, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p2

    if-eqz p2, :cond_13

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_13

    return p3

    :cond_13
    return v4

    :cond_14
    iget v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-gt v4, v1, :cond_537

    iget v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-ge v4, v2, :cond_1e

    goto/16 :goto_537

    :cond_1e
    iget v2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    const/4 v3, 0x1

    if-eqz v2, :cond_4c2

    const/4 v5, 0x2

    if-eq v2, v3, :cond_470

    const/16 v6, 0xf

    if-eq v2, v6, :cond_421

    const/16 v6, 0x10

    const-string v7, "Internal Error: Reference number must be more than zero: "

    if-eq v2, v6, :cond_3b4

    packed-switch v2, :pswitch_data_538

    packed-switch v2, :pswitch_data_54e

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Unknown operation type: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_4c
    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;

    iget p3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    if-lez p3, :cond_84

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    if-ge p3, v1, :cond_70

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {v1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p3

    if-ltz p3, :cond_6c

    iget-object p3, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget v1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    invoke-virtual {p3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p3

    if-ltz p3, :cond_6c

    move-object v2, p1

    move v5, p4

    move p3, p5

    goto :goto_91

    :cond_6c
    move-object v2, p1

    move v5, p4

    move p3, p5

    goto :goto_95

    :cond_70
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_84
    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    move p3, v6

    if-ltz p1, :cond_95

    :goto_91
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_93
    move-object p2, p1

    goto :goto_9d

    :cond_95
    :goto_95
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    if-eqz p1, :cond_9a

    goto :goto_93

    :cond_9a
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_93

    :goto_9d
    move p5, p3

    move-object p1, v2

    move p4, v5

    goto/16 :goto_3

    :pswitch_a2
    move-object v2, p1

    move v5, p4

    move p3, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    or-int/2addr p1, p3

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData2()I

    move-result p4

    not-int p4, p4

    and-int v6, p1, p4

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v4

    if-gez v4, :cond_bd

    return v4

    :cond_bd
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_9d

    :pswitch_c0
    move-object v2, p1

    move v5, p4

    move p3, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v4

    move p1, v5

    if-gez v4, :cond_d1

    return v4

    :cond_d1
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_d3
    move p4, p1

    move-object p1, v2

    :goto_d5
    move p5, v6

    goto/16 :goto_3

    :pswitch_d8
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-ltz p4, :cond_e8

    return p3

    :cond_e8
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_eb
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-gez p4, :cond_fb

    return p3

    :cond_fb
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_fe
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-ltz p4, :cond_10e

    return p3

    :cond_10e
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_111
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-gez p4, :cond_121

    return p3

    :cond_121
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_124
    move-object v2, p1

    move p1, p4

    move v6, p5

    const/4 p4, 0x0

    :goto_128
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->size()I

    move-result p5

    if-ge p4, p5, :cond_13f

    invoke-virtual {p2, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->elementAt(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    move v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_13b

    return p1

    :cond_13b
    add-int/lit8 p4, p4, 0x1

    move p1, v5

    goto :goto_128

    :cond_13f
    return p3

    :pswitch_140
    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_14f

    return p1

    :cond_14f
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_151
    move-object p1, v2

    move p4, v5

    goto :goto_d5

    :pswitch_154
    move-object v2, p1

    move v5, p4

    move v6, p5

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_161

    return p1

    :cond_161
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2

    goto :goto_151

    :pswitch_166
    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    if-ltz p1, :cond_17f

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    aget p5, p4, p1

    if-ltz p5, :cond_17d

    if-eq p5, v4, :cond_178

    goto :goto_17d

    :cond_178
    aput p3, p4, p1

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_151

    :cond_17d
    :goto_17d
    aput v4, p4, p1

    :cond_17f
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    move-object p5, v1

    move v8, v6

    move v6, v5

    if-ltz p1, :cond_191

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    aput p3, v1, p1

    :cond_191
    if-ltz p4, :cond_194

    return p4

    :cond_194
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_196
    move-object p1, v2

    move p4, v6

    move p5, v8

    goto/16 :goto_3

    :pswitch_19b
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_1c4

    if-lez v6, :cond_1ba

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches([CIILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1b8

    return p3

    :cond_1b8
    add-int/2addr v4, p4

    goto :goto_1d9

    :cond_1ba
    sub-int/2addr v4, p4

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches([CIILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1d9

    return p3

    :cond_1c4
    if-lez v6, :cond_1cf

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase([CIILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1b8

    return p3

    :cond_1cf
    sub-int/2addr v4, p4

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase([CIILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1d9

    return p3

    :cond_1d9
    :goto_1d9
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_196

    :pswitch_1dc
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    const/16 p4, 0x24

    const/16 v1, 0xa

    const/16 v7, 0xd

    const/16 v9, 0x8

    if-eq p1, p4, :cond_2d1

    const/16 p4, 0x3c

    if-eq p1, p4, :cond_2b5

    const/16 p4, 0x3e

    if-eq p1, p4, :cond_299

    const/16 p4, 0x5a

    if-eq p1, p4, :cond_27a

    const/16 p4, 0x5e

    if-eq p1, p4, :cond_25e

    const/16 p4, 0x62

    if-eq p1, p4, :cond_243

    const/16 p4, 0x7a

    if-eq p1, p4, :cond_23e

    packed-switch p1, :pswitch_data_560

    goto/16 :goto_305

    :pswitch_20b
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-nez p1, :cond_211

    goto/16 :goto_305

    :cond_211
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType([CIIII)I

    move-result p1

    if-eqz p1, :cond_305

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p4, v1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType([CIIII)I

    move-result p4

    if-ne p1, p4, :cond_227

    goto/16 :goto_305

    :cond_227
    return p3

    :pswitch_228
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_305

    return p3

    :pswitch_22d
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_305

    if-le v4, p1, :cond_23d

    add-int/lit8 p1, v4, -0x1

    aget-char p1, v0, p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_305

    :cond_23d
    return p3

    :cond_23e
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_305

    return p3

    :cond_243
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-nez p1, :cond_248

    return p3

    :cond_248
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType([CIIII)I

    move-result p1

    if-nez p1, :cond_253

    return p3

    :cond_253
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p4, v1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType([CIIII)I

    move-result p4

    if-ne p1, p4, :cond_305

    return p3

    :cond_25e
    invoke-static {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_275

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_305

    if-le v4, p1, :cond_274

    add-int/lit8 p1, v4, -0x1

    aget-char p1, v0, p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_305

    :cond_274
    return p3

    :cond_275
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_305

    return p3

    :cond_27a
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_305

    add-int/lit8 p4, v4, 0x1

    if-ne p4, p1, :cond_28a

    aget-char p1, v0, v4

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_305

    :cond_28a
    add-int/lit8 p1, v4, 0x2

    iget v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, v3, :cond_298

    aget-char p1, v0, v4

    if-ne p1, v7, :cond_298

    aget-char p1, v0, p4

    if-eq p1, v1, :cond_305

    :cond_298
    return p3

    :cond_299
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-eqz p1, :cond_2b4

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-ne v4, p1, :cond_2a2

    goto :goto_2b4

    :cond_2a2
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType([CIIII)I

    move-result p1

    if-ne p1, v5, :cond_2b4

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType([CIIII)I

    move-result p1

    if-eq p1, v3, :cond_305

    :cond_2b4
    :goto_2b4
    return p3

    :cond_2b5
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-eqz p1, :cond_2d0

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne v4, p1, :cond_2be

    goto :goto_2d0

    :cond_2be
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    invoke-static {v0, p4, p1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType([CIIII)I

    move-result p1

    if-ne p1, v3, :cond_2d0

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType([CIIII)I

    move-result p1

    if-eq p1, v5, :cond_305

    :cond_2d0
    :goto_2d0
    return p3

    :cond_2d1
    invoke-static {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_2e6

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_305

    if-ge v4, p1, :cond_2e5

    aget-char p1, v0, v4

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_305

    :cond_2e5
    return p3

    :cond_2e6
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_305

    add-int/lit8 p4, v4, 0x1

    if-ne p4, p1, :cond_2f6

    aget-char p1, v0, v4

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_305

    :cond_2f6
    add-int/lit8 p1, v4, 0x2

    iget v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, v3, :cond_304

    aget-char p1, v0, v4

    if-ne p1, v7, :cond_304

    aget-char p1, v0, p4

    if-eq p1, v1, :cond_305

    :cond_304
    return p3

    :cond_305
    :goto_305
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :pswitch_309
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    const/high16 p1, 0x10000

    if-lez v6, :cond_35f

    if-lt v4, v1, :cond_314

    return p3

    :cond_314
    aget-char p4, v0, v4

    invoke-static {p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v1

    if-eqz v1, :cond_329

    add-int/lit8 v1, v4, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v1, v7, :cond_329

    aget-char v4, v0, v1

    invoke-static {p4, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result p4

    move v4, v1

    :cond_329
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v5

    if-eqz v5, :cond_356

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    invoke-virtual {v1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v5

    if-nez v5, :cond_35d

    if-lt p4, p1, :cond_340

    return p3

    :cond_340
    int-to-char p1, p4

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p4

    if-nez p4, :cond_35d

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_35d

    return p3

    :cond_356
    invoke-virtual {v1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_35d

    return p3

    :cond_35d
    add-int/2addr v4, v3

    goto :goto_3af

    :cond_35f
    add-int/lit8 p4, v4, -0x1

    if-ge p4, v1, :cond_3b3

    if-gez p4, :cond_366

    goto :goto_3b3

    :cond_366
    aget-char v1, v0, p4

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result v3

    if-eqz v3, :cond_37a

    add-int/lit8 v3, v4, -0x2

    if-ltz v3, :cond_37a

    add-int/lit8 p4, v4, -0x2

    aget-char v3, v0, p4

    invoke-static {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v1

    :cond_37a
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v4

    if-eqz v4, :cond_3a7

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_3ae

    if-lt v1, p1, :cond_391

    return p3

    :cond_391
    int-to-char p1, v1

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v1

    if-nez v1, :cond_3ae

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_3ae

    return p3

    :cond_3a7
    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_3ae

    return p3

    :cond_3ae
    move v4, p4

    :goto_3af
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :cond_3b3
    :goto_3b3
    return p3

    :cond_3b4
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    if-lez p1, :cond_417

    iget p4, p5, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    if-ge p1, p4, :cond_417

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p4

    if-ltz p4, :cond_416

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p4

    if-gez p4, :cond_3d3

    goto :goto_416

    :cond_3d3
    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p4

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p1

    sub-int/2addr p1, p4

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_3fd

    if-lez v6, :cond_3f3

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches([CIIII)Z

    move-result p4

    if-nez p4, :cond_3f1

    return p3

    :cond_3f1
    add-int/2addr v4, p1

    goto :goto_412

    :cond_3f3
    sub-int/2addr v4, p1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches([CIIII)Z

    move-result p1

    if-nez p1, :cond_412

    return p3

    :cond_3fd
    if-lez v6, :cond_408

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase([CIIII)Z

    move-result p4

    if-nez p4, :cond_3f1

    return p3

    :cond_408
    sub-int/2addr v4, p1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase([CIIII)Z

    move-result p1

    if-nez p1, :cond_412

    return p3

    :cond_412
    :goto_412
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :cond_416
    :goto_416
    return p3

    :cond_417
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-static {p1, v7}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_421
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    iget-object p3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p3, :cond_449

    if-lez p1, :cond_449

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p3

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p5

    move v5, v6

    move v6, v8

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p2

    if-gez p2, :cond_448

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    :cond_448
    return p2

    :cond_449
    move v5, v6

    move v6, v8

    if-eqz p3, :cond_46b

    if-gez p1, :cond_46b

    neg-int p1, p1

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p3

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    :try_start_45c
    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p2
    :try_end_460
    .catchall {:try_start_45c .. :try_end_460} :catchall_468

    if-gez p2, :cond_467

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_467
    return p2

    :catchall_468
    move-exception v0

    move-object p1, v0

    throw p1

    :cond_46b
    move p1, v5

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_470
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-static {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_49d

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p4

    if-lez p1, :cond_48c

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_48b

    aget-char p5, v0, v4

    invoke-static {p4, p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchIgnoreCase(II)Z

    move-result p4

    if-nez p4, :cond_4ac

    :cond_48b
    return p3

    :cond_48c
    add-int/lit8 v4, v4, -0x1

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_49c

    if-ltz v4, :cond_49c

    aget-char p5, v0, v4

    invoke-static {p4, p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchIgnoreCase(II)Z

    move-result p4

    if-nez p4, :cond_4bd

    :cond_49c
    return p3

    :cond_49d
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p4

    if-lez p1, :cond_4b0

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4af

    aget-char p5, v0, v4

    if-eq p4, p5, :cond_4ac

    goto :goto_4af

    :cond_4ac
    add-int/lit8 v4, v4, 0x1

    goto :goto_4bd

    :cond_4af
    :goto_4af
    return p3

    :cond_4b0
    add-int/lit8 v4, v4, -0x1

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4c1

    if-ltz v4, :cond_4c1

    aget-char p5, v0, v4

    if-eq p4, p5, :cond_4bd

    goto :goto_4c1

    :cond_4bd
    :goto_4bd
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_4c1
    :goto_4c1
    return p3

    :cond_4c2
    move-object v2, p1

    move p1, p4

    move v6, p5

    const/4 p4, 0x4

    if-lez p1, :cond_4fd

    if-lt v4, v1, :cond_4cb

    return p3

    :cond_4cb
    aget-char p5, v0, v4

    invoke-static {v6, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_4e1

    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result p3

    if-eqz p3, :cond_4fb

    add-int/lit8 p3, v4, 0x1

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge p3, p4, :cond_4fb

    move v4, p3

    goto :goto_4fb

    :cond_4e1
    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result p4

    if-eqz p4, :cond_4f4

    add-int/lit8 p4, v4, 0x1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge p4, v1, :cond_4f4

    aget-char v1, v0, p4

    invoke-static {p5, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result p5

    move v4, p4

    :cond_4f4
    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p4

    if-eqz p4, :cond_4fb

    return p3

    :cond_4fb
    :goto_4fb
    add-int/2addr v4, v3

    goto :goto_533

    :cond_4fd
    add-int/lit8 p5, v4, -0x1

    if-ge p5, v1, :cond_537

    if-gez p5, :cond_504

    goto :goto_537

    :cond_504
    aget-char v1, v0, p5

    invoke-static {v6, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_519

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result p3

    if-eqz p3, :cond_532

    add-int/lit8 p3, v4, -0x2

    if-ltz p3, :cond_532

    add-int/lit8 p5, v4, -0x2

    goto :goto_532

    :cond_519
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result p4

    if-eqz p4, :cond_52b

    add-int/lit8 p4, v4, -0x2

    if-ltz p4, :cond_52b

    add-int/lit8 p5, v4, -0x2

    aget-char p4, v0, p5

    invoke-static {p4, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v1

    :cond_52b
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p4

    if-nez p4, :cond_532

    return p3

    :cond_532
    :goto_532
    move v4, p5

    :goto_533
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_537
    :goto_537
    return p3

    :pswitch_data_538
    .packed-switch 0x3
        :pswitch_309
        :pswitch_309
        :pswitch_1dc
        :pswitch_19b
        :pswitch_166
        :pswitch_154
        :pswitch_140
        :pswitch_154
        :pswitch_124
    .end packed-switch

    :pswitch_data_54e
    .packed-switch 0x14
        :pswitch_111
        :pswitch_fe
        :pswitch_eb
        :pswitch_d8
        :pswitch_c0
        :pswitch_a2
        :pswitch_4c
    .end packed-switch

    :pswitch_data_560
    .packed-switch 0x40
        :pswitch_22d
        :pswitch_228
        :pswitch_20b
    .end packed-switch
.end method

.method private matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I
    .registers 16

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->ciTarget:Ljava/text/CharacterIterator;

    move v4, p3

    :goto_3
    const/4 p3, -0x1

    if-nez p2, :cond_14

    const/16 p2, 0x200

    invoke-static {p5, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p2

    if-eqz p2, :cond_13

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_13

    return p3

    :cond_13
    return v4

    :cond_14
    iget v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-gt v4, v1, :cond_561

    iget v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-ge v4, v2, :cond_1e

    goto/16 :goto_561

    :cond_1e
    iget v2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    const/4 v3, 0x1

    if-eqz v2, :cond_4e4

    const/4 v5, 0x2

    if-eq v2, v3, :cond_48a

    const/16 v6, 0xf

    if-eq v2, v6, :cond_43b

    const/16 v6, 0x10

    const-string v7, "Internal Error: Reference number must be more than zero: "

    if-eq v2, v6, :cond_3ce

    packed-switch v2, :pswitch_data_562

    packed-switch v2, :pswitch_data_578

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Unknown operation type: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_4c
    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;

    iget p3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    if-lez p3, :cond_84

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    if-ge p3, v1, :cond_70

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {v1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p3

    if-ltz p3, :cond_6c

    iget-object p3, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget v1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    invoke-virtual {p3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p3

    if-ltz p3, :cond_6c

    move-object v2, p1

    move v5, p4

    move p3, p5

    goto :goto_91

    :cond_6c
    move-object v2, p1

    move v5, p4

    move p3, p5

    goto :goto_95

    :cond_70
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_84
    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    move p3, v6

    if-ltz p1, :cond_95

    :goto_91
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_93
    move-object p2, p1

    goto :goto_9d

    :cond_95
    :goto_95
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    if-eqz p1, :cond_9a

    goto :goto_93

    :cond_9a
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_93

    :goto_9d
    move p5, p3

    move-object p1, v2

    move p4, v5

    goto/16 :goto_3

    :pswitch_a2
    move-object v2, p1

    move v5, p4

    move p3, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    or-int/2addr p1, p3

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData2()I

    move-result p4

    not-int p4, p4

    and-int v6, p1, p4

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v4

    if-gez v4, :cond_bd

    return v4

    :cond_bd
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_9d

    :pswitch_c0
    move-object v2, p1

    move v5, p4

    move p3, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v4

    move p1, v5

    if-gez v4, :cond_d1

    return v4

    :cond_d1
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_d3
    move p4, p1

    move-object p1, v2

    :goto_d5
    move p5, v6

    goto/16 :goto_3

    :pswitch_d8
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-ltz p4, :cond_e8

    return p3

    :cond_e8
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_eb
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-gez p4, :cond_fb

    return p3

    :cond_fb
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_fe
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-ltz p4, :cond_10e

    return p3

    :cond_10e
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_111
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-gez p4, :cond_121

    return p3

    :cond_121
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_124
    move-object v2, p1

    move p1, p4

    move v6, p5

    const/4 p4, 0x0

    :goto_128
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->size()I

    move-result p5

    if-ge p4, p5, :cond_13f

    invoke-virtual {p2, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->elementAt(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    move v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_13b

    return p1

    :cond_13b
    add-int/lit8 p4, p4, 0x1

    move p1, v5

    goto :goto_128

    :cond_13f
    return p3

    :pswitch_140
    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_14f

    return p1

    :cond_14f
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_151
    move-object p1, v2

    move p4, v5

    goto :goto_d5

    :pswitch_154
    move-object v2, p1

    move v5, p4

    move v6, p5

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_161

    return p1

    :cond_161
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2

    goto :goto_151

    :pswitch_166
    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    if-ltz p1, :cond_17f

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    aget p5, p4, p1

    if-ltz p5, :cond_17d

    if-eq p5, v4, :cond_178

    goto :goto_17d

    :cond_178
    aput p3, p4, p1

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_151

    :cond_17d
    :goto_17d
    aput v4, p4, p1

    :cond_17f
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    move-object p5, v1

    move v8, v6

    move v6, v5

    if-ltz p1, :cond_191

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    aput p3, v1, p1

    :cond_191
    if-ltz p4, :cond_194

    return p4

    :cond_194
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_196
    move-object p1, v2

    move p4, v6

    move p5, v8

    goto/16 :goto_3

    :pswitch_19b
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_1c4

    if-lez v6, :cond_1ba

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/text/CharacterIterator;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1b8

    return p3

    :cond_1b8
    add-int/2addr v4, p4

    goto :goto_1d9

    :cond_1ba
    sub-int/2addr v4, p4

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/text/CharacterIterator;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1d9

    return p3

    :cond_1c4
    if-lez v6, :cond_1cf

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/text/CharacterIterator;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1b8

    return p3

    :cond_1cf
    sub-int/2addr v4, p4

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/text/CharacterIterator;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1d9

    return p3

    :cond_1d9
    :goto_1d9
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_196

    :pswitch_1dc
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    const/16 p4, 0x24

    const/16 v1, 0xa

    const/16 v7, 0xd

    const/16 v9, 0x8

    if-eq p1, p4, :cond_2db

    const/16 p4, 0x3c

    if-eq p1, p4, :cond_2bf

    const/16 p4, 0x3e

    if-eq p1, p4, :cond_2a3

    const/16 p4, 0x5a

    if-eq p1, p4, :cond_27e

    const/16 p4, 0x5e

    if-eq p1, p4, :cond_260

    const/16 p4, 0x62

    if-eq p1, p4, :cond_245

    const/16 p4, 0x7a

    if-eq p1, p4, :cond_240

    packed-switch p1, :pswitch_data_58a

    goto/16 :goto_317

    :pswitch_20b
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-nez p1, :cond_211

    goto/16 :goto_317

    :cond_211
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p1

    if-eqz p1, :cond_317

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p4, v1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p4

    if-ne p1, p4, :cond_227

    goto/16 :goto_317

    :cond_227
    return p3

    :pswitch_228
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    return p3

    :pswitch_22d
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    if-le v4, p1, :cond_23f

    add-int/lit8 p1, v4, -0x1

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_23f
    return p3

    :cond_240
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    return p3

    :cond_245
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-nez p1, :cond_24a

    return p3

    :cond_24a
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p1

    if-nez p1, :cond_255

    return p3

    :cond_255
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p4, v1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p4

    if-ne p1, p4, :cond_317

    return p3

    :cond_260
    invoke-static {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_279

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    if-le v4, p1, :cond_278

    add-int/lit8 p1, v4, -0x1

    invoke-interface {v0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_278
    return p3

    :cond_279
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    return p3

    :cond_27e
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    add-int/lit8 p4, v4, 0x1

    if-ne p4, p1, :cond_290

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_290
    add-int/lit8 p1, v4, 0x2

    iget v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, v3, :cond_2a2

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    if-ne p1, v7, :cond_2a2

    invoke-interface {v0, p4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    if-eq p1, v1, :cond_317

    :cond_2a2
    return p3

    :cond_2a3
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-eqz p1, :cond_2be

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-ne v4, p1, :cond_2ac

    goto :goto_2be

    :cond_2ac
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p1

    if-ne p1, v5, :cond_2be

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p1

    if-eq p1, v3, :cond_317

    :cond_2be
    :goto_2be
    return p3

    :cond_2bf
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-eqz p1, :cond_2da

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne v4, p1, :cond_2c8

    goto :goto_2da

    :cond_2c8
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    invoke-static {v0, p4, p1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p1

    if-ne p1, v3, :cond_2da

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/text/CharacterIterator;IIII)I

    move-result p1

    if-eq p1, v5, :cond_317

    :cond_2da
    :goto_2da
    return p3

    :cond_2db
    invoke-static {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_2f2

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    if-ge v4, p1, :cond_2f1

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_2f1
    return p3

    :cond_2f2
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    add-int/lit8 p4, v4, 0x1

    if-ne p4, p1, :cond_304

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_304
    add-int/lit8 p1, v4, 0x2

    iget v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, v3, :cond_316

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    if-ne p1, v7, :cond_316

    invoke-interface {v0, p4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    if-eq p1, v1, :cond_317

    :cond_316
    return p3

    :cond_317
    :goto_317
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :pswitch_31b
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    const/high16 p1, 0x10000

    if-lez v6, :cond_375

    if-lt v4, v1, :cond_326

    return p3

    :cond_326
    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p4

    invoke-static {p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v1

    if-eqz v1, :cond_33f

    add-int/lit8 v1, v4, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v1, v7, :cond_33f

    invoke-interface {v0, v1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v4

    invoke-static {p4, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result p4

    move v4, v1

    :cond_33f
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v5

    if-eqz v5, :cond_36c

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    invoke-virtual {v1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v5

    if-nez v5, :cond_373

    if-lt p4, p1, :cond_356

    return p3

    :cond_356
    int-to-char p1, p4

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p4

    if-nez p4, :cond_373

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_373

    return p3

    :cond_36c
    invoke-virtual {v1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_373

    return p3

    :cond_373
    add-int/2addr v4, v3

    goto :goto_3c9

    :cond_375
    add-int/lit8 p4, v4, -0x1

    if-ge p4, v1, :cond_3cd

    if-gez p4, :cond_37c

    goto :goto_3cd

    :cond_37c
    invoke-interface {v0, p4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result v3

    if-eqz v3, :cond_394

    add-int/lit8 v3, v4, -0x2

    if-ltz v3, :cond_394

    add-int/lit8 p4, v4, -0x2

    invoke-interface {v0, p4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v3

    invoke-static {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v1

    :cond_394
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v4

    if-eqz v4, :cond_3c1

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_3c8

    if-lt v1, p1, :cond_3ab

    return p3

    :cond_3ab
    int-to-char p1, v1

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v1

    if-nez v1, :cond_3c8

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_3c8

    return p3

    :cond_3c1
    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_3c8

    return p3

    :cond_3c8
    move v4, p4

    :goto_3c9
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :cond_3cd
    :goto_3cd
    return p3

    :cond_3ce
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    if-lez p1, :cond_431

    iget p4, p5, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    if-ge p1, p4, :cond_431

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p4

    if-ltz p4, :cond_430

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p4

    if-gez p4, :cond_3ed

    goto :goto_430

    :cond_3ed
    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p4

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p1

    sub-int/2addr p1, p4

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_417

    if-lez v6, :cond_40d

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/text/CharacterIterator;IIII)Z

    move-result p4

    if-nez p4, :cond_40b

    return p3

    :cond_40b
    add-int/2addr v4, p1

    goto :goto_42c

    :cond_40d
    sub-int/2addr v4, p1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/text/CharacterIterator;IIII)Z

    move-result p1

    if-nez p1, :cond_42c

    return p3

    :cond_417
    if-lez v6, :cond_422

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/text/CharacterIterator;IIII)Z

    move-result p4

    if-nez p4, :cond_40b

    return p3

    :cond_422
    sub-int/2addr v4, p1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/text/CharacterIterator;IIII)Z

    move-result p1

    if-nez p1, :cond_42c

    return p3

    :cond_42c
    :goto_42c
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :cond_430
    :goto_430
    return p3

    :cond_431
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-static {p1, v7}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_43b
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    iget-object p3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p3, :cond_463

    if-lez p1, :cond_463

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p3

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p5

    move v5, v6

    move v6, v8

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p2

    if-gez p2, :cond_462

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    :cond_462
    return p2

    :cond_463
    move v5, v6

    move v6, v8

    if-eqz p3, :cond_485

    if-gez p1, :cond_485

    neg-int p1, p1

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p3

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    :try_start_476
    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p2
    :try_end_47a
    .catchall {:try_start_476 .. :try_end_47a} :catchall_482

    if-gez p2, :cond_481

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_481
    return p2

    :catchall_482
    move-exception v0

    move-object p1, v0

    throw p1

    :cond_485
    move p1, v5

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_48a
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-static {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_4bb

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p4

    if-lez p1, :cond_4a8

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4a7

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p5

    invoke-static {p4, p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchIgnoreCase(II)Z

    move-result p4

    if-nez p4, :cond_4cc

    :cond_4a7
    return p3

    :cond_4a8
    add-int/lit8 v4, v4, -0x1

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4ba

    if-ltz v4, :cond_4ba

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p5

    invoke-static {p4, p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchIgnoreCase(II)Z

    move-result p4

    if-nez p4, :cond_4df

    :cond_4ba
    return p3

    :cond_4bb
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p4

    if-lez p1, :cond_4d0

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4cf

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p5

    if-eq p4, p5, :cond_4cc

    goto :goto_4cf

    :cond_4cc
    add-int/lit8 v4, v4, 0x1

    goto :goto_4df

    :cond_4cf
    :goto_4cf
    return p3

    :cond_4d0
    add-int/lit8 v4, v4, -0x1

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4e3

    if-ltz v4, :cond_4e3

    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p5

    if-eq p4, p5, :cond_4df

    goto :goto_4e3

    :cond_4df
    :goto_4df
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_4e3
    :goto_4e3
    return p3

    :cond_4e4
    move-object v2, p1

    move p1, p4

    move v6, p5

    const/4 p4, 0x4

    if-lez p1, :cond_523

    if-lt v4, v1, :cond_4ed

    return p3

    :cond_4ed
    invoke-interface {v0, v4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p5

    invoke-static {v6, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_505

    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result p3

    if-eqz p3, :cond_521

    add-int/lit8 p3, v4, 0x1

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge p3, p4, :cond_521

    move v4, p3

    goto :goto_521

    :cond_505
    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result p4

    if-eqz p4, :cond_51a

    add-int/lit8 p4, v4, 0x1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge p4, v1, :cond_51a

    invoke-interface {v0, p4}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v1

    invoke-static {p5, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result p5

    move v4, p4

    :cond_51a
    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p4

    if-eqz p4, :cond_521

    return p3

    :cond_521
    :goto_521
    add-int/2addr v4, v3

    goto :goto_55d

    :cond_523
    add-int/lit8 p5, v4, -0x1

    if-ge p5, v1, :cond_561

    if-gez p5, :cond_52a

    goto :goto_561

    :cond_52a
    invoke-interface {v0, p5}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v1

    invoke-static {v6, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_541

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result p3

    if-eqz p3, :cond_55c

    add-int/lit8 p3, v4, -0x2

    if-ltz p3, :cond_55c

    add-int/lit8 p5, v4, -0x2

    goto :goto_55c

    :cond_541
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result p4

    if-eqz p4, :cond_555

    add-int/lit8 p4, v4, -0x2

    if-ltz p4, :cond_555

    add-int/lit8 p5, v4, -0x2

    invoke-interface {v0, p5}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p4

    invoke-static {p4, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v1

    :cond_555
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p4

    if-nez p4, :cond_55c

    return p3

    :cond_55c
    :goto_55c
    move v4, p5

    :goto_55d
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_561
    :goto_561
    return p3

    :pswitch_data_562
    .packed-switch 0x3
        :pswitch_31b
        :pswitch_31b
        :pswitch_1dc
        :pswitch_19b
        :pswitch_166
        :pswitch_154
        :pswitch_140
        :pswitch_154
        :pswitch_124
    .end packed-switch

    :pswitch_data_578
    .packed-switch 0x14
        :pswitch_111
        :pswitch_fe
        :pswitch_eb
        :pswitch_d8
        :pswitch_c0
        :pswitch_a2
        :pswitch_4c
    .end packed-switch

    :pswitch_data_58a
    .packed-switch 0x40
        :pswitch_22d
        :pswitch_228
        :pswitch_20b
    .end packed-switch
.end method

.method private static final matchIgnoreCase(II)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    const v2, 0xffff

    if-gt p0, v2, :cond_25

    if-le p1, v2, :cond_d

    goto :goto_25

    :cond_d
    int-to-char p0, p0

    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    if-ne p0, p1, :cond_1a

    return v0

    :cond_1a
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    if-ne p0, p1, :cond_25

    return v0

    :cond_25
    :goto_25
    return v1
.end method

.method private matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I
    .registers 16

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->strTarget:Ljava/lang/String;

    move v4, p3

    :goto_3
    const/4 p3, -0x1

    if-nez p2, :cond_14

    const/16 p2, 0x200

    invoke-static {p5, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p2

    if-eqz p2, :cond_13

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_13

    return p3

    :cond_13
    return v4

    :cond_14
    iget v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-gt v4, v1, :cond_561

    iget v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-ge v4, v2, :cond_1e

    goto/16 :goto_561

    :cond_1e
    iget v2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    const/4 v3, 0x1

    if-eqz v2, :cond_4e4

    const/4 v5, 0x2

    if-eq v2, v3, :cond_48a

    const/16 v6, 0xf

    if-eq v2, v6, :cond_43b

    const/16 v6, 0x10

    const-string v7, "Internal Error: Reference number must be more than zero: "

    if-eq v2, v6, :cond_3ce

    packed-switch v2, :pswitch_data_562

    packed-switch v2, :pswitch_data_578

    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Unknown operation type: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_4c
    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;

    iget p3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    if-lez p3, :cond_84

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    if-ge p3, v1, :cond_70

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {v1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p3

    if-ltz p3, :cond_6c

    iget-object p3, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget v1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    invoke-virtual {p3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p3

    if-ltz p3, :cond_6c

    move-object v2, p1

    move v5, p4

    move p3, p5

    goto :goto_91

    :cond_6c
    move-object v2, p1

    move v5, p4

    move p3, p5

    goto :goto_95

    :cond_70
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->refNumber:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_84
    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->condition:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    move p3, v6

    if-ltz p1, :cond_95

    :goto_91
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->yes:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_93
    move-object p2, p1

    goto :goto_9d

    :cond_95
    :goto_95
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op$ConditionOp;->no:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    if-eqz p1, :cond_9a

    goto :goto_93

    :cond_9a
    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_93

    :goto_9d
    move p5, p3

    move-object p1, v2

    move p4, v5

    goto/16 :goto_3

    :pswitch_a2
    move-object v2, p1

    move v5, p4

    move p3, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    or-int/2addr p1, p3

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData2()I

    move-result p4

    not-int p4, p4

    and-int v6, p1, p4

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v4

    if-gez v4, :cond_bd

    return v4

    :cond_bd
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_9d

    :pswitch_c0
    move-object v2, p1

    move v5, p4

    move p3, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v4

    move p1, v5

    if-gez v4, :cond_d1

    return v4

    :cond_d1
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_d3
    move p4, p1

    move-object p1, v2

    :goto_d5
    move p5, v6

    goto/16 :goto_3

    :pswitch_d8
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-ltz p4, :cond_e8

    return p3

    :cond_e8
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_eb
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-gez p4, :cond_fb

    return p3

    :cond_fb
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_fe
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-ltz p4, :cond_10e

    return p3

    :cond_10e
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_111
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    if-gez p4, :cond_121

    return p3

    :cond_121
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_d3

    :pswitch_124
    move-object v2, p1

    move p1, p4

    move v6, p5

    const/4 p4, 0x0

    :goto_128
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->size()I

    move-result p5

    if-ge p4, p5, :cond_13f

    invoke-virtual {p2, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->elementAt(I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    move v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_13b

    return p1

    :cond_13b
    add-int/lit8 p4, p4, 0x1

    move p1, v5

    goto :goto_128

    :cond_13f
    return p3

    :pswitch_140
    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_14f

    return p1

    :cond_14f
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_151
    move-object p1, v2

    move p4, v5

    goto :goto_d5

    :pswitch_154
    move-object v2, p1

    move v5, p4

    move v6, p5

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    if-ltz p1, :cond_161

    return p1

    :cond_161
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object p2

    goto :goto_151

    :pswitch_166
    move-object v2, p1

    move v5, p4

    move v6, p5

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    if-ltz p1, :cond_17f

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    aget p5, p4, p1

    if-ltz p5, :cond_17d

    if-eq p5, v4, :cond_178

    goto :goto_17d

    :cond_178
    aput p3, p4, p1

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_151

    :cond_17d
    :goto_17d
    aput v4, p4, p1

    :cond_17f
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v3

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p4

    move-object p5, v1

    move v8, v6

    move v6, v5

    if-ltz p1, :cond_191

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    aput p3, v1, p1

    :cond_191
    if-ltz p4, :cond_194

    return p4

    :cond_194
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    :goto_196
    move-object p1, v2

    move p4, v6

    move p5, v8

    goto/16 :goto_3

    :pswitch_19b
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_1c4

    if-lez v6, :cond_1ba

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/lang/String;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1b8

    return p3

    :cond_1b8
    add-int/2addr v4, p4

    goto :goto_1d9

    :cond_1ba
    sub-int/2addr v4, p4

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/lang/String;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1d9

    return p3

    :cond_1c4
    if-lez v6, :cond_1cf

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/lang/String;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1b8

    return p3

    :cond_1cf
    sub-int/2addr v4, p4

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/lang/String;IILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_1d9

    return p3

    :cond_1d9
    :goto_1d9
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto :goto_196

    :pswitch_1dc
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    const/16 p4, 0x24

    const/16 v1, 0xa

    const/16 v7, 0xd

    const/16 v9, 0x8

    if-eq p1, p4, :cond_2db

    const/16 p4, 0x3c

    if-eq p1, p4, :cond_2bf

    const/16 p4, 0x3e

    if-eq p1, p4, :cond_2a3

    const/16 p4, 0x5a

    if-eq p1, p4, :cond_27e

    const/16 p4, 0x5e

    if-eq p1, p4, :cond_260

    const/16 p4, 0x62

    if-eq p1, p4, :cond_245

    const/16 p4, 0x7a

    if-eq p1, p4, :cond_240

    packed-switch p1, :pswitch_data_58a

    goto/16 :goto_317

    :pswitch_20b
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-nez p1, :cond_211

    goto/16 :goto_317

    :cond_211
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/lang/String;IIII)I

    move-result p1

    if-eqz p1, :cond_317

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p4, v1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/lang/String;IIII)I

    move-result p4

    if-ne p1, p4, :cond_227

    goto/16 :goto_317

    :cond_227
    return p3

    :pswitch_228
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    return p3

    :pswitch_22d
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    if-le v4, p1, :cond_23f

    add-int/lit8 p1, v4, -0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_23f
    return p3

    :cond_240
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    return p3

    :cond_245
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-nez p1, :cond_24a

    return p3

    :cond_24a
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/lang/String;IIII)I

    move-result p1

    if-nez p1, :cond_255

    return p3

    :cond_255
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p4, v1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/lang/String;IIII)I

    move-result p4

    if-ne p1, p4, :cond_317

    return p3

    :cond_260
    invoke-static {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_279

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    if-le v4, p1, :cond_278

    add-int/lit8 p1, v4, -0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_278
    return p3

    :cond_279
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-eq v4, p1, :cond_317

    return p3

    :cond_27e
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    add-int/lit8 p4, v4, 0x1

    if-ne p4, p1, :cond_290

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_290
    add-int/lit8 p1, v4, 0x2

    iget v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, v3, :cond_2a2

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-ne p1, v7, :cond_2a2

    invoke-virtual {v0, p4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eq p1, v1, :cond_317

    :cond_2a2
    return p3

    :cond_2a3
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-eqz p1, :cond_2be

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    if-ne v4, p1, :cond_2ac

    goto :goto_2be

    :cond_2ac
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/lang/String;IIII)I

    move-result p1

    if-ne p1, v5, :cond_2be

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/lang/String;IIII)I

    move-result p1

    if-eq p1, v3, :cond_317

    :cond_2be
    :goto_2be
    return p3

    :cond_2bf
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    if-eqz p1, :cond_2da

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne v4, p1, :cond_2c8

    goto :goto_2da

    :cond_2c8
    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    invoke-static {v0, p4, p1, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getWordType(Ljava/lang/String;IIII)I

    move-result p1

    if-ne p1, v3, :cond_2da

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, p1, p4, v4, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getPreviousWordType(Ljava/lang/String;IIII)I

    move-result p1

    if-eq p1, v5, :cond_317

    :cond_2da
    :goto_2da
    return p3

    :cond_2db
    invoke-static {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_2f2

    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    if-ge v4, p1, :cond_2f1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_2f1
    return p3

    :cond_2f2
    iget p1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-eq v4, p1, :cond_317

    add-int/lit8 p4, v4, 0x1

    if-ne p4, p1, :cond_304

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p1

    if-nez p1, :cond_317

    :cond_304
    add-int/lit8 p1, v4, 0x2

    iget v3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, v3, :cond_316

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-ne p1, v7, :cond_316

    invoke-virtual {v0, p4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-eq p1, v1, :cond_317

    :cond_316
    return p3

    :cond_317
    :goto_317
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :pswitch_31b
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    const/high16 p1, 0x10000

    if-lez v6, :cond_375

    if-lt v4, v1, :cond_326

    return p3

    :cond_326
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p4

    invoke-static {p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v1

    if-eqz v1, :cond_33f

    add-int/lit8 v1, v4, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v1, v7, :cond_33f

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {p4, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result p4

    move v4, v1

    :cond_33f
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v5

    if-eqz v5, :cond_36c

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    invoke-virtual {v1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v5

    if-nez v5, :cond_373

    if-lt p4, p1, :cond_356

    return p3

    :cond_356
    int-to-char p1, p4

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p4

    if-nez p4, :cond_373

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_373

    return p3

    :cond_36c
    invoke-virtual {v1, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_373

    return p3

    :cond_373
    add-int/2addr v4, v3

    goto :goto_3c9

    :cond_375
    add-int/lit8 p4, v4, -0x1

    if-ge p4, v1, :cond_3cd

    if-gez p4, :cond_37c

    goto :goto_3cd

    :cond_37c
    invoke-virtual {v0, p4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result v3

    if-eqz v3, :cond_394

    add-int/lit8 v3, v4, -0x2

    if-ltz v3, :cond_394

    add-int/lit8 p4, v4, -0x2

    invoke-virtual {v0, p4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v1

    :cond_394
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v4

    if-eqz v4, :cond_3c1

    invoke-virtual {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_3c8

    if-lt v1, p1, :cond_3ab

    return p3

    :cond_3ab
    int-to-char p1, v1

    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v1

    if-nez v1, :cond_3c8

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-virtual {v3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_3c8

    return p3

    :cond_3c1
    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result p1

    if-nez p1, :cond_3c8

    return p3

    :cond_3c8
    move v4, p4

    :goto_3c9
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :cond_3cd
    :goto_3cd
    return p3

    :cond_3ce
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    if-lez p1, :cond_431

    iget p4, p5, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    if-ge p1, p4, :cond_431

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p4

    if-ltz p4, :cond_430

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p4

    if-gez p4, :cond_3ed

    goto :goto_430

    :cond_3ed
    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p4

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p1

    sub-int/2addr p1, p4

    invoke-static {v8, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_417

    if-lez v6, :cond_40d

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/lang/String;IIII)Z

    move-result p4

    if-nez p4, :cond_40b

    return p3

    :cond_40b
    add-int/2addr v4, p1

    goto :goto_42c

    :cond_40d
    sub-int/2addr v4, p1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatches(Ljava/lang/String;IIII)Z

    move-result p1

    if-nez p1, :cond_42c

    return p3

    :cond_417
    if-lez v6, :cond_422

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/lang/String;IIII)Z

    move-result p4

    if-nez p4, :cond_40b

    return p3

    :cond_422
    sub-int/2addr v4, p1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-static {v0, v4, v1, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regionMatchesIgnoreCase(Ljava/lang/String;IIII)Z

    move-result p1

    if-nez p1, :cond_42c

    return p3

    :cond_42c
    :goto_42c
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_196

    :cond_430
    :goto_430
    return p3

    :cond_431
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-static {p1, v7}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_43b
    move-object v2, p1

    move v6, p4

    move v8, p5

    move-object p5, p0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p1

    iget-object p3, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p3, :cond_463

    if-lez p1, :cond_463

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result p3

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p5

    move v5, v6

    move v6, v8

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p2

    if-gez p2, :cond_462

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    :cond_462
    return p2

    :cond_463
    move v5, v6

    move v6, v8

    if-eqz p3, :cond_485

    if-gez p1, :cond_485

    neg-int p1, p1

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result p3

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-object v1, p0

    :try_start_476
    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p2
    :try_end_47a
    .catchall {:try_start_476 .. :try_end_47a} :catchall_482

    if-gez p2, :cond_481

    iget-object p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p4, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_481
    return p2

    :catchall_482
    move-exception v0

    move-object p1, v0

    throw p1

    :cond_485
    move p1, v5

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_48a
    move-object v2, p1

    move p1, p4

    move v6, p5

    invoke-static {v6, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_4bb

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p4

    if-lez p1, :cond_4a8

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4a7

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p5

    invoke-static {p4, p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchIgnoreCase(II)Z

    move-result p4

    if-nez p4, :cond_4cc

    :cond_4a7
    return p3

    :cond_4a8
    add-int/lit8 v4, v4, -0x1

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4ba

    if-ltz v4, :cond_4ba

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p5

    invoke-static {p4, p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchIgnoreCase(II)Z

    move-result p4

    if-nez p4, :cond_4df

    :cond_4ba
    return p3

    :cond_4bb
    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result p4

    if-lez p1, :cond_4d0

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4cf

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p5

    if-eq p4, p5, :cond_4cc

    goto :goto_4cf

    :cond_4cc
    add-int/lit8 v4, v4, 0x1

    goto :goto_4df

    :cond_4cf
    :goto_4cf
    return p3

    :cond_4d0
    add-int/lit8 v4, v4, -0x1

    iget p5, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v4, p5, :cond_4e3

    if-ltz v4, :cond_4e3

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p5

    if-eq p4, p5, :cond_4df

    goto :goto_4e3

    :cond_4df
    :goto_4df
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_4e3
    :goto_4e3
    return p3

    :cond_4e4
    move-object v2, p1

    move p1, p4

    move v6, p5

    const/4 p4, 0x4

    if-lez p1, :cond_523

    if-lt v4, v1, :cond_4ed

    return p3

    :cond_4ed
    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result p5

    invoke-static {v6, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_505

    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result p3

    if-eqz p3, :cond_521

    add-int/lit8 p3, v4, 0x1

    iget p4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge p3, p4, :cond_521

    move v4, p3

    goto :goto_521

    :cond_505
    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result p4

    if-eqz p4, :cond_51a

    add-int/lit8 p4, v4, 0x1

    iget v1, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge p4, v1, :cond_51a

    invoke-virtual {v0, p4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {p5, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result p5

    move v4, p4

    :cond_51a
    invoke-static {p5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p4

    if-eqz p4, :cond_521

    return p3

    :cond_521
    :goto_521
    add-int/2addr v4, v3

    goto :goto_55d

    :cond_523
    add-int/lit8 p5, v4, -0x1

    if-ge p5, v1, :cond_561

    if-gez p5, :cond_52a

    goto :goto_561

    :cond_52a
    invoke-virtual {v0, p5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v6, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p4

    if-eqz p4, :cond_541

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result p3

    if-eqz p3, :cond_55c

    add-int/lit8 p3, v4, -0x2

    if-ltz p3, :cond_55c

    add-int/lit8 p5, v4, -0x2

    goto :goto_55c

    :cond_541
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isLowSurrogate(I)Z

    move-result p4

    if-eqz p4, :cond_555

    add-int/lit8 p4, v4, -0x2

    if-ltz p4, :cond_555

    add-int/lit8 p5, v4, -0x2

    invoke-virtual {v0, p5}, Ljava/lang/String;->charAt(I)C

    move-result p4

    invoke-static {p4, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v1

    :cond_555
    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result p4

    if-nez p4, :cond_55c

    return p3

    :cond_55c
    :goto_55c
    move v4, p5

    :goto_55d
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    goto/16 :goto_d3

    :cond_561
    :goto_561
    return p3

    :pswitch_data_562
    .packed-switch 0x3
        :pswitch_31b
        :pswitch_31b
        :pswitch_1dc
        :pswitch_19b
        :pswitch_166
        :pswitch_154
        :pswitch_140
        :pswitch_154
        :pswitch_124
    .end packed-switch

    :pswitch_data_578
    .packed-switch 0x14
        :pswitch_111
        :pswitch_fe
        :pswitch_eb
        :pswitch_d8
        :pswitch_c0
        :pswitch_a2
        :pswitch_4c
    .end packed-switch

    :pswitch_data_58a
    .packed-switch 0x40
        :pswitch_22d
        :pswitch_228
        :pswitch_20b
    .end packed-switch
.end method

.method private static final regionMatches(Ljava/lang/String;IIII)Z
    .registers 5

    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    invoke-virtual {p0, p1, p0, p3, p4}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private static final regionMatches(Ljava/lang/String;IILjava/lang/String;I)Z
    .registers 6

    sub-int/2addr p2, p1

    const/4 v0, 0x0

    if-ge p2, p4, :cond_5

    return v0

    :cond_5
    invoke-virtual {p0, p1, p3, v0, p4}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private static final regionMatches(Ljava/text/CharacterIterator;IIII)Z
    .registers 7

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    :goto_8
    add-int/lit8 p2, p4, -0x1

    if-lez p4, :cond_1f

    add-int/lit8 p4, p1, 0x1

    invoke-interface {p0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    add-int/lit8 v1, p3, 0x1

    invoke-interface {p0, p3}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p3

    if-eq p1, p3, :cond_1b

    return v0

    :cond_1b
    move p1, p4

    move p3, v1

    move p4, p2

    goto :goto_8

    :cond_1f
    const/4 p0, 0x1

    return p0
.end method

.method private static final regionMatches(Ljava/text/CharacterIterator;IILjava/lang/String;I)Z
    .registers 8

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    const/4 p2, 0x0

    :goto_9
    add-int/lit8 v1, p4, -0x1

    if-lez p4, :cond_20

    add-int/lit8 p4, p1, 0x1

    invoke-interface {p0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p3, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-eq p1, p2, :cond_1c

    return v0

    :cond_1c
    move p1, p4

    move p4, v1

    move p2, v2

    goto :goto_9

    :cond_20
    const/4 p0, 0x1

    return p0
.end method

.method private static final regionMatches([CIIII)Z
    .registers 7

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    :goto_8
    add-int/lit8 p2, p4, -0x1

    if-lez p4, :cond_1b

    add-int/lit8 p4, p1, 0x1

    aget-char p1, p0, p1

    add-int/lit8 v1, p3, 0x1

    aget-char p3, p0, p3

    if-eq p1, p3, :cond_17

    return v0

    :cond_17
    move p1, p4

    move p3, v1

    move p4, p2

    goto :goto_8

    :cond_1b
    const/4 p0, 0x1

    return p0
.end method

.method private static final regionMatches([CIILjava/lang/String;I)Z
    .registers 8

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    const/4 p2, 0x0

    :goto_9
    add-int/lit8 v1, p4, -0x1

    if-lez p4, :cond_1e

    add-int/lit8 p4, p1, 0x1

    aget-char p1, p0, p1

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p3, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-eq p1, p2, :cond_1a

    return v0

    :cond_1a
    move p1, p4

    move p4, v1

    move p2, v2

    goto :goto_9

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private static final regionMatchesIgnoreCase(Ljava/lang/String;IIII)Z
    .registers 11

    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    const/4 v1, 0x1

    move-object v3, p0

    move-object v0, p0

    move v2, p1

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private static final regionMatchesIgnoreCase(Ljava/lang/String;IILjava/lang/String;I)Z
    .registers 11

    const/4 v1, 0x1

    const/4 v4, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    return p0
.end method

.method private static final regionMatchesIgnoreCase(Ljava/text/CharacterIterator;IIII)Z
    .registers 7

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    :goto_8
    add-int/lit8 p2, p4, -0x1

    if-lez p4, :cond_35

    add-int/lit8 p4, p1, 0x1

    invoke-interface {p0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    add-int/lit8 v1, p3, 0x1

    invoke-interface {p0, p3}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p3

    if-ne p1, p3, :cond_1b

    goto :goto_31

    :cond_1b
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-static {p3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p3

    if-ne p1, p3, :cond_26

    goto :goto_31

    :cond_26
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-static {p3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p3

    if-eq p1, p3, :cond_31

    return v0

    :cond_31
    :goto_31
    move p1, p4

    move p3, v1

    move p4, p2

    goto :goto_8

    :cond_35
    const/4 p0, 0x1

    return p0
.end method

.method private static final regionMatchesIgnoreCase(Ljava/text/CharacterIterator;IILjava/lang/String;I)Z
    .registers 8

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    const/4 p2, 0x0

    :goto_9
    add-int/lit8 v1, p4, -0x1

    if-lez p4, :cond_36

    add-int/lit8 p4, p1, 0x1

    invoke-interface {p0, p1}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result p1

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p3, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-ne p1, p2, :cond_1c

    goto :goto_32

    :cond_1c
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p2

    if-ne p1, p2, :cond_27

    goto :goto_32

    :cond_27
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-static {p2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p2

    if-eq p1, p2, :cond_32

    return v0

    :cond_32
    :goto_32
    move p1, p4

    move p4, v1

    move p2, v2

    goto :goto_9

    :cond_36
    const/4 p0, 0x1

    return p0
.end method

.method private static final regionMatchesIgnoreCase([CIIII)Z
    .registers 7

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    :goto_8
    add-int/lit8 p2, p4, -0x1

    if-lez p4, :cond_31

    add-int/lit8 p4, p1, 0x1

    aget-char p1, p0, p1

    add-int/lit8 v1, p3, 0x1

    aget-char p3, p0, p3

    if-ne p1, p3, :cond_17

    goto :goto_2d

    :cond_17
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-static {p3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p3

    if-ne p1, p3, :cond_22

    goto :goto_2d

    :cond_22
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-static {p3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p3

    if-eq p1, p3, :cond_2d

    return v0

    :cond_2d
    :goto_2d
    move p1, p4

    move p3, v1

    move p4, p2

    goto :goto_8

    :cond_31
    const/4 p0, 0x1

    return p0
.end method

.method private static final regionMatchesIgnoreCase([CIILjava/lang/String;I)Z
    .registers 8

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    sub-int/2addr p2, p1

    if-ge p2, p4, :cond_8

    return v0

    :cond_8
    const/4 p2, 0x0

    :goto_9
    add-int/lit8 v1, p4, -0x1

    if-lez p4, :cond_34

    add-int/lit8 p4, p1, 0x1

    aget-char p1, p0, p1

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {p3, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-ne p1, p2, :cond_1a

    goto :goto_30

    :cond_1a
    invoke-static {p1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p1

    invoke-static {p2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p2

    if-ne p1, p2, :cond_25

    goto :goto_30

    :cond_25
    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    invoke-static {p2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p2

    if-eq p1, p2, :cond_30

    return v0

    :cond_30
    :goto_30
    move p1, p4

    move p4, v1

    move p2, v2

    goto :goto_9

    :cond_34
    const/4 p0, 0x1

    return p0
.end method

.method private setPattern(Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/16 p1, 0x200

    invoke-static {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p1

    if-eqz p1, :cond_12

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParserForXMLSchema;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParserForXMLSchema;-><init>()V

    goto :goto_17

    :cond_12
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;-><init>()V

    :goto_17
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-virtual {p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parse(Ljava/lang/String;I)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    move-result-object p2

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget p2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->parennumber:I

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    iget-boolean p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegexParser;->hasBackReferences:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->hasBackReferences:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;

    if-nez v1, :cond_9

    return v0

    :cond_9
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    iget p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    if-ne v1, p1, :cond_1d

    const/4 p1, 0x1

    return p1

    :cond_1d
    return v0
.end method

.method public equals(Ljava/lang/String;I)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    if-ne p1, p2, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public getNumberOfGroups()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    return v0
.end method

.method public getOptions()Ljava/lang/String;
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->createOptionString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPattern()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->regex:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->getOptions()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public matches(Ljava/lang/String;)Z
    .registers 5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches(Ljava/lang/String;IILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z

    move-result p1

    return p1
.end method

.method public matches(Ljava/lang/String;II)Z
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches(Ljava/lang/String;IILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z

    move-result p1

    return p1
.end method

.method public matches(Ljava/lang/String;IILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z
    .registers 13

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1d2

    if-nez v0, :cond_e

    :try_start_5
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->prepare()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_e

    :catchall_9
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_1d5

    :cond_e
    :goto_e
    :try_start_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;
    :try_end_10
    .catchall {:try_start_e .. :try_end_10} :catchall_1d2

    if-nez v0, :cond_19

    :try_start_12
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_9

    :cond_19
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_1d2

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    monitor-enter v1

    :try_start_1d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    iget-boolean v2, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z
    :try_end_21
    .catchall {:try_start_1d .. :try_end_21} :catchall_1cb

    if-eqz v2, :cond_28

    :try_start_23
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;-><init>()V
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_2a

    :cond_28
    move-object v3, v0

    goto :goto_2f

    :catchall_2a
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_1ce

    :goto_2f
    :try_start_2f
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->numberOfClosures:I

    invoke-virtual {v3, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->reset(Ljava/lang/String;III)V

    monitor-exit v1
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_1cb

    if-eqz p4, :cond_40

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    invoke-virtual {p4, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setNumberOfGroups(I)V

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setSource(Ljava/lang/String;)V

    goto :goto_4e

    :cond_40
    iget-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->hasBackReferences:Z

    if-eqz p2, :cond_4e

    new-instance p4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-direct {p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;-><init>()V

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    invoke-virtual {p4, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setNumberOfGroups(I)V

    :cond_4e
    :goto_4e
    iput-object p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/16 p3, 0x200

    invoke-static {p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p2

    const/4 p3, 0x1

    const/4 p4, 0x0

    if-eqz p2, :cond_7e

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iget v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    const/4 v6, 0x1

    iget v7, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    iget p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, p2, :cond_7d

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_7a

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    invoke-virtual {p2, p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p2, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_7a
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p3

    :cond_7d
    return p4

    :cond_7e
    move-object v2, p0

    iget-boolean p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOnly:Z

    if-eqz p2, :cond_a8

    iget-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-virtual {p2, p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;->matches(Ljava/lang/String;II)I

    move-result p1

    if-ltz p1, :cond_a5

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_a2

    invoke-virtual {p2, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p2, p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_a2
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p3

    :cond_a5
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p4

    :cond_a8
    iget-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    if-eqz p2, :cond_bb

    iget-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-virtual {p2, p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;->matches(Ljava/lang/String;II)I

    move-result p2

    if-gez p2, :cond_bb

    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p4

    :cond_bb
    iget p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    iget v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->minlength:I

    sub-int/2addr p2, v0

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v1, -0x1

    if-eqz v0, :cond_10d

    iget v4, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    const/4 v5, 0x7

    if-ne v4, v5, :cond_10d

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v0

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    if-nez v0, :cond_10d

    iget v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v0

    if-eqz v0, :cond_e8

    iget v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    goto/16 :goto_1b7

    :cond_e8
    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, v0

    const/4 v0, 0x1

    :goto_ec
    if-gt v5, p2, :cond_1b2

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result v4

    if-eqz v4, :cond_fa

    const/4 v0, 0x1

    goto :goto_10a

    :cond_fa
    if-eqz v0, :cond_109

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_109

    goto/16 :goto_1b2

    :cond_109
    const/4 v0, 0x0

    :goto_10a
    add-int/lit8 v5, v5, 0x1

    goto :goto_ec

    :cond_10d
    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    if-eqz v0, :cond_1a2

    iget v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/4 v5, 0x2

    invoke-static {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v4

    if-eqz v4, :cond_16f

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    iget v4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, v4

    :goto_123
    if-gt v5, p2, :cond_1b2

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v6

    if-eqz v6, :cond_144

    add-int/lit8 v6, v5, 0x1

    iget v7, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v6, v7, :cond_144

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v4, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_160

    goto :goto_16c

    :cond_144
    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v6

    if-nez v6, :cond_160

    int-to-char v4, v4

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v6

    if-nez v6, :cond_160

    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_160

    goto :goto_16c

    :cond_160
    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_16c

    goto :goto_1b2

    :cond_16c
    :goto_16c
    add-int/lit8 v5, v5, 0x1

    goto :goto_123

    :cond_16f
    iget v4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, v4

    :goto_172
    if-gt v5, p2, :cond_1b2

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v6

    if-eqz v6, :cond_18c

    add-int/lit8 v6, v5, 0x1

    iget v7, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v6, v7, :cond_18c

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v4, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v4

    :cond_18c
    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_193

    goto :goto_19f

    :cond_193
    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_19f

    goto :goto_1b2

    :cond_19f
    :goto_19f
    add-int/lit8 v5, v5, 0x1

    goto :goto_172

    :cond_1a2
    iget p1, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, p1

    :goto_1a5
    if-gt v5, p2, :cond_1b2

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_1b4

    :cond_1b2
    :goto_1b2
    move p1, v1

    goto :goto_1b7

    :cond_1b4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1a5

    :goto_1b7
    if-ltz p1, :cond_1c8

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_1c5

    invoke-virtual {p2, p4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p2, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_1c5
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p3

    :cond_1c8
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p4

    :catchall_1cb
    move-exception v0

    move-object v2, p0

    :goto_1cd
    move-object p1, v0

    :goto_1ce
    :try_start_1ce
    monitor-exit v1
    :try_end_1cf
    .catchall {:try_start_1ce .. :try_end_1cf} :catchall_1d0

    throw p1

    :catchall_1d0
    move-exception v0

    goto :goto_1cd

    :catchall_1d2
    move-exception v0

    move-object v2, p0

    :goto_1d4
    move-object p1, v0

    :goto_1d5
    :try_start_1d5
    monitor-exit p0
    :try_end_1d6
    .catchall {:try_start_1d5 .. :try_end_1d6} :catchall_1d7

    throw p1

    :catchall_1d7
    move-exception v0

    goto :goto_1d4
.end method

.method public matches(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches(Ljava/lang/String;IILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z

    move-result p1

    return p1
.end method

.method public matches(Ljava/text/CharacterIterator;)Z
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches(Ljava/text/CharacterIterator;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z

    move-result p1

    return p1
.end method

.method public matches(Ljava/text/CharacterIterator;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z
    .registers 13

    invoke-interface {p1}, Ljava/text/CharacterIterator;->getBeginIndex()I

    move-result v0

    invoke-interface {p1}, Ljava/text/CharacterIterator;->getEndIndex()I

    move-result v1

    monitor-enter p0

    :try_start_9
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_1d8

    if-nez v2, :cond_16

    :try_start_d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->prepare()V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    goto :goto_16

    :catchall_11
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto/16 :goto_1db

    :cond_16
    :goto_16
    :try_start_16
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;
    :try_end_18
    .catchall {:try_start_16 .. :try_end_18} :catchall_1d8

    if-nez v2, :cond_21

    :try_start_1a
    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    invoke-direct {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_11

    :cond_21
    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_1d8

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    monitor-enter v2

    :try_start_25
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    iget-boolean v4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_1d1

    if-eqz v4, :cond_30

    :try_start_2b
    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    invoke-direct {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;-><init>()V
    :try_end_30
    .catchall {:try_start_2b .. :try_end_30} :catchall_32

    :cond_30
    move-object v4, v3

    goto :goto_37

    :catchall_32
    move-exception v0

    move-object p1, v0

    move-object v3, p0

    goto/16 :goto_1d4

    :goto_37
    :try_start_37
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->numberOfClosures:I

    invoke-virtual {v4, p1, v0, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->reset(Ljava/text/CharacterIterator;III)V

    monitor-exit v2
    :try_end_3d
    .catchall {:try_start_37 .. :try_end_3d} :catchall_1d1

    if-eqz p2, :cond_48

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setNumberOfGroups(I)V

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setSource(Ljava/text/CharacterIterator;)V

    goto :goto_56

    :cond_48
    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->hasBackReferences:Z

    if-eqz v0, :cond_56

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-direct {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;-><init>()V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    invoke-virtual {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setNumberOfGroups(I)V

    :cond_56
    :goto_56
    iput-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/16 v0, 0x200

    invoke-static {p2, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_86

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iget v6, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    const/4 v7, 0x1

    iget v8, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    iget p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, p2, :cond_85

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_82

    iget v2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    invoke-virtual {p2, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p2, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_82
    iput-boolean v1, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return v0

    :cond_85
    return v1

    :cond_86
    move-object v3, p0

    iget-boolean p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOnly:Z

    if-eqz p2, :cond_b0

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget v2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v5, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-virtual {p2, p1, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;->matches(Ljava/text/CharacterIterator;II)I

    move-result p1

    if-ltz p1, :cond_ad

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_aa

    invoke-virtual {p2, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, p1

    invoke-virtual {p2, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_aa
    iput-boolean v1, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return v0

    :cond_ad
    iput-boolean v1, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return v1

    :cond_b0
    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    if-eqz p2, :cond_c3

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget v2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v5, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-virtual {p2, p1, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;->matches(Ljava/text/CharacterIterator;II)I

    move-result p2

    if-gez p2, :cond_c3

    iput-boolean v1, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return v1

    :cond_c3
    iget p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    iget v2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->minlength:I

    sub-int/2addr p2, v2

    iget-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v5, -0x1

    if-eqz v2, :cond_115

    iget v6, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    const/4 v7, 0x7

    if-ne v6, v7, :cond_115

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v2

    iget v2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    if-nez v2, :cond_115

    iget v2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/4 v6, 0x4

    invoke-static {v2, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v2

    if-eqz v2, :cond_f0

    iget v6, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v7, 0x1

    iget v8, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    goto/16 :goto_1bd

    :cond_f0
    iget v2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v6, v2

    const/4 v2, 0x1

    :goto_f4
    if-gt v6, p2, :cond_1b8

    invoke-interface {p1, v6}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v7

    invoke-static {v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result v7

    if-eqz v7, :cond_102

    const/4 v2, 0x1

    goto :goto_112

    :cond_102
    if-eqz v2, :cond_111

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v7, 0x1

    iget v8, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v5

    if-ltz v5, :cond_111

    goto/16 :goto_1b8

    :cond_111
    const/4 v2, 0x0

    :goto_112
    add-int/lit8 v6, v6, 0x1

    goto :goto_f4

    :cond_115
    iget-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    if-eqz v2, :cond_1a8

    iget v6, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/4 v7, 0x2

    invoke-static {v6, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v6

    if-eqz v6, :cond_176

    iget-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v2

    iget v6, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    :goto_12a
    if-gt v6, p2, :cond_1b8

    invoke-interface {p1, v6}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v7

    invoke-static {v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v8

    if-eqz v8, :cond_14b

    add-int/lit8 v8, v6, 0x1

    iget v9, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v8, v9, :cond_14b

    invoke-interface {p1, v8}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v8

    invoke-static {v7, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v7

    invoke-virtual {v2, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v7

    if-nez v7, :cond_167

    goto :goto_173

    :cond_14b
    invoke-virtual {v2, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v8

    if-nez v8, :cond_167

    int-to-char v7, v7

    invoke-static {v7}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v7

    invoke-virtual {v2, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v8

    if-nez v8, :cond_167

    invoke-static {v7}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v7

    invoke-virtual {v2, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v7

    if-nez v7, :cond_167

    goto :goto_173

    :cond_167
    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v7, 0x1

    iget v8, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v5

    if-ltz v5, :cond_173

    goto :goto_1b8

    :cond_173
    :goto_173
    add-int/lit8 v6, v6, 0x1

    goto :goto_12a

    :cond_176
    iget v6, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    :goto_178
    if-gt v6, p2, :cond_1b8

    invoke-interface {p1, v6}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v7

    invoke-static {v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v8

    if-eqz v8, :cond_192

    add-int/lit8 v8, v6, 0x1

    iget v9, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v8, v9, :cond_192

    invoke-interface {p1, v8}, Ljava/text/CharacterIterator;->setIndex(I)C

    move-result v8

    invoke-static {v7, v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v7

    :cond_192
    invoke-virtual {v2, v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v7

    if-nez v7, :cond_199

    goto :goto_1a5

    :cond_199
    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v7, 0x1

    iget v8, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v5

    if-ltz v5, :cond_1a5

    goto :goto_1b8

    :cond_1a5
    :goto_1a5
    add-int/lit8 v6, v6, 0x1

    goto :goto_178

    :cond_1a8
    iget p1, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v6, p1

    :goto_1ab
    if-gt v6, p2, :cond_1b8

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v7, 0x1

    iget v8, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v3 .. v8}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharacterIterator(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v5

    if-ltz v5, :cond_1ba

    :cond_1b8
    :goto_1b8
    move p1, v5

    goto :goto_1bd

    :cond_1ba
    add-int/lit8 v6, v6, 0x1

    goto :goto_1ab

    :goto_1bd
    if-ltz p1, :cond_1ce

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_1cb

    invoke-virtual {p2, v1, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p2, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_1cb
    iput-boolean v1, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return v0

    :cond_1ce
    iput-boolean v1, v4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return v1

    :catchall_1d1
    move-exception v0

    move-object v3, p0

    :goto_1d3
    move-object p1, v0

    :goto_1d4
    :try_start_1d4
    monitor-exit v2
    :try_end_1d5
    .catchall {:try_start_1d4 .. :try_end_1d5} :catchall_1d6

    throw p1

    :catchall_1d6
    move-exception v0

    goto :goto_1d3

    :catchall_1d8
    move-exception v0

    move-object v3, p0

    :goto_1da
    move-object p1, v0

    :goto_1db
    :try_start_1db
    monitor-exit p0
    :try_end_1dc
    .catchall {:try_start_1db .. :try_end_1dc} :catchall_1dd

    throw p1

    :catchall_1dd
    move-exception v0

    goto :goto_1da
.end method

.method public matches([C)Z
    .registers 5

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches([CIILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z

    move-result p1

    return p1
.end method

.method public matches([CII)Z
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches([CIILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z

    move-result p1

    return p1
.end method

.method public matches([CIILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z
    .registers 13

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1c8

    if-nez v0, :cond_e

    :try_start_5
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->prepare()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_e

    :catchall_9
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_1cb

    :cond_e
    :goto_e
    :try_start_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;
    :try_end_10
    .catchall {:try_start_e .. :try_end_10} :catchall_1c8

    if-nez v0, :cond_19

    :try_start_12
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_9

    :cond_19
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_1c8

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    monitor-enter v1

    :try_start_1d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->context:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    iget-boolean v2, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z
    :try_end_21
    .catchall {:try_start_1d .. :try_end_21} :catchall_1c1

    if-eqz v2, :cond_28

    :try_start_23
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;-><init>()V
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_2a

    :cond_28
    move-object v3, v0

    goto :goto_2f

    :catchall_2a
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_1c4

    :goto_2f
    :try_start_2f
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->numberOfClosures:I

    invoke-virtual {v3, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->reset([CIII)V

    monitor-exit v1
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_1c1

    if-eqz p4, :cond_40

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    invoke-virtual {p4, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setNumberOfGroups(I)V

    invoke-virtual {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setSource([C)V

    goto :goto_4e

    :cond_40
    iget-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->hasBackReferences:Z

    if-eqz p2, :cond_4e

    new-instance p4, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-direct {p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;-><init>()V

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->nofparen:I

    invoke-virtual {p4, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setNumberOfGroups(I)V

    :cond_4e
    :goto_4e
    iput-object p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/16 p3, 0x200

    invoke-static {p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result p2

    const/4 p3, 0x1

    const/4 p4, 0x0

    if-eqz p2, :cond_7e

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    iget v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    const/4 v6, 0x1

    iget v7, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    iget p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ne p1, p2, :cond_7d

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_7a

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    invoke-virtual {p2, p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p2, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_7a
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p3

    :cond_7d
    return p4

    :cond_7e
    move-object v2, p0

    iget-boolean p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOnly:Z

    if-eqz p2, :cond_a8

    iget-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-virtual {p2, p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;->matches([CII)I

    move-result p1

    if-ltz p1, :cond_a5

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_a2

    invoke-virtual {p2, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p2, p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_a2
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p3

    :cond_a5
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p4

    :cond_a8
    iget-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    if-eqz p2, :cond_bb

    iget-object p2, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget v1, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-virtual {p2, p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;->matches([CII)I

    move-result p2

    if-gez p2, :cond_bb

    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p4

    :cond_bb
    iget p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    iget v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->minlength:I

    sub-int/2addr p2, v0

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v1, -0x1

    if-eqz v0, :cond_10b

    iget v4, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    const/4 v5, 0x7

    if-ne v4, v5, :cond_10b

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getChild()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    move-result-object v0

    iget v0, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    if-nez v0, :cond_10b

    iget v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v0

    if-eqz v0, :cond_e8

    iget v5, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result p1

    goto/16 :goto_1ad

    :cond_e8
    iget v0, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, v0

    const/4 v0, 0x1

    :goto_ec
    if-gt v5, p2, :cond_1a8

    aget-char v4, p1, v5

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isEOLChar(I)Z

    move-result v4

    if-eqz v4, :cond_f8

    const/4 v0, 0x1

    goto :goto_108

    :cond_f8
    if-eqz v0, :cond_107

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_107

    goto/16 :goto_1a8

    :cond_107
    const/4 v0, 0x0

    :goto_108
    add-int/lit8 v5, v5, 0x1

    goto :goto_ec

    :cond_10b
    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    if-eqz v0, :cond_198

    iget v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/4 v5, 0x2

    invoke-static {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v4

    if-eqz v4, :cond_169

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    iget v4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, v4

    :goto_121
    if-gt v5, p2, :cond_1a8

    aget-char v4, p1, v5

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v6

    if-eqz v6, :cond_13e

    add-int/lit8 v6, v5, 0x1

    iget v7, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v6, v7, :cond_13e

    aget-char v6, p1, v6

    invoke-static {v4, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_15a

    goto :goto_166

    :cond_13e
    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v6

    if-nez v6, :cond_15a

    int-to-char v4, v4

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v6

    if-nez v6, :cond_15a

    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_15a

    goto :goto_166

    :cond_15a
    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_166

    goto :goto_1a8

    :cond_166
    :goto_166
    add-int/lit8 v5, v5, 0x1

    goto :goto_121

    :cond_169
    iget v4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, v4

    :goto_16c
    if-gt v5, p2, :cond_1a8

    aget-char v4, p1, v5

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->isHighSurrogate(I)Z

    move-result v6

    if-eqz v6, :cond_182

    add-int/lit8 v6, v5, 0x1

    iget v7, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    if-ge v6, v7, :cond_182

    aget-char v6, p1, v6

    invoke-static {v4, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->composeFromSurrogates(II)I

    move-result v4

    :cond_182
    invoke-virtual {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->match(I)Z

    move-result v4

    if-nez v4, :cond_189

    goto :goto_195

    :cond_189
    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_195

    goto :goto_1a8

    :cond_195
    :goto_195
    add-int/lit8 v5, v5, 0x1

    goto :goto_16c

    :cond_198
    iget p1, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    move v5, p1

    :goto_19b
    if-gt v5, p2, :cond_1a8

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v6, 0x1

    iget v7, v2, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matchCharArray(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;III)I

    move-result v1

    if-ltz v1, :cond_1aa

    :cond_1a8
    :goto_1a8
    move p1, v1

    goto :goto_1ad

    :cond_1aa
    add-int/lit8 v5, v5, 0x1

    goto :goto_19b

    :goto_1ad
    if-ltz p1, :cond_1be

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    if-eqz p2, :cond_1bb

    invoke-virtual {p2, p4, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    iget-object p2, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-virtual {p2, p4, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V

    :cond_1bb
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p3

    :cond_1be
    iput-boolean p4, v3, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return p4

    :catchall_1c1
    move-exception v0

    move-object v2, p0

    :goto_1c3
    move-object p1, v0

    :goto_1c4
    :try_start_1c4
    monitor-exit v1
    :try_end_1c5
    .catchall {:try_start_1c4 .. :try_end_1c5} :catchall_1c6

    throw p1

    :catchall_1c6
    move-exception v0

    goto :goto_1c3

    :catchall_1c8
    move-exception v0

    move-object v2, p0

    :goto_1ca
    move-object p1, v0

    :goto_1cb
    :try_start_1cb
    monitor-exit p0
    :try_end_1cc
    .catchall {:try_start_1cb .. :try_end_1cc} :catchall_1cd

    throw p1

    :catchall_1cd
    move-exception v0

    goto :goto_1ca
.end method

.method public matches([CLcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z
    .registers 5

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches([CIILcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;)Z

    move-result p1

    return p1
.end method

.method public prepare()V
    .registers 10

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->compile(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getMinLength()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->minlength:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    const/16 v2, 0x80

    invoke-static {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    const/16 v2, 0x200

    const/4 v3, 0x1

    if-nez v1, :cond_38

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-static {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_38

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-virtual {v4, v1, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->analyzeFirstCharacter(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;I)I

    move-result v4

    if-ne v4, v3, :cond_38

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->firstChar:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    :cond_38
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    const/4 v4, 0x2

    const/16 v5, 0x100

    if-eqz v1, :cond_8f

    iget v6, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->type:I

    const/4 v7, 0x6

    if-eq v6, v7, :cond_46

    if-ne v6, v3, :cond_8f

    :cond_46
    iget-object v8, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->next:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    if-nez v8, :cond_8f

    iput-boolean v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOnly:Z

    if-ne v6, v7, :cond_55

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    goto :goto_7d

    :cond_55
    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result v0

    const/high16 v1, 0x10000

    if-lt v0, v1, :cond_6a

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->decomposeToSurrogates(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    goto :goto_7d

    :cond_6a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->operations:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Op;->getData()I

    move-result v0

    int-to-char v0, v0

    new-array v1, v3, [C

    const/4 v2, 0x0

    aput-char v0, v1, v2

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    :goto_7d
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOptions:I

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v0

    invoke-direct {v1, v2, v5, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;-><init>(Ljava/lang/String;IZ)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    return-void

    :cond_8f
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-static {v1, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_d6

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-static {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v1

    if-nez v1, :cond_d6

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;-><init>()V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-virtual {v2, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->findFixedString(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;I)V

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->token:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-nez v2, :cond_b1

    move-object v2, v0

    goto :goto_b5

    :cond_b1
    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->getString()Ljava/lang/String;

    move-result-object v2

    :goto_b5
    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    iget v1, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token$FixedStringContainer;->options:I

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOptions:I

    if-eqz v2, :cond_c5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v1, v4, :cond_c5

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    :cond_c5
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedString:Ljava/lang/String;

    if-eqz v0, :cond_d6

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringOptions:I

    invoke-static {v2, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->isSet(II)Z

    move-result v2

    invoke-direct {v1, v0, v5, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;-><init>(Ljava/lang/String;IZ)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->fixedStringTable:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/BMPattern;

    :cond_d6
    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->setPattern(Ljava/lang/String;I)V

    return-void
.end method

.method public setPattern(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;
        }
    .end annotation

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->parseOptions(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->setPattern(Ljava/lang/String;I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->tokentree:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->options:I

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression.Context (com.ctc.wstx.shaded.msv_core.datatype.regexp.RegularExpression$Context)
.class final Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Context"
.end annotation


# instance fields
.field charTarget:[C

.field ciTarget:Ljava/text/CharacterIterator;

.field inuse:Z

.field length:I

.field limit:I

.field match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

.field offsets:[I

.field start:I

.field strTarget:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    return-void
.end method

.method private resetCommon(I)V
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->length:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->inuse:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->match:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    if-eqz v0, :cond_14

    array-length v0, v0

    if-eq v0, p1, :cond_18

    :cond_14
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    :cond_18
    const/4 v0, 0x0

    :goto_19
    if-ge v0, p1, :cond_23

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->offsets:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_23
    return-void
.end method


# virtual methods
.method public reset(Ljava/lang/String;III)V
    .registers 5

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->strTarget:Ljava/lang/String;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-direct {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->resetCommon(I)V

    return-void
.end method

.method public reset(Ljava/text/CharacterIterator;III)V
    .registers 5

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->ciTarget:Ljava/text/CharacterIterator;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-direct {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->resetCommon(I)V

    return-void
.end method

.method public reset([CIII)V
    .registers 5

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->charTarget:[C

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->start:I

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->limit:I

    invoke-direct {p0, p4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression$Context;->resetCommon(I)V

    return-void
.end method

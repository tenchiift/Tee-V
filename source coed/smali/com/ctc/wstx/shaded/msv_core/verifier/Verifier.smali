###### Class com.ctc.wstx.shaded.msv_core.verifier.Verifier (com.ctc.wstx.shaded.msv_core.verifier.Verifier)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;


# static fields
.field private static final DEFAULT_PANIC_LEVEL:I = 0x3

.field public static final ERR_DUPLICATE_ID:Ljava/lang/String; = "Verifier.Error.DuplicateId"

.field public static final ERR_MISSING_ATTRIBUTE:Ljava/lang/String; = "Verifier.Error.MissingAttribute"

.field public static final ERR_UNCOMPLETED_CONTENT:Ljava/lang/String; = "Verifier.Error.UncompletedContent"

.field public static final ERR_UNEXPECTED_ATTRIBUTE:Ljava/lang/String; = "Verifier.Error.UnexpectedAttribute"

.field public static final ERR_UNEXPECTED_ELEMENT:Ljava/lang/String; = "Verifier.Error.UnexpectedElement"

.field public static final ERR_UNEXPECTED_STARTTAG:Ljava/lang/String; = "Verifier.Error.UnexpectedStartTag"

.field public static final ERR_UNEXPECTED_TEXT:Ljava/lang/String; = "Verifier.Error.UnexpectedText"

.field public static final ERR_UNSOLD_IDREF:Ljava/lang/String; = "Verifier.Error.UnsoldIDREF"


# instance fields
.field private final attributeType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

.field private final characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

.field protected current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

.field protected final docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;

.field private duplicateIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected errorHandler:Lorg/xml/sax/ErrorHandler;

.field protected hadError:Z

.field private initialPanicLevel:I

.field private isFinished:Z

.field protected panicLevel:I

.field stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

.field private final sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

.field private stringCareLevel:I

.field private text:Ljava/lang/StringBuffer;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V
    .registers 10

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    const/4 v0, 0x2

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stringCareLevel:I

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->initialPanicLevel:I

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->attributeType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-void
.end method

.method public static localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    const-string v0, "com.ctc.wstx.shaded.msv_core.verifier.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public characters([CII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stringCareLevel:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_a

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    :cond_a
    return-void
.end method

.method public endDocument()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->performIDcheck:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->ids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->idrefs:Ljava/util/Set;

    invoke-interface {v0, v2}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_41

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->hadError:Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->idrefs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1d
    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->ids:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1d

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v4, v5, v2

    const-string v4, "Verifier.Error.UnsoldIDREF"

    invoke-static {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    goto :goto_1d

    :cond_41
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->duplicateIds:Ljava/util/Set;

    if-eqz v0, :cond_61

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v4, v5, v2

    const-string v4, "Verifier.Error.DuplicateId"

    invoke-static {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    goto :goto_49

    :cond_61
    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->isFinished:Z

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p1, :cond_4

    const-string p1, ""

    :cond_4
    if-eqz p2, :cond_c

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    :cond_c
    move-object p2, p3

    :cond_d
    if-eqz p3, :cond_15

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_16

    :cond_15
    move-object p3, p2

    :cond_16
    sget-boolean v0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v0, :cond_42

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n-- endElement("

    const-string v2, ")"

    invoke-static {v1, p3, v2}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    invoke-interface {v2}, Lorg/xml/sax/Locator;->getLineNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    invoke-interface {v2}, Lorg/xml/sax/Locator;->getColumnNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_42
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->verifyText()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->isAcceptState(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_70

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    if-nez v0, :cond_70

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {v4, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->isAcceptState(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    new-array v4, v3, [Ljava/lang/Object;

    aput-object p3, v4, v2

    const-string v5, "Verifier.Error.UncompletedContent"

    invoke-static {v5, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$IncompleteContentModel;

    invoke-direct {v5, p3, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$IncompleteContentModel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    :cond_70
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget-object v5, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->acceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iput-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget v5, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->stringCareLevel:I

    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stringCareLevel:I

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    iget v4, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->panicLevel:I

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->previous:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iput-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {v4, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result v4

    if-nez v4, :cond_ac

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {v4}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {v5, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->stepForward(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p3, v0, v2

    const-string v2, "Verifier.Error.UnexpectedElement"

    invoke-static {v2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v4, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    goto :goto_b5

    :cond_ac
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    sub-int/2addr v0, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    :goto_b5
    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public feedAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p2, :cond_4

    const-string p2, ""

    :cond_4
    move-object v1, p2

    if-eqz p3, :cond_10

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_e

    goto :goto_10

    :cond_e
    move-object v2, p3

    goto :goto_11

    :cond_10
    :goto_10
    move-object v2, p4

    :goto_11
    if-eqz p4, :cond_1c

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_1a

    goto :goto_1c

    :cond_1a
    move-object v3, p4

    goto :goto_1d

    :cond_1c
    :goto_1c
    move-object v3, v2

    :goto_1d
    const-string p2, "xmlns:"

    invoke-virtual {v3, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_2e

    const-string p2, "xmlns"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_30

    :cond_2e
    move-object p1, p0

    goto :goto_84

    :cond_30
    sget-boolean p2, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p2, :cond_3f

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p4, "-- processing attribute: @"

    invoke-virtual {p4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3f
    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->attributeType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    const/4 p2, 0x0

    iput-object p2, v7, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    const/4 v6, 0x0

    move-object v5, p0

    move-object v0, p1

    move-object v4, p5

    invoke-interface/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onAttribute2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result p1

    if-nez p1, :cond_7e

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_59

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "-- bad attribute: error recovery"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_59
    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {v6}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    const/4 v7, 0x0

    move-object v5, p0

    invoke-interface/range {v0 .. v7}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onAttribute2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-object p1, v5

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object v3, p2, p3

    const-string p3, "Verifier.Error.UnexpectedAttribute"

    invoke-static {p3, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadAttribute;

    move-object v5, v4

    move-object v4, v2

    move-object v2, v3

    move-object v3, v1

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadAttribute;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v6, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    goto :goto_7f

    :cond_7e
    move-object p1, p0

    :goto_7f
    iget-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->attributeType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    return-object p2

    :goto_84
    new-array p2, p3, [Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    return-object p2
.end method

.method public getCurrentElementType()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->getOwnerType()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getErrorHandler()Lorg/xml/sax/ErrorHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-object v0
.end method

.method public getLastCharacterType()[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    return-object v0
.end method

.method public ignorableWhitespace([CII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stringCareLevel:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_c

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    :cond_c
    return-void
.end method

.method public init()V
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->init()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->hadError:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->isFinished:Z

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->duplicateIds:Ljava/util/Set;

    if-eqz v0, :cond_19

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    :cond_19
    return-void
.end method

.method public final isValid()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->hadError:Z

    if-nez v0, :cond_a

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->isFinished:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public onDuplicateId(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->duplicateIds:Ljava/util/Set;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->duplicateIds:Ljava/util/Set;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->duplicateIds:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p1, :cond_7

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    move-result-object p1

    return-object p1

    :cond_7
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;->str:Ljava/lang/String;

    if-nez p1, :cond_10

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    move-result-object p1

    return-object p1

    :cond_10
    invoke-virtual {p0, p1, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    move-result-object p1

    return-object p1
.end method

.method public onError(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    invoke-direct {v0, v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;-><init>(Lorg/xml/sax/Locator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->hadError:Z

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->errorHandler:Lorg/xml/sax/ErrorHandler;

    if-eqz p1, :cond_15

    iget p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    if-nez p2, :cond_15

    invoke-interface {p1, v0}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    :cond_15
    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->initialPanicLevel:I

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    return-object v0
.end method

.method public onNextAcceptorReady(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public final setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-void
.end method

.method public final setPanicMode(Z)V
    .registers 2

    if-eqz p1, :cond_4

    const/4 p1, 0x3

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->initialPanicLevel:I

    return-void
.end method

.method public startDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->init()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->docDecl:Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;->createAcceptor()Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p1, :cond_4

    const-string p1, ""

    :cond_4
    move-object v1, p1

    if-eqz p2, :cond_10

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_e

    goto :goto_10

    :cond_e
    move-object v2, p2

    goto :goto_11

    :cond_10
    :goto_10
    move-object v2, p3

    :goto_11
    if-eqz p3, :cond_1c

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_1a

    goto :goto_1c

    :cond_1a
    move-object v3, p3

    goto :goto_1d

    :cond_1c
    :goto_1c
    move-object v3, v2

    :goto_1d
    invoke-super {p0, v1, v2, v3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_4c

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "\n-- startElement("

    const-string p3, ")"

    invoke-static {p2, v3, p3}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    invoke-interface {p3}, Lorg/xml/sax/Locator;->getLineNumber()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->locator:Lorg/xml/sax/Locator;

    invoke-interface {p3}, Lorg/xml/sax/Locator;->getColumnNumber()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_4c
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->verifyText()V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stringCareLevel:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    invoke-direct {p1, p2, p3, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;II)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-object v5, p0

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->reinit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V

    move-object p1, v4

    move-object v4, v5

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object p3, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const/4 p4, 0x0

    invoke-interface {p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p2

    iget p3, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    const/4 v0, 0x1

    sub-int/2addr p3, v0

    const/4 v1, 0x0

    invoke-static {p3, v1}, Ljava/lang/Math;->max(II)I

    move-result p3

    iput p3, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    if-nez p2, :cond_bf

    sget-boolean p2, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p2, :cond_88

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p3, "-- no children accepted: error recovery"

    invoke-virtual {p2, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_88
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {p2}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    iget-object p3, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object v2, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-interface {p3, v2, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->createChildAcceptor(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    move-result-object p3

    new-array v2, v0, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v5, "Verifier.Error.UnexpectedStartTag"

    invoke-static {v5, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadTagName;

    iget-object v6, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-direct {v5, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadTagName;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    invoke-virtual {p0, p2, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    move-result-object p2

    if-nez p3, :cond_bd

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_b7

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p3, "-- unable to recover"

    invoke-virtual {p1, p3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_b7
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;-><init>(Lorg/xml/sax/SAXParseException;)V

    throw p1

    :cond_bd
    move-object v5, p3

    goto :goto_c0

    :cond_bf
    move-object v5, p2

    :goto_c0
    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-virtual {p0, p2, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onNextAcceptorReady(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;)V

    invoke-interface {p1}, Lorg/xml/sax/Attributes;->getLength()I

    move-result p2

    const/4 p3, 0x0

    :goto_ca
    if-ge p3, p2, :cond_e2

    invoke-interface {p1, p3}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1, p3}, Lorg/xml/sax/Attributes;->getLocalName(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p1, p3}, Lorg/xml/sax/Attributes;->getQName(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1, p3}, Lorg/xml/sax/Attributes;->getValue(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {v4 .. v9}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->feedAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    add-int/lit8 p3, p3, 0x1

    goto :goto_ca

    :cond_e2
    iget-object p1, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-interface {v5, p1, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onEndAttributes(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    move-result p1

    if-nez p1, :cond_113

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_f5

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "-- required attributes missing: error recovery"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_f5
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    iget-object p2, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-interface {v5, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onEndAttributes(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;)Z

    new-array p2, v0, [Ljava/lang/Object;

    aput-object v3, p2, v1

    const-string p3, "Verifier.Error.MissingAttribute"

    invoke-static {p3, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$MissingAttribute;

    iget-object p4, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->sti:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-direct {p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$MissingAttribute;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    :cond_113
    iget-object p1, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stack:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iget p2, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->panicLevel:I

    iput p2, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->panicLevel:I

    invoke-interface {v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->getStringCareLevel()I

    move-result p1

    iput p1, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stringCareLevel:I

    if-ne p1, v0, :cond_12b

    iget-object p1, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    new-array p2, v0, [Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    sget-object p3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    aput-object p3, p2, v1

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    :cond_12b
    iput-object v5, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    return-void
.end method

.method public verifyText()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->stringCareLevel:I

    const-string v2, "Verifier.Error.UnexpectedText"

    if-eqz v0, :cond_54

    const/4 v3, 0x1

    if-eq v0, v3, :cond_45

    const/4 v3, 0x2

    if-ne v0, v3, :cond_3f

    new-instance v0, Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-direct {v0, v3}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    invoke-interface {v3, v0, p0, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    move-result v3

    if-nez v3, :cond_85

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;

    invoke-direct {v3}, Lcom/ctc/wstx/shaded/msv_core/util/StringRef;-><init>()V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->characterType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iput-object v1, v4, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->current:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    invoke-interface {v5, v0, p0, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->onText2(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Z

    invoke-static {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;-><init>(Ljava/lang/StringBuffer;)V

    invoke-virtual {p0, v3, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    goto :goto_85

    :cond_3f
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0

    :cond_45
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-nez v0, :cond_4e

    goto :goto_94

    :cond_4e
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0

    :cond_54
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    const/4 v3, 0x0

    :goto_5b
    if-ge v3, v0, :cond_85

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_82

    const/16 v5, 0x9

    if-eq v4, v5, :cond_82

    const/16 v5, 0xd

    if-eq v4, v5, :cond_82

    const/16 v5, 0xa

    if-eq v4, v5, :cond_82

    invoke-static {v2, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-direct {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;-><init>(Ljava/lang/StringBuffer;)V

    invoke-virtual {p0, v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->onError(Lcom/ctc/wstx/shaded/msv_core/util/StringRef;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    goto :goto_85

    :cond_82
    add-int/lit8 v3, v3, 0x1

    goto :goto_5b

    :cond_85
    :goto_85
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-eqz v0, :cond_94

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->text:Ljava/lang/StringBuffer;

    :cond_94
    :goto_94
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.Verifier.Context (com.ctc.wstx.shaded.msv_core.verifier.Verifier$Context)
.class final Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Context"
.end annotation


# instance fields
.field final acceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

.field panicLevel:I

.field final previous:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

.field final stringCareLevel:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->previous:Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->acceptor:Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->stringCareLevel:I

    iput p4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier$Context;->panicLevel:I

    return-void
.end method

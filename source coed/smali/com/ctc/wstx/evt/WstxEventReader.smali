###### Class com.ctc.wstx.evt.WstxEventReader (com.ctc.wstx.evt.WstxEventReader)
.class public Lcom/ctc/wstx/evt/WstxEventReader;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/XMLEventReader2;
.implements Ljavax/xml/stream/XMLStreamConstants;


# static fields
.field protected static final ERR_GETELEMTEXT_NON_TEXT_EVENT:I = 0x2

.field protected static final ERR_GETELEMTEXT_NOT_START_ELEM:I = 0x1

.field protected static final ERR_NEXTTAG_NON_WS_TEXT:I = 0x3

.field protected static final ERR_NEXTTAG_WRONG_TYPE:I = 0x4

.field protected static final STATE_CONTENT:I = 0x3

.field protected static final STATE_END_OF_INPUT:I = 0x2

.field protected static final STATE_INITIAL:I = 0x1


# instance fields
.field protected final mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

.field protected final mCfgMultiDocMode:Z

.field protected mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

.field protected mPrePeekEvent:I

.field protected final mReader:Lorg/codehaus/stax2/XMLStreamReader2;

.field protected mState:I


# direct methods
.method public constructor <init>(Ljavax/xml/stream/util/XMLEventAllocator;Lorg/codehaus/stax2/XMLStreamReader2;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    const/4 v1, 0x7

    iput v1, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPrePeekEvent:I

    iput-object p1, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

    iput-object p2, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    instance-of p1, p2, Lcom/ctc/wstx/sr/StreamScanner;

    if-eqz p1, :cond_21

    check-cast p2, Lcom/ctc/wstx/sr/StreamScanner;

    invoke-virtual {p2}, Lcom/ctc/wstx/sr/StreamScanner;->getConfig()Lcom/ctc/wstx/api/ReaderConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->inputParsingModeDocuments()Z

    move-result p1

    if-eqz p1, :cond_21

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    iput-boolean v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mCfgMultiDocMode:Z

    return-void
.end method


# virtual methods
.method public _checkUnwrap(Ljava/lang/RuntimeException;)Ljavax/xml/stream/XMLStreamException;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    :goto_4
    if-eqz v0, :cond_12

    instance-of v1, v0, Ljavax/xml/stream/XMLStreamException;

    if-eqz v1, :cond_d

    check-cast v0, Ljavax/xml/stream/XMLStreamException;

    return-object v0

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    goto :goto_4

    :cond_12
    throw p1
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->close()V

    return-void
.end method

.method public createNextEvent(ZI)Ljavax/xml/stream/events/XMLEvent;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

    iget-object v1, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0, v1}, Ljavax/xml/stream/util/XMLEventAllocator;->allocate(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    if-eqz p1, :cond_14

    const/16 p1, 0x8

    if-ne p2, p1, :cond_14

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->updateStateEndDocument()V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_11} :catch_12

    return-object v0

    :catch_12
    move-exception p1

    goto :goto_15

    :cond_14
    return-object v0

    :goto_15
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/evt/WstxEventReader;->_checkUnwrap(Ljava/lang/RuntimeException;)Ljavax/xml/stream/XMLStreamException;

    move-result-object p1

    throw p1
.end method

.method public createStartDocumentEvent()Ljavax/xml/stream/events/XMLEvent;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mAllocator:Ljavax/xml/stream/util/XMLEventAllocator;

    iget-object v1, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0, v1}, Ljavax/xml/stream/util/XMLEventAllocator;->allocate(Ljavax/xml/stream/XMLStreamReader;)Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    return-object v0
.end method

.method public final findErrorDesc(II)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/evt/WstxEventReader;->getErrorDesc(II)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_7

    return-object p2

    :cond_7
    const/4 p2, 0x1

    if-eq p1, p2, :cond_25

    const/4 p2, 0x2

    if-eq p1, p2, :cond_22

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1f

    const/4 p2, 0x4

    if-eq p1, p2, :cond_1c

    const-string p2, "Internal error (unrecognized error type: "

    const-string v0, ")"

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1c
    const-string p1, "Should only encounter START_ELEMENT/END_ELEMENT, SPACE, or all-white-space CHARACTERS"

    return-object p1

    :cond_1f
    const-string p1, "Only all-whitespace CHARACTERS/CDATA (or SPACE) allowed for nextTag()"

    return-object p1

    :cond_22
    const-string p1, "Expected a text token"

    return-object p1

    :cond_25
    const-string p1, "Current state not START_ELEMENT when calling getElementText()"

    return-object p1
.end method

.method public getElementText()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getElementText()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    iget v2, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPrePeekEvent:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1a

    invoke-virtual {p0, v3, v2}, Lcom/ctc/wstx/evt/WstxEventReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;)V

    :cond_1a
    move-object v2, v1

    :goto_1b
    invoke-interface {v0}, Ljavax/xml/stream/events/XMLEvent;->isEndElement()Z

    move-result v3

    if-eqz v3, :cond_2e

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_28
    if-nez v2, :cond_2d

    const-string v0, ""

    return-object v0

    :cond_2d
    return-object v2

    :cond_2e
    invoke-interface {v0}, Ljavax/xml/stream/events/XMLEvent;->getEventType()I

    move-result v3

    const/4 v4, 0x5

    if-eq v3, v4, :cond_69

    const/4 v4, 0x3

    if-ne v3, v4, :cond_39

    goto :goto_69

    :cond_39
    invoke-interface {v0}, Ljavax/xml/stream/events/XMLEvent;->isCharacters()Z

    move-result v4

    if-nez v4, :cond_47

    const/4 v4, 0x2

    invoke-virtual {p0, v4, v3}, Lcom/ctc/wstx/evt/WstxEventReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;)V

    :cond_47
    invoke-interface {v0}, Ljavax/xml/stream/events/XMLEvent;->asCharacters()Ljavax/xml/stream/events/Characters;

    move-result-object v0

    invoke-interface {v0}, Ljavax/xml/stream/events/Characters;->getData()Ljava/lang/String;

    move-result-object v0

    if-nez v2, :cond_53

    move-object v2, v0

    goto :goto_69

    :cond_53
    if-nez v1, :cond_66

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_66
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_69
    :goto_69
    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->nextEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    goto :goto_1b
.end method

.method public getErrorDesc(II)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4c

    const/4 v0, 0x2

    if-eq p1, v0, :cond_39

    const/4 v0, 0x3

    if-eq p1, v0, :cond_26

    const/4 v0, 0x4

    if-eq p1, v0, :cond_e

    const/4 p1, 0x0

    return-object p1

    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Got "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", instead of START_ELEMENT, END_ELEMENT or SPACE"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_26
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Only all-whitespace CHARACTERS/CDATA (or SPACE) allowed for nextTag(), got "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_39
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Expected a text token, got "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_STATE_NOT_STELEM:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", got "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamReader;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getStreamReader()Ljavax/xml/stream/XMLStreamReader;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    return-object v0
.end method

.method public hasNext()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public hasNextEvent()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->getStreamReader()Ljavax/xml/stream/XMLStreamReader;

    move-result-object v0

    check-cast v0, Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/XMLStreamReader2;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public next()Ljava/lang/Object;
    .registers 2

    :try_start_0
    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->nextEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0
    :try_end_4
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->throwUnchecked(Ljavax/xml/stream/XMLStreamException;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public nextEvent()Ljavax/xml/stream/events/XMLEvent;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_a

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->throwEndOfInput()V

    goto :goto_14

    :cond_a
    if-ne v0, v2, :cond_14

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->createStartDocumentEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    return-object v0

    :cond_14
    :goto_14
    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    if-eqz v0, :cond_25

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    invoke-interface {v0}, Ljavax/xml/stream/events/XMLEvent;->isEndDocument()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->updateStateEndDocument()V

    :cond_24
    return-object v0

    :cond_25
    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v0

    invoke-virtual {p0, v2, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->createNextEvent(ZI)Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    return-object v0
.end method

.method public nextTag()Ljavax/xml/stream/events/XMLEvent;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    const/4 v1, 0x4

    const/16 v2, 0xc

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-eqz v0, :cond_2f

    iput-object v4, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    invoke-interface {v0}, Ljavax/xml/stream/events/XMLEvent;->getEventType()I

    move-result v5

    if-eq v5, v2, :cond_1e

    packed-switch v5, :pswitch_data_66

    invoke-virtual {p0, v1, v5}, Lcom/ctc/wstx/evt/WstxEventReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;)V

    goto :goto_36

    :pswitch_1c
    return-object v4

    :pswitch_1d
    return-object v0

    :cond_1e
    :pswitch_1e
    check-cast v0, Ljavax/xml/stream/events/Characters;

    invoke-interface {v0}, Ljavax/xml/stream/events/Characters;->isWhiteSpace()Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_36

    :cond_27
    invoke-virtual {p0, v3, v5}, Lcom/ctc/wstx/evt/WstxEventReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;)V

    goto :goto_36

    :cond_2f
    iget v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    const/4 v5, 0x1

    if-ne v0, v5, :cond_36

    iput v3, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    :cond_36
    :goto_36
    :pswitch_36
    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v0

    const/16 v5, 0x8

    if-eq v0, v5, :cond_64

    if-eq v0, v2, :cond_53

    packed-switch v0, :pswitch_data_7a

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;)V

    goto :goto_36

    :pswitch_4d
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->createNextEvent(ZI)Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    return-object v0

    :cond_53
    :pswitch_53
    iget-object v5, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v5}, Ljavax/xml/stream/XMLStreamReader;->isWhiteSpace()Z

    move-result v5

    if-eqz v5, :cond_5c

    goto :goto_36

    :cond_5c
    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;)V

    goto :goto_36

    :cond_64
    return-object v4

    nop

    :pswitch_data_66
    .packed-switch 0x1
        :pswitch_1d
        :pswitch_1d
        :pswitch_36
        :pswitch_1e
        :pswitch_36
        :pswitch_36
        :pswitch_36
        :pswitch_1c
    .end packed-switch

    :pswitch_data_7a
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_4d
        :pswitch_36
        :pswitch_53
        :pswitch_36
        :pswitch_36
    .end packed-switch
.end method

.method public peek()Ljavax/xml/stream/events/XMLEvent;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    if-nez v0, :cond_30

    iget v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    const/4 v0, 0x0

    return-object v0

    :cond_b
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    const/4 v0, 0x7

    iput v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPrePeekEvent:I

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->createStartDocumentEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    goto :goto_30

    :cond_1b
    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getEventType()I

    move-result v0

    iput v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPrePeekEvent:I

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->createNextEvent(ZI)Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    :cond_30
    :goto_30
    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    return-object v0
.end method

.method public remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Can not remove events from XMLEventReader."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public reportProblem(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void
.end method

.method public reportProblem(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p2, :cond_8

    new-instance p2, Lcom/ctc/wstx/exc/WstxParsingException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_8
    new-instance v0, Lcom/ctc/wstx/exc/WstxParsingException;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->getStreamReader()Ljavax/xml/stream/XMLStreamReader;

    move-result-object v0

    check-cast v0, Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0, p1, p2}, Lorg/codehaus/stax2/XMLStreamReader2;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public throwEndOfInput()V
    .registers 2

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public throwUnchecked(Ljavax/xml/stream/XMLStreamException;)V
    .registers 5

    invoke-virtual {p1}, Ljavax/xml/stream/XMLStreamException;->getNestedException()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_b

    :cond_7
    invoke-virtual {p1}, Ljavax/xml/stream/XMLStreamException;->getNestedException()Ljava/lang/Throwable;

    move-result-object p1

    :goto_b
    instance-of v0, p1, Ljava/lang/RuntimeException;

    if-nez v0, :cond_3a

    instance-of v0, p1, Ljava/lang/Error;

    if-eqz v0, :cond_16

    check-cast p1, Ljava/lang/Error;

    throw p1

    :cond_16
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[was "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_3a
    check-cast p1, Ljava/lang/RuntimeException;

    throw p1
.end method

.method public updateStateEndDocument()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mCfgMultiDocMode:Z

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mReader:Lorg/codehaus/stax2/XMLStreamReader2;

    invoke-interface {v0}, Ljavax/xml/stream/XMLStreamReader;->next()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_21

    iput v1, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPrePeekEvent:I

    invoke-virtual {p0}, Lcom/ctc/wstx/evt/WstxEventReader;->createStartDocumentEvent()Ljavax/xml/stream/events/XMLEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mPeekedEvent:Ljavax/xml/stream/events/XMLEvent;

    const/4 v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    return-void

    :cond_21
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected token ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/ctc/wstx/cfg/ErrorConsts;->tokenTypeDesc(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") after END_DOCUMENT in multi-document mode, XMLStreamReader.hasNext() returning true"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/evt/WstxEventReader;->reportProblem(Ljava/lang/String;)V

    :cond_3b
    const/4 v0, 0x2

    iput v0, p0, Lcom/ctc/wstx/evt/WstxEventReader;->mState:I

    return-void
.end method

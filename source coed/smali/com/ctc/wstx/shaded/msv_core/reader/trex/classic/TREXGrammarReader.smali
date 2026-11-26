###### Class com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader (com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeResolver;


# static fields
.field public static final TREXNamespace:Ljava/lang/String; = "http://www.thaiopensource.com/trex"


# instance fields
.field protected currentGrammarURI:Ljava/lang/String;

.field private issueObsoletedXMLSchemaNamespace:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V
    .registers 4

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->createParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-direct {p0, p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;-><init>()V

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 11

    new-instance v5, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootState;

    invoke-direct {v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootState;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v3, p4

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    const/4 p1, 0x0

    iput-boolean p1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->issueObsoletedXMLSchemaNamespace:Z

    return-void
.end method

.method private mapNamespace(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "http://www.w3.org/2000/10/XMLSchema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "http://www.w3.org/2000/10/XMLSchema-datatypes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_12

    :cond_11
    return-object p1

    :cond_12
    :goto_12
    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->issueObsoletedXMLSchemaNamespace:Z

    if-nez v0, :cond_1b

    const-string v0, "TREXGrammarReader.Warning.ObsoletedXMLSchemaNamespace"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->issueObsoletedXMLSchemaNamespace:Z

    const-string p1, "http://www.w3.org/2001/XMLSchema-datatypes"

    return-object p1
.end method

.method public static parse(Ljava/lang/String;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-direct {v0, p2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-direct {v0, p2, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "concur"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;->concur(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_13
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "anyString"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;->anyString(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_26
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "string"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;->string(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_39
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "data"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;->data(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_4c
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "include"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;->includePattern(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_5f
    const-string v0, "http://www.thaiopensource.com/trex"

    const-string v1, "role"

    invoke-virtual {p2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "datatype"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0

    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->mapNamespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->dataTypes:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;

    move-result-object p1

    if-nez p1, :cond_9b

    const-string p1, "TREXGrammarReader.UnknownDataTypeVocabulary"

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->dataTypes:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$UndefinedDataTypeVocabulary;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$UndefinedDataTypeVocabulary;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$1;)V

    invoke-virtual {p1, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->put(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    return-object p1

    :cond_9b
    invoke-interface {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;->createTopLevelReaderState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_a0
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-object v0
.end method

.method public getStateFactory()Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;

    return-object v0
.end method

.method public isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->currentGrammarURI:Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "http://www.thaiopensource.com/trex"

    const/4 v3, 0x1

    if-nez v0, :cond_21

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->currentGrammarURI:Ljava/lang/String;

    return v3

    :cond_13
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->currentGrammarURI:Ljava/lang/String;

    return v3

    :cond_20
    return v1

    :cond_21
    iget-object v4, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    return v3

    :cond_2a
    const-string v0, "role"

    invoke-virtual {p1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->containsAttribute(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_33

    return v3

    :cond_33
    return v1
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-string v0, "com.ctc.wstx.shaded.msv_core.reader.trex.classic.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_f

    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_f
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resolveDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 6

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    const-string v0, "TREXGrammarReader.UndeclaredPrefix"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1

    :cond_e
    const/4 v1, 0x0

    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->mapNamespace(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->dataTypes:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;

    invoke-virtual {v3, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;

    move-result-object v2

    if-nez v2, :cond_38

    const-string p1, "TREXGrammarReader.UnknownDataTypeVocabulary"

    aget-object v2, v0, v1

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->dataTypes:Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;

    aget-object v0, v0, v1

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$UndefinedDataTypeVocabulary;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$UndefinedDataTypeVocabulary;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$1;)V

    invoke-virtual {p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->put(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;)V

    goto :goto_45

    :cond_38
    const/4 v1, 0x1

    :try_start_39
    aget-object v0, v0, v1

    invoke-interface {v2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;->getType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1
    :try_end_3f
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_39 .. :try_end_3f} :catch_40

    return-object p1

    :catch_40
    const-string v0, "GrammarReader.UndefinedDataType"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_45
    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1
.end method

.method public resolveXSDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader;->resolveDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDatatypeExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-object v0
.end method

.method public wrapUp()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/RunAwayExpressionChecker;->check(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXSequencedStringChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;Z)V

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    :cond_18
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader$1)
.class synthetic Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader.StateFactory (com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader$StateFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StateFactory"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public anyString(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1
.end method

.method public concur(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/ConcurState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/ConcurState;-><init>()V

    return-object p1
.end method

.method public data(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/DataState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/DataState;-><init>()V

    return-object p1
.end method

.method public define(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/DefineState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/DefineState;-><init>()V

    return-object p1
.end method

.method public includePattern(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;-><init>()V

    return-object p1
.end method

.method public string(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/StringState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/StringState;-><init>()V

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader.UndefinedDataTypeVocabulary (com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader$UndefinedDataTypeVocabulary)
.class Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$UndefinedDataTypeVocabulary;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UndefinedDataTypeVocabulary"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$UndefinedDataTypeVocabulary;-><init>()V

    return-void
.end method


# virtual methods
.method public createTopLevelReaderState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    return-object p1
.end method

.method public getType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1
.end method

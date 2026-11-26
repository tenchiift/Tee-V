###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.RELAXNGCompReader (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.RELAXNGCompReader)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;


# static fields
.field public static final AnnotationNamespace:Ljava/lang/String; = "http://relaxng.org/ns/compatibility/annotations/1.0"

.field public static final CERR_ANN_CHILD_ELEMENT:Ljava/lang/String; = "RELAXNGReader.Compatibility.Annotation.ChildElement"

.field public static final CERR_ANN_INVALID_ATTRIBUTE:Ljava/lang/String; = "RELAXNGReader.Compatibility.Annotation.InvalidAttribute"

.field public static final CERR_ANN_MISPLACED:Ljava/lang/String; = "RELAXNGReader.Compatibility.Annotation.Misplaced"


# instance fields
.field private final defaultedAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private inAnnotation:Z

.field private final lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V
    .registers 4

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->createParserFactory()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;-><init>()V

    invoke-direct {p0, p1, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader$StateFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader$StateFactory;-><init>()V

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->defaultedAttributes:Ljava/util/Map;

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->inAnnotation:Z

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    return-void
.end method

.method public static parse(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0

    return-object p0
.end method

.method public static parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->parse(Lorg/xml/sax/InputSource;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->getResult()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final addDefaultValue(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->defaultedAttributes:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_c

    return-void

    :cond_c
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->inAnnotation:Z

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p3}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->pop()Ljava/lang/Object;

    const-string p3, "http://relaxng.org/ns/structure/1.0"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->pop()Ljava/lang/Object;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    :cond_1d
    return-void
.end method

.method public getGrammar()Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-object v0
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-string v0, "com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.Messages"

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
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    iget-boolean p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->inAnnotation:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p3, :cond_1d

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p3

    new-array v3, v0, [Lorg/xml/sax/Locator;

    aput-object p3, v3, v2

    const-string p3, "RELAXNGReader.Compatibility.Annotation.ChildElement"

    invoke-virtual {p0, p3, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    check-cast p3, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iput-boolean v2, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isAnnotationCompatible:Z

    :cond_1d
    const-string p3, "http://relaxng.org/ns/compatibility/annotations/1.0"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c6

    const-string p1, "annotation"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c6

    const/4 p1, 0x0

    :goto_2e
    invoke-interface {p4}, Lorg/xml/sax/Attributes;->getLength()I

    move-result p2

    if-ge p1, p2, :cond_6d

    invoke-interface {p4, p1}, Lorg/xml/sax/Attributes;->getURI(I)Ljava/lang/String;

    move-result-object p2

    const-string v3, ""

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_52

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_52

    const-string v3, "http://relaxng.org/ns/structure/1.0"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4f

    goto :goto_52

    :cond_4f
    add-int/lit8 p1, p1, 0x1

    goto :goto_2e

    :cond_52
    :goto_52
    invoke-interface {p4, p1}, Lorg/xml/sax/Attributes;->getQName(I)Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p1

    new-array p3, v0, [Lorg/xml/sax/Locator;

    aput-object p1, p3, v2

    const-string p1, "RELAXNGReader.Compatibility.Annotation.InvalidAttribute"

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iput-boolean v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isAnnotationCompatible:Z

    :cond_6d
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->size()I

    move-result p1

    if-eqz p1, :cond_c4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->top()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_c4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->top()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "value"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->top()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "param"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->top()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "name"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->top()Ljava/lang/Object;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p1

    new-array p3, v0, [Lorg/xml/sax/Locator;

    aput-object p1, p3, v2

    const-string p1, "RELAXNGReader.Compatibility.Annotation.Misplaced"

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;[Ljava/lang/Object;[Lorg/xml/sax/Locator;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    iput-boolean v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isAnnotationCompatible:Z

    :cond_c4
    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->inAnnotation:Z

    :cond_c6
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->lastRNGElement:Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    return-void
.end method

.method public wrapUp()V
    .registers 3

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->wrapUp()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->controller:Lcom/ctc/wstx/shaded/msv_core/reader/Controller;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/Controller;->hadError()Z

    move-result v0

    if-nez v0, :cond_1d

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->defaultedAttributes:Ljava/util/Map;

    invoke-direct {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;Ljava/util/Map;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/DefAttCompatibilityChecker;->test()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/IDCompatibilityChecker;->test()V

    :cond_1d
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.RELAXNGCompReader.StateFactory (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.RELAXNGCompReader$StateFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader$StateFactory;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StateFactory"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$StateFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public attribute(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompAttributeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompAttributeState;-><init>()V

    return-object p1
.end method

.method public createGrammar(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;

    invoke-direct {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V

    return-object v0
.end method

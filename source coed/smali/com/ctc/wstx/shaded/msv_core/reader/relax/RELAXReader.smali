###### Class com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader (com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;
.super Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;


# static fields
.field public static final ERR_ILLEGAL_OCCURS:Ljava/lang/String; = "RELAXReader.IllegalOccurs"

.field public static final ERR_MISPLACED_OCCURS:Ljava/lang/String; = "RELAXReader.MisplacedOccurs"

.field public static final RELAXCoreNamespace:Ljava/lang/String; = "http://www.xml.gr.jp/xmlns/relaxCore"


# instance fields
.field public final sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    .registers 6

    invoke-direct {p0, p1, p2, p4, p5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;Ljavax/xml/parsers/SAXParserFactory;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    return-void
.end method


# virtual methods
.method public canHaveOccurs(Lcom/ctc/wstx/shaded/msv_core/reader/State;)Z
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;

    if-nez v0, :cond_17

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/ElementRefState;

    if-nez v0, :cond_17

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRefState;

    if-nez v0, :cond_17

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;

    if-nez v0, :cond_17

    instance-of p1, p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InlineElementState;

    if-eqz p1, :cond_15

    goto :goto_17

    :cond_15
    const/4 p1, 0x0

    return p1

    :cond_17
    :goto_17
    const/4 p1, 0x1

    return p1
.end method

.method public createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 5

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "ref"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;->refLabel(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_11
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "hedgeRef"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;->hedgeRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "choice"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;->choice(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_33
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "none"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;->none(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_44
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "empty"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;->empty(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_55
    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "sequence"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;->sequence(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1

    :cond_66
    const/4 p1, 0x0

    return-object p1
.end method

.method public createFacetState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;
    .registers 6

    const-string v0, "http://www.xml.gr.jp/xmlns/relaxCore"

    iget-object v1, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    :cond_c
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;->facetNames:Ljava/util/Set;

    iget-object v2, p2, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;->facets(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;

    move-result-object p1

    return-object p1

    :cond_1d
    return-object v1
.end method

.method public getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-object v0
.end method

.method public interceptExpression(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object v0

    const-string v1, "occurs"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader;->canHaveOccurs(Lcom/ctc/wstx/shaded/msv_core/reader/State;)Z

    move-result v1

    if-eqz v1, :cond_45

    if-eqz v0, :cond_52

    const-string p1, "?"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOptional(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_21
    const-string p1, "+"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_30
    const-string p1, "*"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_3f
    const-string p1, "RELAXReader.IllegalOccurs"

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p2

    :cond_45
    if-eqz v0, :cond_52

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    move-result-object p1

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "RELAXReader.MisplacedOccurs"

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_52
    return-object p2
.end method

.method public localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-string v0, "com.ctc.wstx.shaded.msv_core.reader.relax.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_15

    :catch_b
    const-string v0, "com.ctc.wstx.shaded.msv_core.reader.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_15
    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract resolveElementRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
.end method

.method public abstract resolveHedgeRef(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader.StateFactory (com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader$StateFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/RELAXReader$StateFactory;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StateFactory"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public choice(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/ChoiceState;-><init>()V

    return-object p1
.end method

.method public empty(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1
.end method

.method public facets(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/FacetState;-><init>()V

    return-object p1
.end method

.method public hedgeRef(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRefState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/HedgeRefState;-><init>()V

    return-object p1
.end method

.method public none(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object p1
.end method

.method public refLabel(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/ElementRefState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/ElementRefState;-><init>()V

    return-object p1
.end method

.method public sequence(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;-><init>()V

    return-object p1
.end method

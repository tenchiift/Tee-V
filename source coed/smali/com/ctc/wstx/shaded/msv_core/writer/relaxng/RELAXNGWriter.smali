###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter (com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter)
.class public Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/writer/GrammarWriter;
.implements Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;


# instance fields
.field protected defaultNs:Ljava/lang/String;

.field protected exp2name:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

.field protected nameClassWriter:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

.field protected patternWriter:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;

.field protected writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;

    invoke-direct {v0, p0, p0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->patternWriter:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->cleanName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private cleanName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "[():#/]"

    const-string v1, "_"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public createNameClassWriter()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/NameClassWriter;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;)V

    return-object v0
.end method

.method public getTargetNamespace()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->defaultNs:Ljava/lang/String;

    return-object v0
.end method

.method public getWriter()Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    return-object v0
.end method

.method public setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->setDocumentHandler(Lorg/xml/sax/DocumentHandler;)V

    return-void
.end method

.method public sniffDefaultNs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;)V

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public write(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;->getTopLevel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->sniffDefaultNs(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->write(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;Ljava/lang/String;)V

    return-void
.end method

.method public write(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;Ljava/lang/String;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "define"

    const-string v1, "start"

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->defaultNs:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;->getTopLevel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v3

    new-instance v4, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;

    invoke-direct {v4, p0, p2, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;Ljava/util/Set;Ljava/util/Set;)V

    invoke-virtual {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_28
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    instance-of v5, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    if-eqz v5, :cond_a2

    move-object v5, v4

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    if-nez v6, :cond_66

    :goto_3f
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "anonymous"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_56

    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    :cond_56
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_66
    invoke-virtual {p2, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9c

    const/4 v6, 0x2

    :goto_6d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_87

    add-int/lit8 v6, v6, 0x1

    goto :goto_6d

    :cond_87
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_9c
    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-virtual {p2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_a2
    instance-of v5, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    if-eqz v5, :cond_ea

    move-object v5, v4

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v5

    instance-of v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v6, :cond_c2

    check-cast v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v6, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-virtual {p2, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c2

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    invoke-virtual {p2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_28

    :cond_c2
    :goto_c2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "element"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d9

    add-int/lit8 v3, v3, 0x1

    goto :goto_c2

    :cond_d9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_28

    :cond_ea
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_f0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->exp2name:Ljava/util/Map;

    invoke-virtual {p2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_ff
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_117

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->exp2name:Ljava/util/Map;

    invoke-interface {v5, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ff

    :cond_117
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->createNameClassWriter()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    move-result-object p2

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->nameClassWriter:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    :try_start_11d
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->getDocumentHandler()Lorg/xml/sax/DocumentHandler;

    move-result-object p2

    new-instance v2, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-direct {v2}, Lorg/xml/sax/helpers/LocatorImpl;-><init>()V

    invoke-interface {p2, v2}, Lorg/xml/sax/DocumentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    invoke-interface {p2}, Lorg/xml/sax/DocumentHandler;->startDocument()V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->defaultNs:Ljava/lang/String;
    :try_end_130
    .catch Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException; {:try_start_11d .. :try_end_130} :catch_148

    const-string v2, "grammar"

    if-eqz v4, :cond_14b

    :try_start_134
    iget-object v9, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v3, "ns"

    const-string v5, "xmlns"

    const-string v6, "http://relaxng.org/ns/structure/1.0"

    const-string v7, "datatypeLibrary"

    const-string v8, "http://www.w3.org/2001/XMLSchema-datatypes"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_15c

    :catch_148
    move-exception v0

    move-object p1, v0

    goto :goto_1b4

    :cond_14b
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v4, "xmlns"

    const-string v5, "http://relaxng.org/ns/structure/1.0"

    const-string v6, "datatypeLibrary"

    const-string v7, "http://www.w3.org/2001/XMLSchema-datatypes"

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    :goto_15c
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;->getTopLevel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writeIsland(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->exp2name:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_177
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1ab

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->exp2name:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    instance-of v4, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    if-eqz v4, :cond_193

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    :cond_193
    invoke-direct {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->cleanName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v5, "name"

    filled-new-array {v5, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writeIsland(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    goto :goto_177

    :cond_1ab
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    invoke-interface {p2}, Lorg/xml/sax/DocumentHandler;->endDocument()V
    :try_end_1b3
    .catch Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException; {:try_start_134 .. :try_end_1b3} :catch_148

    return-void

    :goto_1b4
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;->e:Lorg/xml/sax/SAXException;

    throw p1
.end method

.method public writeIsland(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->patternWriter:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->writeElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-void

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->patternWriter:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-void
.end method

.method public writeNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V
    .registers 14

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/PossibleNamesCollector;->calc(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ctc/wstx/shaded/msv_core/util/StringPair;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_17
    array-length v4, v0

    if-ge v3, v4, :cond_24

    aget-object v4, v0, v3

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_24
    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    const/4 v3, 0x0

    move-object v5, v3

    const/4 v4, 0x0

    :goto_33
    array-length v6, v1

    const-string v7, "\u0000"

    if-ge v4, v6, :cond_ad

    aget-object v6, v1, v4

    if-ne v6, v7, :cond_3e

    goto/16 :goto_aa

    :cond_3e
    move-object v8, v3

    const/4 v6, 0x0

    :goto_40
    array-length v9, v0

    if-ge v6, v9, :cond_7d

    aget-object v9, v0, v6

    iget-object v9, v9, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->namespaceURI:Ljava/lang/String;

    aget-object v10, v1, v4

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_50

    goto :goto_7a

    :cond_50
    aget-object v9, v0, v6

    iget-object v10, v9, Lcom/ctc/wstx/shaded/msv_core/util/StringPair;->localName:Ljava/lang/String;

    if-ne v10, v7, :cond_57

    goto :goto_7a

    :cond_57
    invoke-virtual {p1, v9}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)Z

    move-result v9

    aget-object v10, v1, v4

    invoke-virtual {p1, v10, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-eq v9, v10, :cond_7a

    if-nez v8, :cond_6d

    new-instance v8, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    aget-object v9, v0, v6

    invoke-direct {v8, v9}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    goto :goto_7a

    :cond_6d
    new-instance v9, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    new-instance v10, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    aget-object v11, v0, v6

    invoke-direct {v10, v11}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StringPair;)V

    invoke-direct {v9, v8, v10}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v8, v9

    :cond_7a
    :goto_7a
    add-int/lit8 v6, v6, 0x1

    goto :goto_40

    :cond_7d
    aget-object v6, v1, v4

    invoke-virtual {p1, v6, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    invoke-virtual {p1, v7, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eq v6, v7, :cond_a0

    if-nez v8, :cond_93

    new-instance v8, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    aget-object v6, v1, v4

    invoke-direct {v8, v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    goto :goto_a0

    :cond_93
    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;

    new-instance v7, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    aget-object v9, v1, v4

    invoke-direct {v7, v9}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v7, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v8, v6

    :cond_a0
    :goto_a0
    if-nez v5, :cond_a4

    move-object v5, v8

    goto :goto_aa

    :cond_a4
    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;

    invoke-direct {v6, v5, v8}, Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v5, v6

    :goto_aa
    add-int/lit8 v4, v4, 0x1

    goto :goto_33

    :cond_ad
    invoke-virtual {p1, v7, v7}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c1

    if-nez v5, :cond_b8

    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    goto :goto_d2

    :cond_b8
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-direct {p1, v0, v5}, Lcom/ctc/wstx/shaded/msv_core/grammar/DifferenceNameClass;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    move-object v5, p1

    goto :goto_d2

    :cond_c1
    if-nez v5, :cond_d2

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v0, "anyName"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v0, "notAllowed"

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;)V

    return-void

    :cond_d2
    :goto_d2
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->nameClassWriter:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;

    invoke-virtual {v5, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter$1)
.class Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

.field final synthetic val$heads:Ljava/util/Set;

.field final synthetic val$nodes:Ljava/util/Set;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$nodes:Ljava/util/Set;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$heads:Ljava/util/Set;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;-><init>()V

    return-void
.end method


# virtual methods
.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$nodes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$heads:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$nodes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$nodes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$heads:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_e
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$1;->val$nodes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/ExpressionWalker;->onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter$2)
.class Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnyString()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;->sniff(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_f

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_f
    return-object v0
.end method

.method public onChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/ChoiceExp;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;->onBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onConcur(Lcom/ctc/wstx/shaded/msv_core/grammar/ConcurExp;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;->onBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onData(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;->sniff(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onEpsilon()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public onInterleave(Lcom/ctc/wstx/shaded/msv_core/grammar/InterleaveExp;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;->onBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onList(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/MixedExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onNullSet()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public onOneOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/OneOrMoreExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/SequenceExp;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$2;->onBinExp(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public onValue(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public sniff(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Ljava/lang/String;
    .registers 3

    instance-of v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    if-eqz v0, :cond_9

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    return-object p1

    :cond_9
    const/4 p1, 0x0

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter.SmartPatternWriter (com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter$SmartPatternWriter)
.class Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;
.super Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SmartPatternWriter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;)V

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const-string v2, "attribute"

    if-eqz v1, :cond_26

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    const-string v3, "name"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_32

    :cond_26
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->context:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-interface {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/Context;->writeNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    :goto_32
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->anyString:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq p1, v0, :cond_3b

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    :cond_3b
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->exp2name:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_20

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    invoke-static {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->access$000(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "ref"

    invoke-virtual {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;[Ljava/lang/String;)V

    return-void

    :cond_20
    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->writeElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-void
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)V
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->exp2name:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_20

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    invoke-static {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->access$000(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "ref"

    invoke-virtual {p1, v1, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->element(Ljava/lang/String;[Ljava/lang/String;)V

    return-void

    :cond_20
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorVoid;)V

    return-void
.end method

.method public simplify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter$1;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    invoke-interface {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;->getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public writeElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 6

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v0

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const-string v2, "element"

    if-eqz v1, :cond_26

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->namespaceURI:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->defaultNs:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    const-string v3, "name"

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->localName:Ljava/lang/String;

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_34

    :cond_26
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {v0, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->start(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->writeNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    :goto_34
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->simplify(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->visitUnary(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/PatternWriter;->writer:Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/shaded/msv_core/writer/XMLWriter;->end(Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter.SmartPatternWriter.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter$SmartPatternWriter$1)
.class Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter$1;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionCloner;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 3

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter$1;->this$1:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;

    invoke-direct {p0, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionCloner;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    return-void
.end method


# virtual methods
.method public onAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    return-object p1
.end method

.method public onElement(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    return-object p1
.end method

.method public onOther(Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public onRef(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter$1;->this$1:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter$SmartPatternWriter;->this$0:Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/writer/relaxng/RELAXNGWriter;->exp2name:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-object p1

    :cond_d
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionVisitorExpression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

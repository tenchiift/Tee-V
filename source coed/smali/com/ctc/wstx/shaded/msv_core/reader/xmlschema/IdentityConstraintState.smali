###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.IdentityConstraintState (com.ctc.wstx.shaded.msv_core.reader.xmlschema.IdentityConstraintState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# instance fields
.field protected final fields:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;",
            ">;"
        }
    .end annotation
.end field

.field protected selector:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->fields:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "selector"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "xpath"

    if-eqz v0, :cond_2b

    invoke-virtual {p1, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->parseSelector(Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->selector:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    goto :goto_25

    :cond_1b
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p1, v2, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x0

    new-array p1, p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->selector:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    :goto_25
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;-><init>()V

    return-object p1

    :cond_2b
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "field"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-virtual {p1, v3}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_45

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->fields:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->parseField(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_4a

    :cond_45
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p1, v2, v1, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_4a
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;-><init>()V

    return-object p1

    :cond_50
    const/4 p1, 0x0

    return-object p1
.end method

.method public createIdentityConstraint()V
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    move-object v3, v0

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "GrammarReader.MissingAttribute"

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-virtual {v3, v2, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_19
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->fields:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v4

    new-array v4, v4, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    invoke-virtual {v1, v4}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v5, "key"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_41

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyConstraint;

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->selector:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-direct {v2, v4, v0, v5, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyConstraint;-><init>(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;)V

    :goto_3e
    move-object v6, v2

    move-object v2, p0

    goto :goto_98

    :cond_41
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v5, "unique"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_59

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/UniqueConstraint;

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->selector:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-direct {v2, v4, v0, v5, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/UniqueConstraint;-><init>(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;)V

    goto :goto_3e

    :cond_59
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v5, "keyref"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cd

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v5, "refer"

    invoke-virtual {v4, v5}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_77

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-virtual {v3, v2, v0, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_77
    move-object v5, v4

    invoke-virtual {v3, v5}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_84

    const-string v0, "XMLSchemaReader.UndeclaredPrefix"

    invoke-virtual {v3, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_84
    new-instance v6, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    iget-object v2, v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->targetNamespace:Ljava/lang/String;

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->selector:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-direct {v6, v2, v0, v7, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;-><init>(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;)V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;[Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;)V

    invoke-virtual {v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->addBackPatchJob(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;)V

    :goto_98
    iget-object v1, v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->identityConstraints:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    move-result-object v1

    if-eqz v1, :cond_bb

    iget-object v1, v2, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    invoke-virtual {v3, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Lorg/xml/sax/Locator;

    const/4 v7, 0x0

    aput-object v1, v5, v7

    const/4 v1, 0x1

    aput-object v4, v5, v1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v7

    const-string v0, "XMLSchemaReader.DuplicateIdentityConstraintDefinition"

    invoke-virtual {v3, v5, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c2

    :cond_bb
    iget-object v1, v3, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->currentSchema:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->identityConstraints:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;

    invoke-virtual {v1, v0, v6}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;->add(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;)V

    :goto_c2
    invoke-virtual {v3, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setDeclaredLocationOf(Ljava/lang/Object;)V

    iget-object v0, v2, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;

    invoke-virtual {v0, v6}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/ElementDeclState;->onIdentityConstraint(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;)V

    return-void

    :cond_cd
    move-object v2, p0

    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0
.end method

.method public endSelf()V
    .registers 1

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->createIdentityConstraint()V

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method

.method public parseField(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;
    .registers 7

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;-><init>()V

    new-instance v2, Ljava/util/StringTokenizer;

    const-string v3, "|"

    invoke-direct {v2, p1, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    invoke-virtual {v2}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_30

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {p0, p1, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->parsePath(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_11

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;-><init>()V

    return-object p1

    :cond_30
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result p1

    new-array p1, p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iput-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;->paths:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    return-object v1
.end method

.method public parsePath(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;Ljava/lang/String;Z)Z
    .registers 12

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    const-string v1, ".//"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_15

    iput-boolean v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->isAnyDescendant:Z

    const/4 v1, 0x3

    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_15
    new-instance v1, Ljava/util/StringTokenizer;

    const-string v3, "/"

    invoke-direct {v1, p2, v3}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    :goto_1f
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p2

    if-eqz p2, :cond_98

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p2

    const-string v3, "."

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    goto :goto_1f

    :cond_32
    const-string v3, "*"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_40

    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->ALL:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_40
    const/4 v4, 0x0

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x40

    if-ne v5, v6, :cond_57

    if-eqz p3, :cond_57

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v5

    if-nez v5, :cond_57

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    const/4 v5, 0x1

    goto :goto_58

    :cond_57
    const/4 v5, 0x0

    :goto_58
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v6, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->splitQName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_68

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string p3, "XMLSchemaReader.BadXPath"

    invoke-virtual {p1, p3, p2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return v4

    :cond_68
    if-eqz v5, :cond_76

    const/16 v7, 0x3a

    invoke-virtual {p2, v7}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-gez p2, :cond_76

    const-string p2, ""

    aput-object p2, v6, v4

    :cond_76
    aget-object p2, v6, v2

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_86

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    aget-object v3, v6, v4

    invoke-direct {p2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    goto :goto_8f

    :cond_86
    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    aget-object v3, v6, v4

    aget-object v4, v6, v2

    invoke-direct {p2, v3, v4}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_8f
    if-ne v5, v2, :cond_94

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->attributeStep:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    goto :goto_1f

    :cond_94
    invoke-virtual {v0, p2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_98
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result p2

    new-array p2, p2, [Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p2}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    iput-object p2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->steps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return v2
.end method

.method public parseSelector(Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;
    .registers 6

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    new-instance v1, Ljava/util/StringTokenizer;

    const-string v2, "|"

    invoke-direct {v1, p1, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_28

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, p1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;->parsePath(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_c

    new-array p1, v3, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    return-object p1

    :cond_28
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result p1

    new-array p1, p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.IdentityConstraintState.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.reader.xmlschema.IdentityConstraintState$1)
.class Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader$BackPatch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;

.field final synthetic val$keyRef:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

.field final synthetic val$qn:[Ljava/lang/String;

.field final synthetic val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

.field final synthetic val$refer:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;[Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$qn:[Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$refer:Ljava/lang/String;

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$keyRef:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOwnerState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;

    return-object v0
.end method

.method public patch()V
    .registers 11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$qn:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;->getByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;

    move-result-object v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$qn:[Ljava/lang/String;

    aget-object v1, v1, v2

    const-string v2, "XMLSchemaReader.UndefinedSchema"

    invoke-virtual {v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_1b
    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema;->identityConstraints:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$qn:[Ljava/lang/String;

    const/4 v3, 0x1

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaSchema$IdentityConstraintContainer;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    move-result-object v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v1, "XMLSchemaReader.UndefinedKey"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$refer:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_32
    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyConstraint;

    if-nez v1, :cond_40

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    const-string v1, "XMLSchemaReader.KeyrefReferringNonKey"

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$refer:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_40
    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    array-length v1, v1

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$keyRef:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    iget-object v5, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    array-length v5, v5

    if-eq v1, v5, :cond_87

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState;

    invoke-virtual {v4}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->getLocation()Lorg/xml/sax/Locator;

    move-result-object v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$reader:Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/XMLSchemaReader;

    invoke-virtual {v5, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getDeclaredLocationOf(Ljava/lang/Object;)Lorg/xml/sax/Locator;

    move-result-object v5

    const/4 v6, 0x2

    new-array v7, v6, [Lorg/xml/sax/Locator;

    aput-object v4, v7, v2

    aput-object v5, v7, v3

    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    new-instance v5, Ljava/lang/Integer;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    array-length v0, v0

    invoke-direct {v5, v0}, Ljava/lang/Integer;-><init>(I)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/IdentityConstraintState$1;->val$keyRef:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    iget-object v8, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    new-instance v9, Ljava/lang/Integer;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    array-length v0, v0

    invoke-direct {v9, v0}, Ljava/lang/Integer;-><init>(I)V

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v4, v0, v2

    aput-object v5, v0, v3

    aput-object v8, v0, v6

    const/4 v2, 0x3

    aput-object v9, v0, v2

    const-string v2, "XMLSchemaReader.KeyFieldNumberMismatch"

    invoke-virtual {v1, v7, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError([Lorg/xml/sax/Locator;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_87
    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyConstraint;

    iput-object v0, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;->key:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyConstraint;

    return-void
.end method

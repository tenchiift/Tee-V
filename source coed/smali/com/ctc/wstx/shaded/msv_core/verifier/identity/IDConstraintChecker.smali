###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.IDConstraintChecker (com.ctc.wstx.shaded.msv_core.verifier.identity.IDConstraintChecker)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;


# static fields
.field public static final ERR_DOUBLE_MATCH:Ljava/lang/String; = "IdentityConstraint.DoubleMatch"

.field public static final ERR_NOT_UNIQUE:Ljava/lang/String; = "IdentityConstraint.NotUnique"

.field public static final ERR_NOT_UNIQUE_DIAG:Ljava/lang/String; = "IdentityConstraint.NotUnique.Diag"

.field public static final ERR_UNDEFINED_KEY:Ljava/lang/String; = "IdentityConstraint.UndefinedKey"

.field public static final ERR_UNMATCHED_KEY_FIELD:Ljava/lang/String; = "IdentityConstraint.UnmatchedKeyField"


# instance fields
.field private final activeScopes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;",
            "Lcom/ctc/wstx/shaded/msv_core/util/LightStack;",
            ">;"
        }
    .end annotation
.end field

.field protected final grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

.field private final keyValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;",
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field protected final matchers:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;",
            ">;"
        }
    .end annotation
.end field

.field private final referenceScope:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;",
            "Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;Lorg/xml/sax/ErrorHandler;)V
    .registers 4

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/xmlschema/XSREDocDecl;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;)V

    invoke-direct {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V

    new-instance p2, Ljava/util/Vector;

    invoke-direct {p2}, Ljava/util/Vector;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->referenceScope:Ljava/util/Map;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->activeScopes:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    return-void
.end method

.method public static localizeMessage(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    const-string v0, "com.ctc.wstx.shaded.msv_core.verifier.identity.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addKeyValue(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;)Z
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    :cond_15
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public characters([CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->characters([CII)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_1a

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    invoke-virtual {v2, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->characters([CII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_1a
    return-void
.end method

.method public endDocument()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->endDocument()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    new-array v1, v1, [Ljava/util/Map$Entry;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/Map$Entry;

    sget-boolean v1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v1, :cond_39

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "key/keyref check: there are "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " scope(s)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_39
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3b
    array-length v3, v0

    if-ge v2, v3, :cond_9a

    aget-object v3, v0, v2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    aget-object v4, v0, v2

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    iget-object v5, v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    instance-of v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    if-eqz v5, :cond_97

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->referenceScope:Ljava/util/Map;

    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v6

    new-array v6, v6, [Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    invoke-interface {v4, v6}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    const/4 v6, 0x0

    :goto_6f
    array-length v7, v4

    if-ge v6, v7, :cond_97

    if-eqz v5, :cond_7c

    aget-object v7, v4, v6

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_94

    :cond_7c
    aget-object v7, v4, v6

    iget-object v7, v7, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->locator:Lorg/xml/sax/Locator;

    iget-object v8, v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v9, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->namespaceURI:Ljava/lang/String;

    iget-object v8, v8, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v9, v10, v1

    const/4 v9, 0x1

    aput-object v8, v10, v9

    const/4 v8, 0x0

    const-string v9, "IdentityConstraint.UndefinedKey"

    invoke-virtual {p0, v7, v8, v9, v10}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->reportError(Lorg/xml/sax/Locator;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_94
    add-int/lit8 v6, v6, 0x1

    goto :goto_6f

    :cond_97
    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    :cond_9a
    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->getLastCharacterType()[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    if-eqz p1, :cond_15

    array-length p1, p1

    if-nez p1, :cond_d

    goto :goto_15

    :cond_d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->getLastCharacterType()[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    const/4 p2, 0x0

    aget-object p1, p1, p2

    goto :goto_16

    :cond_15
    :goto_15
    const/4 p1, 0x0

    :goto_16
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_1e
    if-ltz p2, :cond_2e

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {p3, p2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->endElement(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    add-int/lit8 p2, p2, -0x1

    goto :goto_1e

    :cond_2e
    return-void
.end method

.method public feedAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super/range {p0 .. p5}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->feedAttribute(Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-result-object p1

    move-object p4, p3

    move-object p3, p2

    move-object p2, p0

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v0, :cond_29

    iget-object v3, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    if-eqz p1, :cond_22

    array-length v4, p1

    if-nez v4, :cond_1f

    goto :goto_22

    :cond_1f
    aget-object v4, p1, v1

    goto :goto_23

    :cond_22
    :goto_22
    const/4 v4, 0x0

    :goto_23
    invoke-virtual {v3, p3, p4, p5, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_29
    return-object p1
.end method

.method public getActiveScope(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;)Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->activeScopes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return-object v0

    :cond_c
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->size()I

    move-result v1

    if-nez v1, :cond_13

    return-object v0

    :cond_13
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->top()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    return-object p1
.end method

.method public getKeyValues(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;)[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-nez p1, :cond_e

    const/4 p1, 0x0

    new-array p1, p1, [Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    return-object p1

    :cond_e
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    invoke-interface {p1, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    return-object p1
.end method

.method public onNextAcceptorReady(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_1c

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    iget-object v4, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object v5, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->startElement(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1c
    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/Acceptor;->getOwnerType()Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    if-eqz v0, :cond_6b

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->identityConstraints:Ljava/util/Vector;

    if-eqz v0, :cond_6b

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_2f
    if-ge v2, v0, :cond_48

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v4, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->identityConstraints:Ljava/util/Vector;

    invoke-virtual {v4, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v5, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object v6, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-direct {v3, p0, v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->add(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    :cond_48
    :goto_48
    if-ge v1, v0, :cond_6b

    iget-object p1, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/ElementDeclExp$XSElementExp;->identityConstraints:Ljava/util/Vector;

    invoke-virtual {p1, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    instance-of v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    if-eqz v2, :cond_68

    move-object v2, p1

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;->key:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyConstraint;

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->getActiveScope(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;)Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    move-result-object v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->referenceScope:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->getActiveScope(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;)Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    move-result-object p1

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_68
    add-int/lit8 v1, v1, 0x1

    goto :goto_48

    :cond_6b
    return-void
.end method

.method public popActiveScope(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->activeScopes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->pop()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p2, :cond_11

    return-void

    :cond_11
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_17
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public pushActiveScope(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->activeScopes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->activeScopes:Ljava/util/Map;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    :cond_15
    invoke-virtual {v0, p2}, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->push(Ljava/lang/Object;)V

    return-void
.end method

.method public remove(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->matchers:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public reportError(Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->reportError(Lorg/xml/sax/Locator;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public reportError(Lorg/xml/sax/Locator;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->hadError:Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->errorHandler:Lorg/xml/sax/ErrorHandler;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;

    invoke-static {p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->localizeMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {v1, p1, p3, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;-><init>(Lorg/xml/sax/Locator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)V

    invoke-interface {v0, v1}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public startDocument()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;->startDocument()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->keyValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

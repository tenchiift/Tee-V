###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.FieldsMatcher (com.ctc.wstx.shaded.msv_core.verifier.identity.FieldsMatcher)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;


# instance fields
.field protected final selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

.field protected final startTag:Lorg/xml/sax/Locator;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    if-nez v0, :cond_13

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->startTag:Lorg/xml/sax/Locator;

    goto :goto_20

    :cond_13
    new-instance v0, Lorg/xml/sax/helpers/LocatorImpl;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/AbstractVerifier;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->startTag:Lorg/xml/sax/Locator;

    :goto_20
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    array-length v0, v0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    const/4 v0, 0x0

    :goto_2a
    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->fields:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

    array-length v2, v1

    if-ge v0, v2, :cond_3f

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;

    aget-object v1, v1, v0

    invoke-direct {v3, p0, v1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    :cond_3f
    return-void
.end method


# virtual methods
.method public onRemoved()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    array-length v5, v4

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-ge v3, v5, :cond_42

    aget-object v4, v4, v3

    check-cast v4, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;

    iget-object v4, v4, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->value:Ljava/lang/Object;

    aput-object v4, v1, v3

    if-nez v4, :cond_3f

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    instance-of v1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyConstraint;

    if-nez v1, :cond_22

    goto :goto_79

    :cond_22
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->startTag:Lorg/xml/sax/Locator;

    iget-object v5, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->namespaceURI:Ljava/lang/String;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    new-instance v9, Ljava/lang/Integer;

    add-int/2addr v3, v7

    invoke-direct {v9, v3}, Ljava/lang/Integer;-><init>(I)V

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v5, v3, v2

    aput-object v0, v3, v7

    aput-object v9, v3, v6

    const-string v0, "IdentityConstraint.UnmatchedKeyField"

    invoke-virtual {v1, v4, v8, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->reportError(Lorg/xml/sax/Locator;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_42
    sget-boolean v3, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v3, :cond_5f

    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "fields collected for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_5f
    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->startTag:Lorg/xml/sax/Locator;

    invoke-direct {v3, v1, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;-><init>([Ljava/lang/Object;Lorg/xml/sax/Locator;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    invoke-virtual {v1, v4, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->addKeyValue(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;)Z

    move-result v1

    if-eqz v1, :cond_71

    goto :goto_79

    :cond_71
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v4, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    instance-of v4, v4, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/KeyRefConstraint;

    if-eqz v4, :cond_7a

    :goto_79
    return-void

    :cond_7a
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    invoke-virtual {v4, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->getKeyValues(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;)[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;

    move-result-object v1

    const/4 v4, 0x0

    :goto_81
    if-ge v4, v0, :cond_8f

    aget-object v5, v1, v4

    invoke-virtual {v5, v3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8c

    goto :goto_8f

    :cond_8c
    add-int/lit8 v4, v4, 0x1

    goto :goto_81

    :cond_8f
    :goto_8f
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->startTag:Lorg/xml/sax/Locator;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v9, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->namespaceURI:Ljava/lang/String;

    iget-object v5, v5, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    new-array v10, v6, [Ljava/lang/Object;

    aput-object v9, v10, v2

    aput-object v5, v10, v7

    const-string v5, "IdentityConstraint.NotUnique"

    invoke-virtual {v0, v3, v8, v5, v10}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->reportError(Lorg/xml/sax/Locator;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    aget-object v1, v1, v4

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/KeyValue;->locator:Lorg/xml/sax/Locator;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v4, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->namespaceURI:Ljava/lang/String;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v4, v5, v2

    aput-object v3, v5, v7

    const-string v2, "IdentityConstraint.NotUnique.Diag"

    invoke-virtual {v0, v1, v8, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->reportError(Lorg/xml/sax/Locator;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

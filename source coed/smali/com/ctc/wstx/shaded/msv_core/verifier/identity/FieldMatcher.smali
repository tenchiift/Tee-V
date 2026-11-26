###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.FieldMatcher (com.ctc.wstx.shaded.msv_core.verifier.identity.FieldMatcher)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;


# instance fields
.field protected elementText:Ljava/lang/StringBuffer;

.field protected field:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;

.field protected final parent:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;

.field protected value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/Field;->paths:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-direct {p0, v0, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->elementText:Ljava/lang/StringBuffer;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->parent:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;

    invoke-super {p0, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->start(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private doubleMatchError()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->parent:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    array-length v4, v3

    if-ge v1, v4, :cond_11

    aget-object v3, v3, v1

    if-ne v3, p0, :cond_e

    goto :goto_11

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_11
    :goto_11
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v4, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->namespaceURI:Ljava/lang/String;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    new-instance v5, Ljava/lang/Integer;

    const/4 v6, 0x1

    add-int/2addr v1, v6

    invoke-direct {v5, v1}, Ljava/lang/Integer;-><init>(I)V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v0

    aput-object v2, v1, v6

    const/4 v0, 0x2

    aput-object v5, v1, v0

    const/4 v0, 0x0

    const-string v2, "IdentityConstraint.DoubleMatch"

    invoke-virtual {v3, v0, v2, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->reportError(Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private setValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->value:Ljava/lang/Object;

    if-eqz v0, :cond_8

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->doubleMatchError()V

    return-void

    :cond_8
    if-nez p2, :cond_18

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->value:Ljava/lang/Object;

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_17

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p2, "no type info available"

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_17
    return-void

    :cond_18
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    invoke-interface {p2, p1, v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->characters([CII)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->elementText:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_a

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    :cond_a
    return-void
.end method

.method public endElement(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->endElement(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->elementText:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->setValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->elementText:Ljava/lang/StringBuffer;

    :cond_11
    return-void
.end method

.method public onAttributeMatched(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_1f

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "field match for "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->parent:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1f
    invoke-direct {p0, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->setValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    return-void
.end method

.method public onElementMatched(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_1f

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "field match for "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->parent:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;->selector:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1f
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->elementText:Ljava/lang/StringBuffer;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->elementText:Ljava/lang/StringBuffer;

    if-eqz p3, :cond_7

    const/4 p3, 0x0

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldMatcher;->elementText:Ljava/lang/StringBuffer;

    :cond_7
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->startElement(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

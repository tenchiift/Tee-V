###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.SelectorMatcher (com.ctc.wstx.shaded.msv_core.verifier.identity.SelectorMatcher)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;


# instance fields
.field protected idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->selectors:[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    invoke-virtual {p1, p2, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->pushActiveScope(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;)V

    sget-boolean p1, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz p1, :cond_28

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "new id scope is available for {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "}"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_28
    invoke-super {p0, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->start(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onAttributeMatched(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 5

    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method public onElementMatched(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    sget-boolean v0, Lcom/ctc/wstx/shaded/msv_core/driver/textui/Debug;->debug:Z

    if-eqz v0, :cond_1b

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "find a match for a selector: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;->localName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_1b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;

    invoke-direct {v1, p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/FieldsMatcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->add(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;)V

    return-void
.end method

.method public onRemoved()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->onRemoved()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;->idConst:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;

    invoke-virtual {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->popActiveScope(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/IdentityConstraint;Lcom/ctc/wstx/shaded/msv_core/verifier/identity/SelectorMatcher;)V

    return-void
.end method

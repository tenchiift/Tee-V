###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.MatcherBundle (com.ctc.wstx.shaded.msv_core.verifier.identity.MatcherBundle)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;


# instance fields
.field protected children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

.field private depth:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->depth:I

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    array-length v2, v1

    if-ge v0, v2, :cond_e

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->characters([CII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    return-void
.end method

.method public endElement(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    array-length v2, v1

    if-ge v0, v2, :cond_e

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->endElement(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->depth:I

    add-int/lit8 v0, p1, -0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->depth:I

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    invoke-virtual {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;->remove(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->onRemoved()V

    :cond_1e
    return-void
.end method

.method public final getDepth()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->depth:I

    return v0
.end method

.method public onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    array-length v2, v1

    if-ge v0, v2, :cond_e

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    return-void
.end method

.method public onRemoved()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->depth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->depth:I

    const/4 v0, 0x0

    :goto_7
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    array-length v2, v1

    if-ge v0, v2, :cond_14

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->startElement(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_14
    return-void
.end method

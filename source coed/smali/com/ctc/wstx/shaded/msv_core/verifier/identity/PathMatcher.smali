###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.PathMatcher (com.ctc.wstx.shaded.msv_core.verifier.identity.PathMatcher)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;


# instance fields
.field private matchFound:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;[Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    array-length v0, p2

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    :goto_b
    array-length v0, p2

    if-ge p1, v0, :cond_1c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->children:[Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;

    aget-object v2, p2, p1

    invoke-direct {v1, p0, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;)V

    aput-object v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_b

    :cond_1c
    return-void
.end method

.method public static synthetic access$002(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    return p1
.end method


# virtual methods
.method public onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    if-eqz v0, :cond_a

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->onAttributeMatched(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    :cond_a
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    return-void
.end method

.method public abstract onAttributeMatched(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation
.end method

.method public abstract onElementMatched(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation
.end method

.method public start(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->onElementMatched(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->startElement(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    if-eqz v0, :cond_a

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->onElementMatched(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->matchFound:Z

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.PathMatcher.SinglePathMatcher (com.ctc.wstx.shaded.msv_core.verifier.identity.PathMatcher$SinglePathMatcher)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SinglePathMatcher"
.end annotation


# instance fields
.field private activeSteps:[[Z

.field private elementMatched:Z

.field protected final path:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;)V
    .registers 8

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->elementMatched:Z

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->path:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    const/4 v1, 0x4

    new-array v1, v1, [[Z

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->activeSteps:[[Z

    iget-object v2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->steps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    array-length v3, v2

    const/4 v4, 0x1

    add-int/2addr v3, v4

    new-array v3, v3, [Z

    aput-object v3, v1, v0

    aput-boolean v4, v3, v0

    array-length v0, v2

    if-nez v0, :cond_29

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->attributeStep:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    if-nez p2, :cond_27

    invoke-static {p1, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->access$002(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;Z)Z

    return-void

    :cond_27
    iput-boolean v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->elementMatched:Z

    :cond_29
    return-void
.end method


# virtual methods
.method public endElement(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 2

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->elementMatched:Z

    return-void
.end method

.method public onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-boolean p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->elementMatched:Z

    if-nez p3, :cond_5

    goto :goto_15

    :cond_5
    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->path:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iget-object p3, p3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->attributeStep:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {p3, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->access$002(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;Z)Z

    :cond_15
    :goto_15
    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->elementMatched:Z

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/MatcherBundle;->getDepth()I

    move-result v1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->activeSteps:[[Z

    array-length v3, v2

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ne v1, v3, :cond_1a

    mul-int/lit8 v3, v1, 0x2

    new-array v3, v3, [[Z

    array-length v5, v2

    invoke-static {v2, v0, v3, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->activeSteps:[[Z

    :cond_1a
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->path:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->steps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    array-length v2, v2

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->activeSteps:[[Z

    add-int/lit8 v5, v1, -0x1

    aget-object v5, v3, v5

    aget-object v6, v3, v1

    if-nez v6, :cond_2f

    add-int/lit8 v6, v2, 0x1

    new-array v6, v6, [Z

    aput-object v6, v3, v1

    :cond_2f
    if-eqz v2, :cond_3a

    invoke-static {v5, v0, v6, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->path:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iget-boolean v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->isAnyDescendant:Z

    aput-boolean v1, v6, v0

    :cond_3a
    const/4 v1, 0x1

    :goto_3b
    if-gt v1, v2, :cond_54

    aget-boolean v3, v6, v1

    if-eqz v3, :cond_51

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->path:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iget-object v3, v3, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->steps:[Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    add-int/lit8 v5, v1, -0x1

    aget-object v3, v3, v5

    invoke-virtual {v3, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_51

    aput-boolean v0, v6, v1

    :cond_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    :cond_54
    aget-boolean p1, v6, v2

    if-eqz p1, :cond_66

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->path:Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XPath;->attributeStep:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    if-nez p1, :cond_64

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;

    invoke-static {p1, v4}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;->access$002(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher;Z)Z

    return-void

    :cond_64
    iput-boolean v4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/PathMatcher$SinglePathMatcher;->elementMatched:Z

    :cond_66
    return-void
.end method

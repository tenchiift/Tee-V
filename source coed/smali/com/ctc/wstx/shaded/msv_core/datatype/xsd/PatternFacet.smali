###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.PatternFacet (com.ctc.wstx.shaded.msv_core.datatype.xsd.PatternFacet)
.class public final Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithLexicalConstraintFacet;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private transient exps:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

.field public final patterns:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, "pattern"

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->isFixed(Ljava/lang/String;)Z

    move-result v6

    const-string v5, "pattern"

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DataTypeWithLexicalConstraintFacet;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;Ljava/lang/String;Z)V

    invoke-virtual {p4, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->getVector(Ljava/lang/String;)Ljava/util/Vector;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result p2

    new-array p2, p2, [Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->patterns:[Ljava/lang/String;

    :try_start_21
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->compileRegExps()V
    :try_end_24
    .catch Ljava/text/ParseException; {:try_start_21 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception v0

    move-object p1, v0

    new-instance p2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p3, "PatternFacet.ParseError"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private compileRegExps()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->patterns:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->exps:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;->createFactory()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;

    move-result-object v0

    const/4 v1, 0x0

    :goto_c
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->exps:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    array-length v3, v2

    if-ge v1, v3, :cond_1e

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->patterns:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;->compile(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_1e
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    :try_start_3
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->compileRegExps()V
    :try_end_6
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p1

    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final checkLexicalConstraint(Ljava/lang/String;)Z
    .registers 6

    monitor-enter p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    :try_start_3
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->exps:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    array-length v3, v2

    if-ge v1, v3, :cond_18

    aget-object v2, v2, v1

    invoke-interface {v2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 p1, 0x1

    monitor-exit p0

    return p1

    :catchall_13
    move-exception p1

    goto :goto_1a

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_18
    monitor-exit p0

    return v0

    :goto_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_13

    throw p1
.end method

.method public diagnoseByFacet(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->checkLexicalConstraint(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    :cond_7
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->exps:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    array-length p1, p1

    const/4 p2, 0x1

    const/4 v0, -0x1

    if-ne p1, p2, :cond_1f

    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->patterns:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object p2, p2, v1

    const-string v1, "DataTypeErrorDiagnosis.Pattern.1"

    invoke-static {v1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_1f
    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p2, "DataTypeErrorDiagnosis.Pattern.Many"

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v0, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public getRegExps()[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PatternFacet;->exps:[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalElementExp (com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalElementExp)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# instance fields
.field private final nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

.field public final namespaceURI:Ljava/lang/String;

.field public rule:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

.field public final ruleName:Ljava/lang/String;

.field public transient source:Lorg/xml/sax/Locator;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Locator;)V
    .registers 7

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->ruleName:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->namespaceURI:Ljava/lang/String;

    new-instance p3, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    invoke-direct {p3, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->source:Lorg/xml/sax/Locator;

    invoke-virtual {p1, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createAttribute(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p2

    invoke-virtual {p1, p2, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createChoice(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createMixed(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createZeroOrMore(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->contentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalElementExp;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NamespaceNameClass;

    return-object v0
.end method

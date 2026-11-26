###### Class com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalAttributeExp (com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalAttributeExp)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;


# instance fields
.field public final namespaceURI:Ljava/lang/String;

.field public final role:Ljava/lang/String;

.field public transient source:Lorg/xml/sax/Locator;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Locator;)V
    .registers 5

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;-><init>()V

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->source:Lorg/xml/sax/Locator;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->namespaceURI:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/ExternalAttributeExp;->role:Ljava/lang/String;

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

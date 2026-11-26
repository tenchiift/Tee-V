###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeDeclExp (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeDeclExp)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public self:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public set(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/AttributeDeclExp;->self:Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

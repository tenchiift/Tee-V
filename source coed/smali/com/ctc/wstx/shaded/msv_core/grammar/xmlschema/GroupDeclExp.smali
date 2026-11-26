###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.GroupDeclExp (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.GroupDeclExp)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getClone()Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->name:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/GroupDeclExp;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;->redefine(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/RedefinableExp;)V

    return-object v0
.end method

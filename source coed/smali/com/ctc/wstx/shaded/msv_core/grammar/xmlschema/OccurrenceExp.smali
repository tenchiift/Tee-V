###### Class com.ctc.wstx.shaded.msv_core.grammar.xmlschema.OccurrenceExp (com.ctc.wstx.shaded.msv_core.grammar.xmlschema.OccurrenceExp)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final itemExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public final maxOccurs:I

.field public final minOccurs:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;IILcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/OtherExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iput p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;->maxOccurs:I

    iput p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;->minOccurs:I

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;->itemExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;->itemExp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;->minOccurs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/OccurrenceExp;->maxOccurs:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_25

    const-string v1, "inf"

    goto :goto_29

    :cond_25
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_29
    const-string v2, "]"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

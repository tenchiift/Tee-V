###### Class com.ctc.wstx.shaded.msv_core.grammar.NotNameClass (com.ctc.wstx.shaded.msv_core.grammar.NotNameClass)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;->child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-void
.end method


# virtual methods
.method public accepts(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;->child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "~"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;->child:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;->onNot(Lcom/ctc/wstx/shaded/msv_core/grammar/NotNameClass;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

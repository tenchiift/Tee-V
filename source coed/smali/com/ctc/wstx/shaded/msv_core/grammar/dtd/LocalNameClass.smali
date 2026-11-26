###### Class com.ctc.wstx.shaded.msv_core.grammar.dtd.LocalNameClass (com.ctc.wstx.shaded.msv_core.grammar.dtd.LocalNameClass)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final localName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;->localName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public accepts(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;->localName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    const-string p1, "*"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x0

    return p1

    :cond_13
    :goto_13
    const/4 p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;->localName:Ljava/lang/String;

    return-object v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;
    .registers 5

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;

    const-string v1, ""

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/dtd/LocalNameClass;->localName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/SimpleNameClass;->visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

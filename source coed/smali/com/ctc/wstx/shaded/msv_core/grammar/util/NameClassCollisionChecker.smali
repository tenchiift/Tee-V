###### Class com.ctc.wstx.shaded.msv_core.grammar.util.NameClassCollisionChecker (com.ctc.wstx.shaded.msv_core.grammar.util.NameClassCollisionChecker)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassCollisionChecker;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public probe(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->nc1:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->nc2:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_14

    :cond_11
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/NameClassComparator;->eureka:Ljava/lang/RuntimeException;

    throw p1

    :cond_14
    :goto_14
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.AnyNameClass (com.ctc.wstx.shaded.msv_core.grammar.AnyNameClass)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# static fields
.field private static final serialVersionUID:J = 0x1L

.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;-><init>()V

    return-void
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;->theInstance:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object v0
.end method


# virtual methods
.method public accepts(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "*:*"

    return-object v0
.end method

.method public visit(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClassVisitor;->onAnyName(Lcom/ctc/wstx/shaded/msv_core/grammar/AnyNameClass;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

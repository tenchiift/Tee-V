###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.AnyElementToken (com.ctc.wstx.shaded.msv_core.verifier.regexp.AnyElementToken)
.class public final Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AnyElementToken;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;


# static fields
.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AnyElementToken;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AnyElementToken;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/AnyElementToken;->theInstance:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;-><init>([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V

    return-void
.end method


# virtual methods
.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.typed.TypedTREXGrammarInterceptor (com.ctc.wstx.shaded.msv_core.reader.trex.typed.TypedTREXGrammarInterceptor)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/typed/TypedTREXGrammarInterceptor;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;


# static fields
.field public static final LABEL_NAMESPACE:Ljava/lang/String; = "http://www.sun.com/xml/msv/trex-type"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/classic/TREXGrammarReader$StateFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public element(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/typed/TypedElementState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/typed/TypedElementState;-><init>()V

    return-object p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.Localizer (com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.Localizer)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/Localizer;
.super Ljava/lang/Object;


# static fields
.field public static final WRN_ANYOTHER_NAMESPACE_IGNORED:Ljava/lang/String; = "AnyOtherElementExp.Warning.AnyOtherNamespaceIgnored"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static localize(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/Localizer;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/Localizer;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static localize(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/Localizer;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    const-string v0, "com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

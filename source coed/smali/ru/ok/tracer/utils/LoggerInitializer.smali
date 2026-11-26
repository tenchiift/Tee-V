###### Class ru.ok.tracer.utils.LoggerInitializer (ru.ok.tracer.utils.LoggerInitializer)
.class public final Lru/ok/tracer/utils/LoggerInitializer;
.super Ljava/lang/Object;

# interfaces
.implements Lrf/a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final create(Landroid/content/Context;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Ltf/c;->a:Ltf/c;

    :try_start_2
    instance-of v0, p1, Lze/d;

    if-eqz v0, :cond_10

    check-cast p1, Lze/d;

    invoke-interface {p1}, Lze/d;->a()Ltf/f;

    sget-object p1, Ltf/c;->a:Ltf/c;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_d} :catch_e

    goto :goto_10

    :catch_e
    sget-object p1, Ltf/c;->a:Ltf/c;

    :cond_10
    :goto_10
    sget-object p1, Ltf/c;->a:Ltf/c;

    return-object p1
.end method

.method public final dependencies()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lrf/a<",
            "*>;>;>;"
        }
    .end annotation

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0
.end method

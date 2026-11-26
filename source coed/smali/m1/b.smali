###### Class m1.b (m1.b)
.class public final Lm1/b;
.super Lm1/a;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    sget-object p1, Lm1/a$a;->b:Lm1/a$a;

    invoke-direct {p0, p1}, Lm1/b;-><init>(Lm1/a;)V

    return-void
.end method

.method public constructor <init>(Lm1/a;)V
    .registers 3

    invoke-direct {p0}, Lm1/a;-><init>()V

    iget-object v0, p0, Lm1/a;->a:Ljava/util/LinkedHashMap;

    iget-object p1, p1, Lm1/a;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public final a(Lm1/a$b;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lm1/a$b<",
            "TT;>;TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lm1/a;->a:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class zc.w (zc.w)
.class public final Lzc/w;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Lgc/f;Lgc/f;Z)Lgc/f;
    .registers 6

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v1, Lzc/x;->a:Lzc/x;

    invoke-interface {p0, v0, v1}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {p1, v0, v1}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v2, :cond_21

    if-nez v0, :cond_21

    invoke-interface {p0, p1}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    return-object p0

    :cond_21
    new-instance v1, Lkotlin/jvm/internal/a0;

    invoke-direct {v1}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance p1, Lzc/w$b;

    invoke-direct {p1, v1, p2}, Lzc/w$b;-><init>(Lkotlin/jvm/internal/a0;Z)V

    sget-object p2, Lgc/g;->a:Lgc/g;

    invoke-interface {p0, p2, p1}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lgc/f;

    if-eqz v0, :cond_43

    iget-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lgc/f;

    sget-object v0, Lzc/w$a;->a:Lzc/w$a;

    invoke-interface {p1, p2, v0}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_43
    iget-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lgc/f;

    invoke-interface {p0, p1}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lzc/c0;Lgc/f;)Lgc/f;
    .registers 3

    invoke-interface {p0}, Lzc/c0;->getCoroutineContext()Lgc/f;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lzc/w;->a(Lgc/f;Lgc/f;Z)Lgc/f;

    move-result-object p0

    sget-object p1, Lzc/r0;->a:Lgd/c;

    if-eq p0, p1, :cond_19

    sget-object v0, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {p0, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v0

    if-nez v0, :cond_19

    invoke-interface {p0, p1}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p0

    :cond_19
    return-object p0
.end method

.method public static final c(Lgc/d;Lgc/f;Ljava/lang/Object;)Lzc/i2;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "*>;",
            "Lgc/f;",
            "Ljava/lang/Object;",
            ")",
            "Lzc/i2<",
            "*>;"
        }
    .end annotation

    instance-of v0, p0, Lic/d;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_28

    :cond_6
    sget-object v0, Lzc/j2;->a:Lzc/j2;

    invoke-interface {p1, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v0

    if-eqz v0, :cond_28

    check-cast p0, Lic/d;

    :cond_10
    instance-of v0, p0, Lzc/o0;

    if-eqz v0, :cond_15

    goto :goto_23

    :cond_15
    invoke-interface {p0}, Lic/d;->getCallerFrame()Lic/d;

    move-result-object p0

    if-nez p0, :cond_1c

    goto :goto_23

    :cond_1c
    instance-of v0, p0, Lzc/i2;

    if-eqz v0, :cond_10

    move-object v1, p0

    check-cast v1, Lzc/i2;

    :goto_23
    if-eqz v1, :cond_28

    invoke-virtual {v1, p1, p2}, Lzc/i2;->n0(Lgc/f;Ljava/lang/Object;)V

    :cond_28
    :goto_28
    return-object v1
.end method

###### Class zc.w.a (zc.w$a)
.class public final Lzc/w$a;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/p<",
        "Lgc/f;",
        "Lgc/f$b;",
        "Lgc/f;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lzc/w$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lzc/w$a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lzc/w$a;->a:Lzc/w$a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Lgc/f;

    check-cast p2, Lgc/f$b;

    instance-of v0, p2, Lzc/v;

    if-eqz v0, :cond_13

    check-cast p2, Lzc/v;

    invoke-interface {p2}, Lzc/v;->u()Lzc/v;

    move-result-object p2

    invoke-interface {p1, p2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1

    :cond_13
    invoke-interface {p1, p2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1
.end method

###### Class zc.w.b (zc.w$b)
.class public final Lzc/w$b;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/p<",
        "Lgc/f;",
        "Lgc/f$b;",
        "Lgc/f;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Lgc/f;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Z


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/a0;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/a0<",
            "Lgc/f;",
            ">;Z)V"
        }
    .end annotation

    iput-object p1, p0, Lzc/w$b;->a:Lkotlin/jvm/internal/a0;

    iput-boolean p2, p0, Lzc/w$b;->b:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lgc/f;

    check-cast p2, Lgc/f$b;

    instance-of v0, p2, Lzc/v;

    if-nez v0, :cond_d

    invoke-interface {p1, p2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1

    :cond_d
    iget-object v0, p0, Lzc/w$b;->a:Lkotlin/jvm/internal/a0;

    iget-object v1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lgc/f;

    invoke-interface {p2}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v2

    invoke-interface {v1, v2}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    if-nez v1, :cond_2c

    iget-boolean v0, p0, Lzc/w$b;->b:Z

    check-cast p2, Lzc/v;

    if-eqz v0, :cond_27

    invoke-interface {p2}, Lzc/v;->u()Lzc/v;

    move-result-object p2

    :cond_27
    invoke-interface {p1, p2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1

    :cond_2c
    iget-object v1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Lgc/f;

    invoke-interface {p2}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v2

    invoke-interface {v1, v2}, Lgc/f;->minusKey(Lgc/f$c;)Lgc/f;

    move-result-object v1

    iput-object v1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p2, Lzc/v;

    invoke-interface {p2}, Lzc/v;->A()Lgc/f;

    move-result-object p2

    invoke-interface {p1, p2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1
.end method

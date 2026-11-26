###### Class fh.c (fh.c)
.class public final Lfh/c;
.super Ljava/lang/Object;


# static fields
.field public static final d:Lcc/n;


# instance fields
.field public final a:Lcc/n;

.field public final b:Lcc/n;

.field public c:Lfh/c$b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lbg/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lbg/b;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lfh/c;->d:Lcc/n;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lag/d0;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lag/d0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lfh/c;->a:Lcc/n;

    new-instance v0, Lcg/y;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcg/y;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lfh/c;->b:Lcc/n;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;ZZ)Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lfh/c;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_bb

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_24

    :cond_17
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_24
    if-nez v0, :cond_bb

    iget-object v0, p0, Lfh/c;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_36

    goto/16 :goto_bb

    :cond_36
    sget-object v0, Lsc/d;->a:Lsc/d$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lsc/d;->b:Lsc/a;

    invoke-virtual {v0}, Lsc/a;->p()D

    move-result-wide v0

    const-wide v2, 0x3fa999999999999aL    # 0.05

    cmpl-double v4, v0, v2

    if-lez v4, :cond_4b

    goto :goto_bb

    :cond_4b
    new-instance v0, Lfh/c$a;

    invoke-direct {v0, p2, p3}, Lfh/c$a;-><init>(ZZ)V

    sget-object p2, Lfh/c;->d:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_61
    :goto_61
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_88

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lfh/c$b;

    iget-object v3, p0, Lfh/c;->c:Lfh/c$b;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_61

    iget-object v2, v2, Lfh/c$b;->b:Lpc/l;

    invoke-interface {v2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_61

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_88
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_8f

    goto :goto_bb

    :cond_8f
    sget-object p2, Lsc/d;->a:Lsc/d$a;

    invoke-static {p3, p2}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lfh/c$b;

    iput-object p2, p0, Lfh/c;->c:Lfh/c$b;

    const p3, 0x7f1302cd

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lfh/c$b;->a:Lpc/l;

    invoke-interface {p2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":\n"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_bb
    :goto_bb
    const-string p1, ""

    return-object p1
.end method

###### Class fh.c.a (fh.c$a)
.class public final Lfh/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Z


# direct methods
.method public constructor <init>(ZZ)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lfh/c$a;->a:Z

    iput-boolean p2, p0, Lfh/c$a;->b:Z

    return-void
.end method

###### Class fh.c.b (fh.c$b)
.class public final Lfh/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lfh/c$a;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lfh/c$a;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public synthetic constructor <init>(Lpc/l;)V
    .registers 4

    new-instance v0, Lfh/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lfh/d;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lfh/c$b;-><init>(Lpc/l;Lpc/l;)V

    return-void
.end method

.method public constructor <init>(Lpc/l;Lpc/l;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lfh/c$a;",
            "Ljava/lang/String;",
            ">;",
            "Lpc/l<",
            "-",
            "Lfh/c$a;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfh/c$b;->a:Lpc/l;

    iput-object p2, p0, Lfh/c$b;->b:Lpc/l;

    return-void
.end method

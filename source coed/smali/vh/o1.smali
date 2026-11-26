###### Class vh.o1 (vh.o1)
.class public final Lvh/o1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lpc/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/o1;->a:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lvh/o1;->a:Lpc/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_7
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

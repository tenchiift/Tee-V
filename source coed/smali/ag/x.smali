###### Class ag.x (ag.x)
.class public final Lag/x;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lag/x$a;


# direct methods
.method public constructor <init>(Lpc/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lag/x;->a:Lpc/a;

    new-instance p1, Lag/x$a;

    invoke-direct {p1, p0}, Lag/x$a;-><init>(Lag/x;)V

    iput-object p1, p0, Lag/x;->b:Lag/x$a;

    return-void
.end method

###### Class ag.x.a (ag.x$a)
.class public final Lag/x$a;
.super Ljava/lang/ThreadLocal;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lag/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/x<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lag/x;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lag/x<",
            "TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lag/x$a;->a:Lag/x;

    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method public final initialValue()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lag/x$a;->a:Lag/x;

    iget-object v0, v0, Lag/x;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

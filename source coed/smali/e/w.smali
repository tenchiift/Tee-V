###### Class e.w (e.w)
.class public final Le/w;
.super Le/n;


# instance fields
.field public final synthetic d:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Le/n;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lpc/l;)V
    .registers 2

    iput-object p1, p0, Le/w;->d:Lpc/l;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Le/n;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 2

    iget-object v0, p0, Le/w;->d:Lpc/l;

    invoke-interface {v0, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

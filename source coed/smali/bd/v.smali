###### Class bd.v (bd.v)
.class public final Lbd/v;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/k2;


# instance fields
.field public final a:Lzc/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lzc/i<",
            "Lbd/k<",
            "+TE;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lzc/i;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzc/i<",
            "-",
            "Lbd/k<",
            "+TE;>;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbd/v;->a:Lzc/i;

    return-void
.end method


# virtual methods
.method public final b(Led/x;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Led/x<",
            "*>;I)V"
        }
    .end annotation

    iget-object v0, p0, Lbd/v;->a:Lzc/i;

    invoke-virtual {v0, p1, p2}, Lzc/i;->b(Led/x;I)V

    return-void
.end method

###### Class ed.e0 (ed.e0)
.class public final Led/e0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lgc/f;

.field public final b:[Ljava/lang/Object;

.field public final c:[Lzc/b2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lzc/b2<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public d:I


# direct methods
.method public constructor <init>(ILgc/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Led/e0;->a:Lgc/f;

    new-array p2, p1, [Ljava/lang/Object;

    iput-object p2, p0, Led/e0;->b:[Ljava/lang/Object;

    new-array p1, p1, [Lzc/b2;

    iput-object p1, p0, Led/e0;->c:[Lzc/b2;

    return-void
.end method

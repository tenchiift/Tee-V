###### Class ad.d (ad.d)
.class public final Lad/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lzc/i;

.field public final synthetic b:Lad/f;


# direct methods
.method public constructor <init>(Lzc/i;Lad/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lad/d;->a:Lzc/i;

    iput-object p2, p0, Lad/d;->b:Lad/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lad/d;->b:Lad/f;

    sget-object v1, Lcc/r;->a:Lcc/r;

    iget-object v2, p0, Lad/d;->a:Lzc/i;

    invoke-virtual {v2, v0, v1}, Lzc/i;->B(Lzc/y;Ljava/lang/Object;)V

    return-void
.end method

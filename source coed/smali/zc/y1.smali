###### Class zc.y1 (zc.y1)
.class public final Lzc/y1;
.super Lzc/o1;


# instance fields
.field public final e:Lzc/i;


# direct methods
.method public constructor <init>(Lzc/i;)V
    .registers 2

    invoke-direct {p0}, Lzc/o1;-><init>()V

    iput-object p1, p0, Lzc/y1;->e:Lzc/i;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 3

    iget-object p1, p0, Lzc/y1;->e:Lzc/i;

    sget-object v0, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, v0}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method

###### Class zc.e (zc.e)
.class public final Lzc/e;
.super Lzc/x0;


# instance fields
.field public final g:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Ljava/lang/Thread;)V
    .registers 2

    invoke-direct {p0}, Lzc/x0;-><init>()V

    iput-object p1, p0, Lzc/e;->g:Ljava/lang/Thread;

    return-void
.end method


# virtual methods
.method public final Y()Ljava/lang/Thread;
    .registers 2

    iget-object v0, p0, Lzc/e;->g:Ljava/lang/Thread;

    return-object v0
.end method

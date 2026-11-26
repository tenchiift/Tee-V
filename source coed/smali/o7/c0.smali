###### Class o7.c0 (o7.c0)
.class public final Lo7/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lo7/g0;

.field public final synthetic b:I


# direct methods
.method public constructor <init>(Lo7/g0;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/c0;->a:Lo7/g0;

    iput p2, p0, Lo7/c0;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lo7/c0;->a:Lo7/g0;

    iget-object v0, v0, Lo7/g0;->C:Lj7/e0;

    iget v1, p0, Lo7/c0;->b:I

    invoke-virtual {v0, v1}, Lj7/e0;->b(I)V

    return-void
.end method

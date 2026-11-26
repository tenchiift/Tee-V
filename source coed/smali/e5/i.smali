###### Class e5.i (e5.i)
.class public final synthetic Le5/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le5/l$a;

.field public final synthetic b:Z


# direct methods
.method public synthetic constructor <init>(Le5/l$a;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/i;->a:Le5/l$a;

    iput-boolean p2, p0, Le5/i;->b:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Le5/i;->a:Le5/l$a;

    iget-object v0, v0, Le5/l$a;->b:Le5/l;

    sget v1, Ld7/j0;->a:I

    iget-boolean v1, p0, Le5/i;->b:Z

    invoke-interface {v0, v1}, Le5/l;->a(Z)V

    return-void
.end method

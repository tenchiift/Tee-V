###### Class m3.p (m3.p)
.class public final Lm3/p;
.super Ljava/lang/Object;

# interfaces
.implements Lm3/n;


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lm3/p;->a:Z

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Lm3/p;->a:Z

    return v0
.end method

.method public final d(Li3/g;)Z
    .registers 2

    iget-boolean p1, p0, Lm3/p;->a:Z

    return p1
.end method

###### Class l6.c (l6.c)
.class public final Ll6/c;
.super Ljava/lang/Object;

# interfaces
.implements Ll6/g;


# instance fields
.field public final a:Lc7/i$a;


# direct methods
.method public constructor <init>(Lc7/i$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/c;->a:Lc7/i$a;

    return-void
.end method


# virtual methods
.method public final a()Lc7/i;
    .registers 2

    iget-object v0, p0, Ll6/c;->a:Lc7/i$a;

    invoke-interface {v0}, Lc7/i$a;->a()Lc7/i;

    move-result-object v0

    return-object v0
.end method

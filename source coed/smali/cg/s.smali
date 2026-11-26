###### Class cg.s (cg.s)
.class public final Lcg/s;
.super Lcg/r;


# instance fields
.field public final b:[B


# direct methods
.method public constructor <init>([B)V
    .registers 3

    sget-object v0, Lcg/r$a;->g:Lcg/r$a;

    invoke-direct {p0, v0}, Lcg/r;-><init>(Lcg/r$a;)V

    iput-object p1, p0, Lcg/s;->b:[B

    return-void
.end method


# virtual methods
.method public final a(Loe/a;)V
    .registers 4

    iget-object v0, p0, Lcg/s;->b:[B

    array-length v1, v0

    invoke-virtual {p1, v1}, Loe/i;->i(I)V

    invoke-virtual {p1, v0}, Loe/i;->a([B)V

    return-void
.end method

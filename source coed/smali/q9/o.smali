###### Class q9.o (q9.o)
.class public final Lq9/o;
.super Lq9/s;


# static fields
.field public static final e:Lq9/o;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lq9/o;

    sget-object v1, Lq9/m0;->g:Lq9/m0;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lq9/u;-><init>(Lq9/t;I)V

    sput-object v0, Lq9/o;->e:Lq9/o;

    return-void
.end method

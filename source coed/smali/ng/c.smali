###### Class ng.c (ng.c)
.class public Lng/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# instance fields
.field public a:Log/i;

.field public b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public transient e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lng/c;",
            ">;"
        }
    .end annotation
.end field

.field public f:I

.field public transient g:J

.field public transient h:Lah/r;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Log/i;->e:Log/i;

    invoke-direct {p0, v0, p1, p2}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lng/c;->a:Log/i;

    iput-object p3, p0, Lng/c;->b:Ljava/lang/String;

    const/16 p1, 0x7c

    invoke-static {p2, p1}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result p3

    if-eqz p3, :cond_15

    const/16 p3, 0x5f

    invoke-virtual {p2, p1, p3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p2

    :cond_15
    iput-object p2, p0, Lng/c;->c:Ljava/lang/String;

    const p1, 0x7fffffff

    iput p1, p0, Lng/c;->f:I

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 5

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/f3;->d0:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_11

    sget-object v1, Lkg/g3;->a0:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    :cond_11
    sget-object v2, Lvh/c0$b;->a:Lvh/c0$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lkg/g3$a;->m(Ljava/lang/String;)Lvh/c0$b;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lvh/c0;->c(Lng/c;Ljava/lang/Object;Lvh/c0$b;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-eqz p1, :cond_20

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_20

    :cond_15
    check-cast p1, Lng/c;

    iget-object v0, p0, Lng/c;->c:Ljava/lang/String;

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_20
    :goto_20
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public k()I
    .registers 3

    iget-object v0, p0, Lng/c;->a:Log/i;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2d

    const/16 v1, 0xa

    if-eq v0, v1, :cond_29

    packed-switch v0, :pswitch_data_32

    const/4 v0, 0x0

    return v0

    :pswitch_12
    const v0, 0x7ffffffc

    return v0

    :pswitch_16
    const v0, -0x7ffffffd

    return v0

    :pswitch_1a
    const/high16 v0, -0x80000000

    return v0

    :pswitch_1d
    const v0, 0x7ffffffd

    return v0

    :pswitch_21
    const v0, 0x7ffffffe

    return v0

    :pswitch_25
    const v0, 0x7fffffff

    return v0

    :cond_29
    const v0, -0x7ffffffe

    return v0

    :cond_2d
    const v0, -0x7fffffff

    return v0

    nop

    :pswitch_data_32
    .packed-switch 0xc
        :pswitch_25
        :pswitch_21
        :pswitch_1d
        :pswitch_1a
        :pswitch_16
        :pswitch_12
    .end packed-switch
.end method

.method public final p()Lah/r;
    .registers 7

    iget-object v0, p0, Lng/c;->h:Lah/r;

    if-eqz v0, :cond_14

    iget-wide v1, p0, Lng/c;->g:J

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->i:Lah/v1;

    iget-wide v3, v3, Lah/v1;->e:J

    cmp-long v5, v1, v3

    if-ltz v5, :cond_14

    return-object v0

    :cond_14
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1, p0}, Lah/v1;->k(Lng/c;)Lah/r;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, v1, Lah/v1;->e:J

    iput-wide v0, p0, Lng/c;->g:J

    iput-object v2, p0, Lng/c;->h:Lah/r;

    return-object v2
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lng/c;->b:Ljava/lang/String;

    const-string v1, "CAT\'"

    const-string v2, "\'"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

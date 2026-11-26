###### Class a0.e (a0.e)
.class public final La0/e;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "La0/e;",
            ">;"
        }
    .end annotation
.end field

.field public b:I

.field public c:Z

.field public final d:La0/h;

.field public final e:La0/e$a;

.field public f:La0/e;

.field public g:I

.field public h:I

.field public i:Ly/f;


# direct methods
.method public constructor <init>(La0/h;La0/e$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, La0/e;->a:Ljava/util/HashSet;

    const/4 v0, 0x0

    iput v0, p0, La0/e;->g:I

    const/high16 v0, -0x80000000

    iput v0, p0, La0/e;->h:I

    iput-object p1, p0, La0/e;->d:La0/h;

    iput-object p2, p0, La0/e;->e:La0/e$a;

    return-void
.end method


# virtual methods
.method public final a(La0/e;I)V
    .registers 5

    const/high16 v0, -0x80000000

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, La0/e;->b(La0/e;IIZ)Z

    return-void
.end method

.method public final b(La0/e;IIZ)Z
    .registers 6

    const/4 v0, 0x1

    if-nez p1, :cond_7

    invoke-virtual {p0}, La0/e;->j()V

    return v0

    :cond_7
    if-nez p4, :cond_11

    invoke-virtual {p0, p1}, La0/e;->i(La0/e;)Z

    move-result p4

    if-nez p4, :cond_11

    const/4 p1, 0x0

    return p1

    :cond_11
    iput-object p1, p0, La0/e;->f:La0/e;

    iget-object p4, p1, La0/e;->a:Ljava/util/HashSet;

    if-nez p4, :cond_1e

    new-instance p4, Ljava/util/HashSet;

    invoke-direct {p4}, Ljava/util/HashSet;-><init>()V

    iput-object p4, p1, La0/e;->a:Ljava/util/HashSet;

    :cond_1e
    iget-object p1, p0, La0/e;->f:La0/e;

    iget-object p1, p1, La0/e;->a:Ljava/util/HashSet;

    if-eqz p1, :cond_27

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_27
    iput p2, p0, La0/e;->g:I

    iput p3, p0, La0/e;->h:I

    return v0
.end method

.method public final c(ILb0/o;Ljava/util/ArrayList;)V
    .registers 6

    iget-object v0, p0, La0/e;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La0/e;

    iget-object v1, v1, La0/e;->d:La0/h;

    invoke-static {v1, p1, p3, p2}, Lb0/i;->a(La0/h;ILjava/util/ArrayList;Lb0/o;)Lb0/o;

    goto :goto_8

    :cond_1a
    return-void
.end method

.method public final d()I
    .registers 2

    iget-boolean v0, p0, La0/e;->c:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    iget v0, p0, La0/e;->b:I

    return v0
.end method

.method public final e()I
    .registers 4

    iget-object v0, p0, La0/e;->d:La0/h;

    iget v0, v0, La0/h;->i0:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    iget v0, p0, La0/e;->h:I

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_1b

    iget-object v2, p0, La0/e;->f:La0/e;

    if-eqz v2, :cond_1b

    iget-object v2, v2, La0/e;->d:La0/h;

    iget v2, v2, La0/h;->i0:I

    if-ne v2, v1, :cond_1b

    return v0

    :cond_1b
    iget v0, p0, La0/e;->g:I

    return v0
.end method

.method public final f()La0/e;
    .registers 4

    iget-object v0, p0, La0/e;->e:La0/e$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    iget-object v2, p0, La0/e;->d:La0/h;

    packed-switch v1, :pswitch_data_24

    new-instance v1, Ljava/lang/AssertionError;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1

    :pswitch_15
    iget-object v0, v2, La0/h;->K:La0/e;

    return-object v0

    :pswitch_18
    iget-object v0, v2, La0/h;->J:La0/e;

    return-object v0

    :pswitch_1b
    iget-object v0, v2, La0/h;->M:La0/e;

    return-object v0

    :pswitch_1e
    iget-object v0, v2, La0/h;->L:La0/e;

    return-object v0

    :pswitch_21
    const/4 v0, 0x0

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_21
        :pswitch_21
        :pswitch_21
        :pswitch_21
    .end packed-switch
.end method

.method public final g()Z
    .registers 4

    iget-object v0, p0, La0/e;->a:Ljava/util/HashSet;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La0/e;

    invoke-virtual {v2}, La0/e;->f()La0/e;

    move-result-object v2

    invoke-virtual {v2}, La0/e;->h()Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_22
    return v1
.end method

.method public final h()Z
    .registers 2

    iget-object v0, p0, La0/e;->f:La0/e;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final i(La0/e;)Z
    .registers 12

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    iget-object v1, p1, La0/e;->d:La0/h;

    iget-object p1, p1, La0/e;->e:La0/e$a;

    sget-object v2, La0/e$a;->e:La0/e$a;

    iget-object v3, p0, La0/e;->e:La0/e$a;

    const/4 v4, 0x1

    if-ne p1, v3, :cond_1d

    if-ne v3, v2, :cond_1c

    iget-boolean p1, v1, La0/h;->E:Z

    if-eqz p1, :cond_1b

    iget-object p1, p0, La0/e;->d:La0/h;

    iget-boolean p1, p1, La0/h;->E:Z

    if-nez p1, :cond_1c

    :cond_1b
    return v0

    :cond_1c
    return v4

    :cond_1d
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    sget-object v6, La0/e$a;->c:La0/e$a;

    sget-object v7, La0/e$a;->a:La0/e$a;

    sget-object v8, La0/e$a;->h:La0/e$a;

    sget-object v9, La0/e$a;->g:La0/e$a;

    packed-switch v5, :pswitch_data_72

    new-instance p1, Ljava/lang/AssertionError;

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :pswitch_36
    if-eq p1, v2, :cond_3d

    if-eq p1, v9, :cond_3d

    if-eq p1, v8, :cond_3d

    return v4

    :cond_3d
    return v0

    :pswitch_3e
    if-eq p1, v7, :cond_44

    if-ne p1, v6, :cond_43

    goto :goto_44

    :cond_43
    return v4

    :cond_44
    :goto_44
    return v0

    :pswitch_45
    sget-object v2, La0/e$a;->b:La0/e$a;

    if-eq p1, v2, :cond_50

    sget-object v2, La0/e$a;->d:La0/e$a;

    if-ne p1, v2, :cond_4e

    goto :goto_50

    :cond_4e
    const/4 v2, 0x0

    goto :goto_51

    :cond_50
    :goto_50
    const/4 v2, 0x1

    :goto_51
    instance-of v1, v1, La0/k;

    if-eqz v1, :cond_5c

    if-nez v2, :cond_5b

    if-ne p1, v8, :cond_5a

    goto :goto_5b

    :cond_5a
    return v0

    :cond_5b
    :goto_5b
    return v4

    :cond_5c
    return v2

    :pswitch_5d
    if-eq p1, v7, :cond_64

    if-ne p1, v6, :cond_62

    goto :goto_64

    :cond_62
    const/4 v2, 0x0

    goto :goto_65

    :cond_64
    :goto_64
    const/4 v2, 0x1

    :goto_65
    instance-of v1, v1, La0/k;

    if-eqz v1, :cond_70

    if-nez v2, :cond_6f

    if-ne p1, v9, :cond_6e

    goto :goto_6f

    :cond_6e
    return v0

    :cond_6f
    :goto_6f
    return v4

    :cond_70
    return v2

    :pswitch_71
    return v0

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_71
        :pswitch_5d
        :pswitch_45
        :pswitch_5d
        :pswitch_45
        :pswitch_3e
        :pswitch_36
        :pswitch_71
        :pswitch_71
    .end packed-switch
.end method

.method public final j()V
    .registers 3

    iget-object v0, p0, La0/e;->f:La0/e;

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    iget-object v0, v0, La0/e;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_1a

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, La0/e;->f:La0/e;

    iget-object v0, v0, La0/e;->a:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, La0/e;->f:La0/e;

    iput-object v1, v0, La0/e;->a:Ljava/util/HashSet;

    :cond_1a
    iput-object v1, p0, La0/e;->a:Ljava/util/HashSet;

    iput-object v1, p0, La0/e;->f:La0/e;

    const/4 v0, 0x0

    iput v0, p0, La0/e;->g:I

    const/high16 v1, -0x80000000

    iput v1, p0, La0/e;->h:I

    iput-boolean v0, p0, La0/e;->c:Z

    iput v0, p0, La0/e;->b:I

    return-void
.end method

.method public final k()V
    .registers 3

    iget-object v0, p0, La0/e;->i:Ly/f;

    if-nez v0, :cond_e

    new-instance v0, Ly/f;

    sget-object v1, Ly/f$a;->a:Ly/f$a;

    invoke-direct {v0, v1}, Ly/f;-><init>(Ly/f$a;)V

    iput-object v0, p0, La0/e;->i:Ly/f;

    return-void

    :cond_e
    invoke-virtual {v0}, Ly/f;->c()V

    return-void
.end method

.method public final l(I)V
    .registers 2

    iput p1, p0, La0/e;->b:I

    const/4 p1, 0x1

    iput-boolean p1, p0, La0/e;->c:Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, La0/e;->d:La0/h;

    iget-object v1, v1, La0/h;->j0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, La0/e;->e:La0/e$a;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class a0.e.a (a0.e$a)
.class public final enum La0/e$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "La0/e$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:La0/e$a;

.field public static final enum b:La0/e$a;

.field public static final enum c:La0/e$a;

.field public static final enum d:La0/e$a;

.field public static final enum e:La0/e$a;

.field public static final enum f:La0/e$a;

.field public static final enum g:La0/e$a;

.field public static final enum h:La0/e$a;

.field public static final synthetic i:[La0/e$a;


# direct methods
.method static constructor <clinit>()V
    .registers 19

    new-instance v0, La0/e$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, La0/e$a;

    const-string v3, "LEFT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, La0/e$a;->a:La0/e$a;

    new-instance v3, La0/e$a;

    const-string v5, "TOP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, La0/e$a;->b:La0/e$a;

    new-instance v5, La0/e$a;

    const-string v7, "RIGHT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, La0/e$a;->c:La0/e$a;

    new-instance v7, La0/e$a;

    const-string v9, "BOTTOM"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, La0/e$a;->d:La0/e$a;

    new-instance v9, La0/e$a;

    const-string v11, "BASELINE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, La0/e$a;->e:La0/e$a;

    new-instance v11, La0/e$a;

    const-string v13, "CENTER"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v11, La0/e$a;->f:La0/e$a;

    new-instance v13, La0/e$a;

    const-string v15, "CENTER_X"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v13, La0/e$a;->g:La0/e$a;

    new-instance v15, La0/e$a;

    const/16 v17, 0x7

    const-string v2, "CENTER_Y"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v15, La0/e$a;->h:La0/e$a;

    const/16 v2, 0x9

    new-array v2, v2, [La0/e$a;

    aput-object v0, v2, v16

    aput-object v1, v2, v18

    aput-object v3, v2, v6

    aput-object v5, v2, v8

    aput-object v7, v2, v10

    aput-object v9, v2, v12

    aput-object v11, v2, v14

    aput-object v13, v2, v17

    aput-object v15, v2, v4

    sput-object v2, La0/e$a;->i:[La0/e$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)La0/e$a;
    .registers 2

    const-class v0, La0/e$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, La0/e$a;

    return-object p0
.end method

.method public static values()[La0/e$a;
    .registers 1

    sget-object v0, La0/e$a;->i:[La0/e$a;

    invoke-virtual {v0}, [La0/e$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La0/e$a;

    return-object v0
.end method

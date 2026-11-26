###### Class a3.f (a3.f)
.class public final La3/f;
.super Lvd/m;


# instance fields
.field public final a:La3/b;

.field public b:Z


# direct methods
.method public constructor <init>(Lvd/g0;La3/b;)V
    .registers 3

    invoke-direct {p0, p1}, Lvd/m;-><init>(Lvd/g0;)V

    iput-object p2, p0, La3/f;->a:La3/b;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 3

    :try_start_0
    invoke-super {p0}, Lvd/m;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    const/4 v1, 0x1

    iput-boolean v1, p0, La3/f;->b:Z

    iget-object v1, p0, La3/f;->a:La3/b;

    invoke-virtual {v1, v0}, La3/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final flush()V
    .registers 3

    :try_start_0
    invoke-super {p0}, Lvd/m;->flush()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    const/4 v1, 0x1

    iput-boolean v1, p0, La3/f;->b:Z

    iget-object v1, p0, La3/f;->a:La3/b;

    invoke-virtual {v1, v0}, La3/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final write(Lvd/e;J)V
    .registers 5

    iget-boolean v0, p0, La3/f;->b:Z

    if-eqz v0, :cond_8

    invoke-virtual {p1, p2, p3}, Lvd/e;->skip(J)V

    return-void

    :cond_8
    :try_start_8
    invoke-super {p0, p1, p2, p3}, Lvd/m;->write(Lvd/e;J)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p1

    const/4 p2, 0x1

    iput-boolean p2, p0, La3/f;->b:Z

    iget-object p2, p0, La3/f;->a:La3/b;

    invoke-virtual {p2, p1}, La3/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

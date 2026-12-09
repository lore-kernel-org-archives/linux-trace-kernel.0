Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828540;
	b=1tTeY1rj2yd2A7cCwy0V1Z+q4TvCKtNZh87D/2muLJBNfBz2AyoEuJ/4dl7xjFihdr+d
	 6wyh/v8QJbhFiKwuhoBYeX7//J2c0TriZoJqj67YFCpPzdlrtWkqf4IlZNsMXRxx65M9s
	 PAnL9n5WZRkZz7yk4pCR8YFxXhUs8YoeRdhLfC3lqakV2eokH0bhxvdYjlf9OyOzyJD+e
	 jDottvRZwktgl48vP5LOZWn1JS4TYzTbgEiAQhHApyu8qweB34E+0Gizo559WWKIo4+Gc
	 3KfSlSARgntDaFy9yfc6lQwN8gavpgptoxloVKvZ0/pl+3FVzeQ7WSXUoYY5v3DrHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828540;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=2c9kHOjmz8l6SI6UzTfMAS/fVahzkDLfBvd3kdgmqiE=;
	b=wXzGgtEqjZDjNfHKFm/GXk0qVLeBrU8VNpJATPgSdplS0gVm8pet1t11cXNcRfohXLwu
	 7AsRs2O0phJUOic0M2UmL98YPQHmjkgIsG+d1kMMotFbsbcJnjzw7yFz2FEm0tQzqjaFH
	 wtHnrokC/ODf+LaurCbWsXJqO9CQKrXKce9V7gfyjTdp/Kzy/hDMYOjW7H40MaX8M3IJt
	 jo49IuursTN9NQ1JZtItRIPPQIfVSb5kfB6T8UrULYg4Z/XI+VDAf8VWupp63LivcYXr6
	 D+KcrJ3PrsjcxBkDCYUj7F5/LvEprc/i+Q8OawynpEca82j90JrRBT82J4Uuht8ZSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heWv8e+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1E9606A32F;
	Wed,  9 Dec 2026 15:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=heWv8e+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D612F1F0092B;
	Wed,  9 Dec 2026 15:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828540;
	bh=2c9kHOjmz8l6SI6UzTfMAS/fVahzkDLfBvd3kdgmqiE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=heWv8e+euD2TgzOkz2TDR20CdCDjNuaVzG8AuBQFklje2LB/uzpBuDIqixznJjcFL
	 c8YRYO3lEI0s68FGEDnhRw4CCdYm9xkYfQNi4ITmxjjEeah96ysEoja+rq9/l8swdd
	 q6G2JWl+tLmn5HDBFapx5ZuIeLieyKskfHrafDcwWE7Bkd8HEksJUdYSkKsLG1fIkM
	 1g6h/iwNhbw5qoo0luTX1ti9R+MOqcLFFpSaASuuynVaaAX5bZG7XQvfrdJEK5VE1X
	 jpB1bw17tKlf/n0ZZFOPTHGSXT3q9Z99q9dI9zI9MQC0Ckfh19DpEm1W97N/XvZ1eI
	 P45eeYu5tPqHQ==
Message-ID: <95d12d628373bf04ce8e6e0c9a0063b05b06031a.camel@kernel.org>
Subject: Re: [PATCH v3 1/2] filelock: don't hand out a delegation that was
 just recalled
From: Jeff Layton <jlayton@kernel.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, mjguzik@gmail.com, dai.ngo@oracle.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 10:02:13 -0500
In-Reply-To: <20261209122806.87651-2-dennylin0707@gmail.com>
References: <20261209122806.87651-1-dennylin0707@gmail.com>
	 <20261209122806.87651-2-dennylin0707@gmail.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 12:28 +0000, Hungyu Lin wrote:
> unlink(), rename(), chmod() and the like get -EWOULDBLOCK from
> try_break_deleg() when the file is delegated, drop their locks, wait in
> break_deleg_wait() until the delegation is gone and start over. Nothing
> keeps a new delegation from being set on the inode in the meantime.
>=20
> With F_SETDELEG the owner of a file can do that from userspace: remove
> the delegation when it is recalled and request it again right away. The
> new delegation was never broken, so it has no break time and its holder
> is not signalled, and __break_lease() keeps waiting for it. unlink(),
> rename(), chmod() and chown() of the file then hang for as long as the
> new delegation is kept, no matter who calls them and what
> lease-break-time is set to. A delegation on a directory does the same
> to a create in that directory.
>=20
> nfsd does not hand out a delegation on a file again for a while after
> it had to recall one, and keeps track of that by itself. Do the same for
> F_SETDELEG with a lease manager of its own: its ->lm_break notes the
> inode in a pair of bloom filters, like blocked_delegations in nfsd, and
> its ->lm_open_conflict refuses a new delegation on a noted inode with
> -EAGAIN for one to two lease break times. Both are called with flc_lock
> held, so a delegation that is set while the recall is going on cannot
> get past the check. A holder that changes the delegation it already
> has, for example to downgrade it, is not refused.
>=20
> __break_lease(), generic_add_lease(), struct file_lock_context,
> F_SETLEASE and nfsd are not changed. A holder that returned its
> delegation at once is refused as well until the time is over. As in
> nfsd, the bloom filters can refuse an inode that was not recalled, and
> a user who causes many recalls can fill them up, so that F_SETDELEG
> fails with -EAGAIN for everyone until they are cleared.
>=20
> The block is per inode and per recall. It does not cover holders that
> take turns on several inodes of one operation and let their delegations
> time out each time, like the four that vfs_rename() can wait for; each
> turn costs them a lease break time. Nor does it cover the owner of a
> directory who keeps putting a new file with a new delegation under a
> name that a rename waits for, until the bloom filters fill up.
>=20
> Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  fs/locks.c | 110 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 110 insertions(+)
>=20
> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec05..5a3aef8c7519 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -61,6 +61,7 @@
>  #include <linux/rcupdate.h>
>  #include <linux/pid_namespace.h>
>  #include <linux/hashtable.h>
> +#include <linux/jhash.h>
>  #include <linux/percpu.h>
>  #include <linux/sysctl.h>
> =20
> @@ -641,6 +642,113 @@ static const struct lease_manager_operations lease_=
manager_ops =3D {
>  	.lm_open_conflict =3D lease_open_conflict,
>  };
> =20
> +/*
> + * Like nfsd, don't hand out a delegation that is set with F_SETDELEG
> + * again straight away after one on the same inode was recalled. The
> + * recalled inodes are kept in a pair of bloom filters, one for the
> + * current lease break time and one for the one before.
> + */
> +#define DELEG_BLOCK_BITS	1024
> +
> +static DEFINE_SPINLOCK(deleg_block_lock);
> +static struct deleg_bloom {
> +	u64		period;
> +	int		new;
> +	DECLARE_BITMAP(set[2], DELEG_BLOCK_BITS);
> +} deleg_block;
> +
> +static u32 deleg_block_hash(struct inode *inode)
> +{
> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino), inode->i_generation,
> +			    hash_ptr(inode->i_sb, 32));
> +}

Is that unique enough? Consider btrfs subvolumes, which could have
conflicts here. OTOH, false positives are no big deal so this is
probably fine to start.

Still, it might be better to generate a filehandle and just have a
generic filehandle generation routine if that doesn't work for some
reason (we may already have that in the exportfs code).
=20
> +
> +static bool deleg_block_test(unsigned long *set, u32 hash)
> +{
> +	return test_bit(hash % DELEG_BLOCK_BITS, set) &&
> +	       test_bit((hash >> 10) % DELEG_BLOCK_BITS, set) &&
> +	       test_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
> +}
> +
> +static void deleg_block_age(int break_time)
> +{
> +	u64 period =3D div_u64(ktime_get_seconds(), break_time);
> +
> +	if (period =3D=3D deleg_block.period)
> +		return;
> +	if (period =3D=3D deleg_block.period + 1) {
> +		deleg_block.new =3D !deleg_block.new;
> +		bitmap_zero(deleg_block.set[deleg_block.new], DELEG_BLOCK_BITS);
> +	} else {
> +		bitmap_zero(deleg_block.set[0], DELEG_BLOCK_BITS);
> +		bitmap_zero(deleg_block.set[1], DELEG_BLOCK_BITS);
> +	}
> +	deleg_block.period =3D period;
> +}
> +
> +static void deleg_block_add(struct inode *inode)
> +{
> +	int break_time =3D READ_ONCE(lease_break_time);
> +	u32 hash =3D deleg_block_hash(inode);
> +	unsigned long *set;
> +
> +	if (break_time <=3D 0)
> +		return;
> +	spin_lock(&deleg_block_lock);
> +	deleg_block_age(break_time);
> +	set =3D deleg_block.set[deleg_block.new];
> +	__set_bit(hash % DELEG_BLOCK_BITS, set);
> +	__set_bit((hash >> 10) % DELEG_BLOCK_BITS, set);
> +	__set_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
> +	spin_unlock(&deleg_block_lock);
> +}
> +
> +static bool deleg_blocked(struct inode *inode)
> +{
> +	int break_time =3D READ_ONCE(lease_break_time);
> +	u32 hash =3D deleg_block_hash(inode);
> +	bool blocked;
> +
> +	if (break_time <=3D 0)
> +		return false;
> +	spin_lock(&deleg_block_lock);
> +	deleg_block_age(break_time);
> +	blocked =3D deleg_block_test(deleg_block.set[0], hash) ||
> +		  deleg_block_test(deleg_block.set[1], hash);
> +	spin_unlock(&deleg_block_lock);
> +	return blocked;
> +}
> +
> +static bool
> +deleg_break_callback(struct file_lease *fl)
> +{
> +	deleg_block_add(file_inode(fl->c.flc_file));
> +	return lease_break_callback(fl);
> +}
> +
> +static int
> +deleg_open_conflict(struct file *filp, const int arg)
> +{
> +	struct inode *inode =3D file_inode(filp);
> +	struct file_lock_context *ctx =3D locks_inode_context(inode);
> +	struct file_lease *fl;
> +
> +	list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
> +		if (fl->c.flc_file =3D=3D filp)
> +			return lease_open_conflict(filp, arg);
> +	if (deleg_blocked(inode))
> +		return -EAGAIN;
> +	return lease_open_conflict(filp, arg);
> +}
> +
> +static const struct lease_manager_operations deleg_manager_ops =3D {
> +	.lm_break =3D deleg_break_callback,
> +	.lm_change =3D lease_modify,
> +	.lm_setup =3D lease_setup,
> +	.lm_open_conflict =3D deleg_open_conflict,
> +};
> +
>  /*
>   * Initialize a lease, use the default lock manager operations
>   */
> @@ -2157,6 +2265,8 @@ static int do_fcntl_add_lease(unsigned int fd, stru=
ct file *filp, unsigned int f
>  	fl =3D lease_alloc(filp, flavor, arg);
>  	if (IS_ERR(fl))
>  		return PTR_ERR(fl);
> +	if (flavor =3D=3D FL_DELEG)
> +		fl->fl_lmops =3D &deleg_manager_ops;
> =20
>  	new =3D fasync_alloc();
>  	if (!new) {


I do like this approach better overall.=20

One other thing you could consider is to lift the bloom filter code
from nfsd into common infrastructure and use it for both nfsd and this.
That could go into unified infrastructure and then you might not need
to do this with new lease_manager_operations.

That would give you unified delegation handling, but you'd need to work
it out so that both callers give you the same hash. Doing everything
with filehandles would probably make that simpler.

Sashiko also has some comments here that should be addressed, so you
probably will want to send a v4 either way.

Cheers,
--=20
Jeff Layton <jlayton@kernel.org>

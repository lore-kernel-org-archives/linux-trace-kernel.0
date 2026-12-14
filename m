Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252898;
	b=ddyHFu7by9imeWY9eNh/utd55okzyN/n4wYELE0wcbjfgO4Hyxzq892GfjDPbWvpaad7
	 hNA3VZea/B27G14BXFJo9cJRxHdMEnO2YhFYwFr3JtTW07OlppTG84vyvwSRwFOtx9Pqk
	 xU+83yOj8Gn+0Pga9NqWL3vB+U875cgfy3t9hHcKCUNCSxSUxQXo2viPkpcElVxsWlsDR
	 XmF6D4t2ReSHY19r7LjF8UnG1IFIYuMYumQreMv5mSjf3a6ndmw67Jhsua6UiVZeEo9gd
	 ND28eYQuFUtOv9vIk2IXk12JVbmo5NndQoNrI8iF83u3VohMQcuYRjL06Cz9fvOpPVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252898;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QPI1nKfDwUdl0x4MsMAVPVNIrsCUd6tBr5qxY0gM0Qk=;
	b=TsPaoxx2uVb2R+fb1ikERXECC64U67cqT9o0Z0lX6p93vdV6pzq7Vc2YaHyX1nc2IdsZ
	 iIAvON6Z5RFyfvzEaVoJVP/pc5LqEvqNQXBmm/q/DXwc8Kd8OxJG7ItjC0+gg1mA9wq0l
	 0DisVHs7SmfjpM64yDrIRnqYQdxmPWnZViNgSBssr+QQabV+ynWTFQeB6FThqfyL4SQev
	 JnUtEd221yREVacur7MJ/5X/BdBC9EptnhHbUoGmHq/639HEFa+DEKXpTB7gSlzFHu8iG
	 KenlU9cjx4iFB5o7oQm0jsXgv4eMPppUlNBkjKGpQFOAxTmh9JdW84UcUBDZTL9NXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJ4b2PnM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AB4606A331;
	Mon, 14 Dec 2026 12:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJ4b2PnM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB07B1F00936;
	Mon, 14 Dec 2026 12:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252897;
	bh=QPI1nKfDwUdl0x4MsMAVPVNIrsCUd6tBr5qxY0gM0Qk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KJ4b2PnMrFw+AC7c+iCJbhOcASFtpa26KMuHlYHhz+2LO3PPGHDOgiQGVuTxYv4SA
	 akhql4UKHD96jTgXtQGAZODVL/iG9h5dCNT0YdMa235Ql508NmiCYFHiFqNw2pRoo1
	 SCZ5Ur6eL4l+mfzkq3K5XDjrvSFU2MpX9DpgQ0JJBGOxc1ukMxuJwN3aaHSB4HxbVZ
	 XQEPhxFLDkgl9bfLd9f5yNAHnfGND1amyeVClWbO97+7Z34oXWZR+/O3aEgTYqHroT
	 zX4jF+f9JJoDfaUeiPgbTbwHbH2ajaVoQ/ZD5wz1N1a8Iq/osAzERkWA53zgR0fx6M
	 F0BIvigm2wlpQ==
Message-ID: <c24c7682ce79bb8e60810c78e4234304a51720a9.camel@kernel.org>
Subject: Re: [PATCH v4 1/2] filelock: don't hand out a delegation that was
 just recalled
From: Jeff Layton <jlayton@kernel.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, mjguzik@gmail.com, dai.ngo@oracle.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 07:54:54 -0500
In-Reply-To: <20261210234108.29596-2-dennylin0707@gmail.com>
References: <20261210234108.29596-1-dennylin0707@gmail.com>
	 <20261210234108.29596-2-dennylin0707@gmail.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-10 at 23:41 +0000, Hungyu Lin wrote:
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
> -EAGAIN for two to four lease break times. Both are called with flc_lock
> held, so a delegation that is set while the recall is going on cannot
> get past the check. A holder that changes the delegation it already
> has, for example to downgrade it, is not refused.
>=20
> The breaker can wait for more than a lease break time. Its timer can
> fire late, and when a recalled delegation goes away after its break
> time, __break_lease() gives the next one on the inode another lease
> break time. So the inode is noted again when a recalled delegation is
> given up (->lm_change) or times out (->lm_breaker_timedout). A
> delegation whose file is closed goes away without the lease manager,
> which is why the block is two lease break times at least.
>=20
> __break_lease(), generic_add_lease(), struct file_lock_context,
> F_SETLEASE and nfsd are not changed. A holder that returned its
> delegation at once is refused as well until the time is over. As in
> nfsd, the bloom filters can refuse an inode that was not recalled, and
> a user who causes many recalls can fill them up, so that F_SETDELEG
> fails with -EAGAIN for everyone until they are cleared.
>=20
> The block is per inode. It does not cover the owner of a directory who
> keeps putting a new file with a new delegation under a name that a
> rename waits for, until the bloom filters fill up. Nor does it cover a
> holder with several delegations on the inode who closes them one after
> the other, each after its break time, so that the breaker waits longer
> than the block, and then races the breaker for a new one. Recalls of
> nfsd delegations are not noted either.
>=20
> Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  fs/locks.c | 136 +++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 136 insertions(+)
>=20
> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec05..c6c5558e7e49 100644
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
> @@ -641,6 +642,139 @@ static const struct lease_manager_operations lease_=
manager_ops =3D {
>  =09.lm_open_conflict =3D lease_open_conflict,
>  };
> =20
> +/*
> + * Like nfsd, don't hand out a delegation that is set with F_SETDELEG
> + * again straight away after one on the same inode was recalled. The
> + * recalled inodes are kept in a pair of bloom filters, one for the
> + * current two lease break times and one for the two before.
> + */
> +#define DELEG_BLOCK_BITS=091024
> +
> +static DEFINE_SPINLOCK(deleg_block_lock);
> +static struct deleg_bloom {
> +=09int=09=09entries, old_entries;
> +=09time64_t=09swap_time;
> +=09int=09=09new;
> +=09DECLARE_BITMAP(set[2], DELEG_BLOCK_BITS);
> +} deleg_block;
> +
> +static u32 deleg_block_hash(struct inode *inode)
> +{
> +=09return jhash_3words(lower_32_bits(inode->i_ino),
> +=09=09=09    upper_32_bits(inode->i_ino), inode->i_generation,
> +=09=09=09    inode->i_sb->s_dev);
> +}
> +
> +static bool deleg_block_test(unsigned long *set, u32 hash)
> +{
> +=09return test_bit(hash % DELEG_BLOCK_BITS, set) &&
> +=09       test_bit((hash >> 10) % DELEG_BLOCK_BITS, set) &&
> +=09       test_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
> +}
> +

The more I think about this, the more I think we need to unify the
bloom filters. Would you be amenable to lifting the bloom filter code
out of nfsd and into the filelock code?=20

> +static void deleg_block_age(int break_time)
> +{
> +=09time64_t interval =3D 2 * (time64_t)break_time;
> +=09time64_t age =3D ktime_get_seconds() - deleg_block.swap_time;
> +
> +=09if (age < interval)
> +=09=09return;
> +=09if (age < 2 * interval) {
> +=09=09deleg_block.entries -=3D deleg_block.old_entries;
> +=09=09deleg_block.old_entries =3D deleg_block.entries;
> +=09=09deleg_block.new =3D !deleg_block.new;
> +=09=09bitmap_zero(deleg_block.set[deleg_block.new], DELEG_BLOCK_BITS);
> +=09=09deleg_block.swap_time +=3D interval;
> +=09} else {
> +=09=09deleg_block.entries =3D 0;
> +=09=09deleg_block.old_entries =3D 0;
> +=09=09bitmap_zero(deleg_block.set[0], DELEG_BLOCK_BITS);
> +=09=09bitmap_zero(deleg_block.set[1], DELEG_BLOCK_BITS);
> +=09}
> +}
> +
> +static void deleg_block_add(struct inode *inode)
> +{
> +=09int break_time =3D READ_ONCE(lease_break_time);
> +=09u32 hash =3D deleg_block_hash(inode);
> +=09unsigned long *set;
> +
> +=09if (break_time <=3D 0)
> +=09=09return;
> +=09spin_lock(&deleg_block_lock);
> +=09deleg_block_age(break_time);
> +=09if (!deleg_block.entries)
> +=09=09deleg_block.swap_time =3D ktime_get_seconds();
> +=09set =3D deleg_block.set[deleg_block.new];
> +=09__set_bit(hash % DELEG_BLOCK_BITS, set);
> +=09__set_bit((hash >> 10) % DELEG_BLOCK_BITS, set);
> +=09__set_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
> +=09deleg_block.entries++;
> +=09spin_unlock(&deleg_block_lock);
> +}
> +
> +static bool deleg_blocked(struct inode *inode)
> +{
> +=09int break_time =3D READ_ONCE(lease_break_time);
> +=09u32 hash;
> +=09bool blocked;
> +
> +=09if (break_time <=3D 0 || !READ_ONCE(deleg_block.entries))
> +=09=09return false;
> +=09hash =3D deleg_block_hash(inode);
> +=09spin_lock(&deleg_block_lock);
> +=09deleg_block_age(break_time);
> +=09blocked =3D deleg_block_test(deleg_block.set[0], hash) ||
> +=09=09  deleg_block_test(deleg_block.set[1], hash);
> +=09spin_unlock(&deleg_block_lock);
> +=09return blocked;
> +}
> +
> +static bool
> +deleg_break_callback(struct file_lease *fl)
> +{
> +=09deleg_block_add(file_inode(fl->c.flc_file));
> +=09return lease_break_callback(fl);
> +}
> +
> +static int
> +deleg_change(struct file_lease *fl, int arg, struct list_head *dispose)
> +{
> +=09if (arg =3D=3D F_UNLCK && lease_breaking(fl))
> +=09=09deleg_block_add(file_inode(fl->c.flc_file));
> +=09return lease_modify(fl, arg, dispose);
> +}
> +
> +static bool
> +deleg_breaker_timedout(struct file_lease *fl)
> +{
> +=09deleg_block_add(file_inode(fl->c.flc_file));
> +=09return true;
> +}
> +
> +static int
> +deleg_open_conflict(struct file *filp, const int arg)
> +{
> +=09struct inode *inode =3D file_inode(filp);
> +=09struct file_lock_context *ctx =3D locks_inode_context(inode);
> +=09struct file_lease *fl;
> +
> +=09list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
> +=09=09if (fl->c.flc_file =3D=3D filp)
> +=09=09=09return lease_open_conflict(filp, arg);
> +=09if (deleg_blocked(inode))
> +=09=09return -EAGAIN;
> +=09return lease_open_conflict(filp, arg);
> +}
> +
> +static const struct lease_manager_operations deleg_manager_ops =3D {
> +=09.lm_break =3D deleg_break_callback,
> +=09.lm_change =3D deleg_change,
> +=09.lm_setup =3D lease_setup,
> +=09.lm_open_conflict =3D deleg_open_conflict,
> +=09.lm_breaker_timedout =3D deleg_breaker_timedout,
> +};
> +
>  /*
>   * Initialize a lease, use the default lock manager operations
>   */
> @@ -2157,6 +2291,8 @@ static int do_fcntl_add_lease(unsigned int fd, stru=
ct file *filp, unsigned int f
>  =09fl =3D lease_alloc(filp, flavor, arg);
>  =09if (IS_ERR(fl))
>  =09=09return PTR_ERR(fl);
> +=09if (flavor =3D=3D FL_DELEG)
> +=09=09fl->fl_lmops =3D &deleg_manager_ops;
> =20
>  =09new =3D fasync_alloc();
>  =09if (!new) {


--=20
Jeff Layton <jlayton@kernel.org>

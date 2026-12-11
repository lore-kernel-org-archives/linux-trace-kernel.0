Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947406;
	b=gB5LzS7g2jimusMXUHK9nUfuqpSqeS9kDRY0/oxLQMN8QJZTY3UMbbaQQzReBz4PpHcb
	 oQ0Y3idQdOmRzD3DhB95LyHi+gW6t/52gkbGjXExGYrOZmgqYhfx4F3oErKqeXcltcswb
	 +stVMl+WyBrxjiKujZsr4Q/mbedjms68Q2yq1MdeVMGo0gb16G5/wP/yFhA/3nigf+LG3
	 ostf1NuhBvUqfqByMOJXkDXcII0Yxm2koSyVGhX7xmlXxaHjiwwl1zLOhmEFcv6KAFj2P
	 cvrMCz1U/Hg1taknXtZv7aFh6C6U1fvQ4YOok3I5z7xMpHfDDc5rS2B+nbSSVMoUw0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P45KLZnhEwjAKDOCdcDdwFyr7mJiut2OfKQ9249m/y4=;
	b=3OYCV0h9C3J1BIgJJxdXBCnK6+WpGP3ZJ86pfekwS8O3MbUCCMVXOQubfRCACeu5rBqx
	 N5TdRYp+X3ctAXx0he9jK/64331+XZ+umniRbleaUTgobJItBTjk5OFYqb2iBYiPZtWIc
	 a1hPtijJUxYip3Bbc0ezbEhMT2Oi+svaq8UBeHNSuLJ8Fn4DFkI7zouVFpTr86MQKkxFp
	 Kd33ICsgGfOoLLLJ5sABXKkjHiQU+/mWsfI5ugPKgm0VuLeFdp9K0+90gFSKWxr9AkEtJ
	 B1qTCsVVUSClUSs1p6BNZGq2Tc7iCcU0cfDvWlJpYUsiqYcjIfyPUZB5CvyfOEHjhzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cO+s5Eap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C08606A31D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cO+s5Eap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2391F0093B;
	Fri, 11 Dec 2026 00:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947406;
	bh=P45KLZnhEwjAKDOCdcDdwFyr7mJiut2OfKQ9249m/y4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cO+s5EapsnCJEh/BS4xdfGIzFLL2aBoI35P0LYxruEuTM796JRl3ZAPc04lHGWcbU
	 4cxzpuc9LQjs8+I/OsRWcdtpLe+V55awIhF8xXsw6ab/ZUcv68SSqMPn745dynwlod
	 GIsrlp3+R7V1Z/eLPb91eqQgUXGpfJPkSe+MM6QESOnRm+bp6UrrImMTVu4gkTLBah
	 9Rt2b99epHVgYvHLkE0S0XxFa6vLUQZVGQbt2lOUwMhdZiggogNMxpyj6fjujhVVCO
	 ArPp3RPY0Xv2Av1GLvOgnHcr7EG3yeFh2XTJKIOzAZdk6bBja14UOquSKliLfzX4M5
	 lGRTyZMxMSsCA==
Message-ID: <sashiko-outbox-262231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] filelock: don't hand out a delegation that was
 just recalled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210234108.29596-2-dennylin0707@gmail.com>
References: <20261210234108.29596-1-dennylin0707@gmail.com>
 <20261210234108.29596-2-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:03:25 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] filelock: deleg_open_conflict() allows recall bypass during
  FL_UNLOCK_PENDING
- [High] filelock: locks_remove_lease() bypasses lm_change() for
  deleg_block
- [Medium] filelock: global deleg_block_lock serializes F_SETDELEG calls
- [Medium] filelock: deleg_manager_ops bloom filter leaves
  __break_lease() hang open
- [Low] filelock: data race on deleg_block.entries in deleg_blocked()
- [Low] filelock: deleg_open_conflict() adds two redundant O(N)
  ctx->flc_lease scans
- [Low] filelock: signed int overflow of deleg_block.entries in
  deleg_block_add()
--

commit 386391961fce7168542fea0a8bd241f841411c4c
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: don't hand out a delegation that was just recalled

This commit adds a dedicated lease manager for F_SETDELEG that records
recalled inodes in a pair of aging bloom filters and rejects new
delegations on those inodes with -EAGAIN for two to four lease break
times.

> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec053..c6c5558e7e49f 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c

[ ... ]

> @@ -641,6 +642,139 @@ static const struct lease_manager_operations lease_=
manager_ops =3D {
>  	.lm_open_conflict =3D lease_open_conflict,
>  };
> =20
> +/*
> + * Like nfsd, don't hand out a delegation that is set with F_SETDELEG
> + * again straight away after one on the same inode was recalled. The
> + * recalled inodes are kept in a pair of bloom filters, one for the
> + * current two lease break times and one for the two before.
> + */
> +#define DELEG_BLOCK_BITS	1024
> +
> +static DEFINE_SPINLOCK(deleg_block_lock);
> +static struct deleg_bloom {
> +	int		entries, old_entries;
> +	time64_t	swap_time;
> +	int		new;
> +	DECLARE_BITMAP(set[2], DELEG_BLOCK_BITS);
> +} deleg_block;

[ ... ]

> +static void deleg_block_age(int break_time)
> +{
> +	time64_t interval =3D 2 * (time64_t)break_time;
> +	time64_t age =3D ktime_get_seconds() - deleg_block.swap_time;
> +
> +	if (age < interval)
> +		return;
> +	if (age < 2 * interval) {
> +		deleg_block.entries -=3D deleg_block.old_entries;
> +		deleg_block.old_entries =3D deleg_block.entries;
> +		deleg_block.new =3D !deleg_block.new;
> +		bitmap_zero(deleg_block.set[deleg_block.new], DELEG_BLOCK_BITS);
> +		deleg_block.swap_time +=3D interval;
> +	} else {
> +		deleg_block.entries =3D 0;
> +		deleg_block.old_entries =3D 0;
> +		bitmap_zero(deleg_block.set[0], DELEG_BLOCK_BITS);
> +		bitmap_zero(deleg_block.set[1], DELEG_BLOCK_BITS);
> +	}
> +}

[Severity: Medium]
Can lowering fs.lease-break-time while a recall is in flight clear
deleg_block prematurely and leave __break_lease() hanging indefinitely?

deleg_block_age() computes interval from the live lease_break_time sysctl
against the historical swap_time.  If an administrator lowers
lease_break_time while a recall is active, age >=3D 2 * interval can
immediately zero both bloom filters (and setting it to 0 makes
deleg_blocked() return false at once).  A holder racing F_SETDELEG after
releasing the recalled delegation can then install an unbroken delegation
with fl_break_time =3D=3D 0, leaving __break_lease() looping forever at
1-jiffy intervals without calling lm_break().

Because recall tracking is confined to deleg_manager_ops, recalls of nfsd
delegations via nfsd_break_deleg_cb() and close-driven removals via
locks_remove_lease() also fail to update deleg_block, leaving the same
__break_lease() hang open on those paths.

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
> +	if (!deleg_block.entries)
> +		deleg_block.swap_time =3D ktime_get_seconds();
> +	set =3D deleg_block.set[deleg_block.new];
> +	__set_bit(hash % DELEG_BLOCK_BITS, set);
> +	__set_bit((hash >> 10) % DELEG_BLOCK_BITS, set);
> +	__set_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
> +	deleg_block.entries++;
> +	spin_unlock(&deleg_block_lock);
> +}

[Severity: Low]
Can deleg_block.entries overflow a signed int here?

deleg_block.entries is incremented unconditionally on every recall, even
when the inode's bits are already set.  With a large configured
fs.lease-break-time, a file owner can loop open(O_RDONLY | O_NONBLOCK) to
trigger a downgrade recall followed by F_SETDELEG(F_RDLCK) and
F_SETDELEG(F_WRLCK) on the same fd until entries overflows INT_MAX and
wraps to 0, causing !READ_ONCE(deleg_block.entries) in deleg_blocked() to
bypass both populated bloom filters.

Since entries and old_entries are only tested against zero, tracking
per-set non-emptiness with booleans or a saturating flag would avoid the
overflow.

> +
> +static bool deleg_blocked(struct inode *inode)
> +{
> +	int break_time =3D READ_ONCE(lease_break_time);
> +	u32 hash;
> +	bool blocked;
> +
> +	if (break_time <=3D 0 || !READ_ONCE(deleg_block.entries))
> +		return false;

[Severity: Low]
Is there a data race on deleg_block.entries between this lockless
READ_ONCE() and the writes in deleg_block_age() and deleg_block_add()?

deleg_blocked() reads deleg_block.entries outside deleg_block_lock, while
another CPU operating on a different inode updates deleg_block.entries
with plain unmarked writes under deleg_block_lock.  This will trigger
KCSAN warnings; pairing the READ_ONCE() with WRITE_ONCE() on the writers
would fix it.

> +	hash =3D deleg_block_hash(inode);
> +	spin_lock(&deleg_block_lock);
> +	deleg_block_age(break_time);
> +	blocked =3D deleg_block_test(deleg_block.set[0], hash) ||
> +		  deleg_block_test(deleg_block.set[1], hash);
> +	spin_unlock(&deleg_block_lock);
> +	return blocked;
> +}

[Severity: Medium]
Will acquiring the global deleg_block_lock here serialize concurrent
F_SETDELEG calls across unrelated inodes?

After any single delegation recall anywhere on the system,
deleg_block.entries stays non-zero for 2 to 4 lease_break_time intervals
(90 to 180 seconds by default).  Throughout that window, every new
F_SETDELEG on any unrelated inode takes deleg_block_lock while holding
inode_lock, file_rwsem, and ctx->flc_lock.

deleg_open_conflict() also calls deleg_blocked() before the cheaper
per-inode lease_open_conflict() check even though both return -EAGAIN, and
__break_lease() calls deleg_break_callback() -> deleg_block_add() inside
the loop over ctx->flc_lease, taking deleg_block_lock once per conflicting
holder.  By contrast, nfsd's delegation_blocked() in fs/nfsd/nfs4state.c
only takes its global lock once per rotation interval.

[ ... ]

> +static int
> +deleg_change(struct file_lease *fl, int arg, struct list_head *dispose)
> +{
> +	if (arg =3D=3D F_UNLCK && lease_breaking(fl))
> +		deleg_block_add(file_inode(fl->c.flc_file));
> +	return lease_modify(fl, arg, dispose);
> +}

[Severity: High]
Does bypassing lm_change() on file close allow an unprivileged holder to
defeat deleg_block and hang __break_lease() indefinitely?

When a file descriptor holding a recalled delegation is closed,
locks_remove_lease() calls lease_modify(fl, F_UNLCK, &dispose) directly
instead of fl->fl_lmops->lm_change(), so deleg_change() never runs to
refresh deleg_block.

A file owner can acquire 4 to 5 shared F_RDLCK delegations on the same
inode and close them sequentially during the timer-wheel slack window
after each fl_break_time expires.  Each close wakes __break_lease() with a
positive return from wait_event_interruptible_timeout(), skipping
time_out_leases() and extending the next delegation's fl_break_time by
another lease_break_time until 4 * lease_break_time elapses and
deleg_block clears; racing F_SETDELEG on the final close then installs an
unbroken delegation that hangs unlink(), rename(), or chmod() forever.

Calling fl->fl_lmops->lm_change(fl, F_UNLCK, &dispose) in
locks_remove_lease() would close this bypass, as all four
lease_manager_operations implementations provide a non-NULL lm_change()
that handles F_UNLCK.

[ ... ]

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

[Severity: High]
Can an existing holder bypass deleg_block on a single fd when
FL_UNLOCK_PENDING is set?

This loop exempts in-place F_SETDELEG calls from deleg_blocked() even
during a forced unlock recall (FL_UNLOCK_PENDING), and deleg_change() only
refreshes deleg_block when arg =3D=3D F_UNLCK.

Calling F_SETDELEG(F_RDLCK) on the breaking fd as fl_break_time expires
runs deleg_change() -> lease_modify() -> locks_wake_up_blocks(), waking
__break_lease() so it skips time_out_leases() and resets fl->fl_break_time
without refreshing deleg_block.  Repeating this until deleg_block ages out
after 4 * lease_break_time, then closing the fd and immediately acquiring
a new F_SETDELEG, hangs the breaker indefinitely on an unbroken
delegation.

> +	if (deleg_blocked(inode))
> +		return -EAGAIN;
> +	return lease_open_conflict(filp, arg);
> +}

[Severity: Low]
Does deleg_open_conflict() add two redundant O(N) scans of ctx->flc_lease
on every F_SETDELEG acquisition?

generic_add_lease() calls lm_open_conflict() both before walking
ctx->flc_lease and again immediately after locks_insert_lock_ctx() appends
the new lease to the tail via list_add_tail().  Because
deleg_open_conflict() scans ctx->flc_lease from head to tail first, it
traverses all existing leases even when deleg_block.entries is 0, and on
the second call scans every prior entry just to match the newly appended
lease at the tail, tripling the linear traversal work under ctx->flc_lock
for shared F_RDLCK delegations.  Checking whether deleg_block is active
before scanning would avoid the extra walks in the common case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234108.2959=
6-1-dennylin0707@gmail.com?part=3D1

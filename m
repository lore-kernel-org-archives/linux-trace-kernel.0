Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820473;
	b=zxXHj2GOFsLP53vL4wJrr/wL/L/WCMMHTw5vT52SecCMcyTbTkqxNZz1sOpvhL0J5Soi
	 7mt7Dqp+ehaFoygk+htYMTJAxyE/KAcIu/oBiMV0fQlMsyzZ4oO71KZ6JZbtPI9v8l8DD
	 DEGhohIiaSywwUdfIGbC2Zh3ajPLE3fmurwt/APk5GL1aL/9ZCkr/x/s5R46r5el9A+uf
	 KH+YVMihaLKormjyFXqjsOLRze/qZHomNzBQLqvRSpR/qp2WDLz8YWXyKyr6W6R3Do7xK
	 STjmejM2nQ6OISW8XOPvDo73xZ79UBRCa6BfbjX+58ezeVLNzFHzMpPuW7gWfV68gag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/F9tdZRjzglCZZR9laV86zKTaAxTu4Z5lV0KZ0kUBzg=;
	b=NHwj1tZwdBEAGWrym7VVN9Cjb0GJJysA8DjyfmchowtDO/enROVmM24PJ7opy8CTI9JG
	 ndbYAl/P/0MvjTGegH63Eb7Pt/rgfToml+Y66qUgx9pXo0pGzLBdLDW/TfEG1yfXY3ifP
	 EDLEGXhVXSLiYMTuoUdqUxilqaK91MDDIDGETuJUTLYRip8hXhYTOwYXmN2mEy3g8rBon
	 qul4cS0Fabfh02lDStJsZe49Dqh9l3RenOQ1zIFYnuQDFaewAOVKUcKbXRByw6E3DGiAS
	 KiQDY73lNAqtiBbWiK4fboszBtt3NgybTg0LgIMuvQy11NsCi6RuaLvHvpryi/U+OaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mjyXe/ci";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1B0606A32D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mjyXe/ci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B235D1F00936;
	Wed,  9 Dec 2026 12:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820472;
	bh=/F9tdZRjzglCZZR9laV86zKTaAxTu4Z5lV0KZ0kUBzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mjyXe/cil6oXRQdkVC6H5pKcnbrSXjOPg+N60mMDPYvXxGYJnp+G2X1ud/pTZSE9w
	 iRkd4nT9tukA+HGSJ6z7ZReBa/x10TvtmwPc0KuR6DadZISS1Pkh7E9BLesWP1zm2z
	 ESSqpjpwXGUvkaHQ667MP5/pW9HnFTkghxGnybofasnEsEOgpLmDQ80afEeNOAOu//
	 fSzuOWed4Zs3CWKqC5a3rGZocBs2QpadCsjVI43KP+XSUgIMOzDbfo7kccOvPOin4g
	 RmblPIZvm/QLX7DQ6dyp39160wz5QpPMYgJz2+K2tNg0zGDZqOJaHOLhNaWC87tUcw
	 y3hryk4jInj0Q==
Message-ID: <sashiko-outbox-258746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] filelock: don't hand out a delegation that was
 just recalled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209122806.87651-2-dennylin0707@gmail.com>
References: <20261209122806.87651-1-dennylin0707@gmail.com>
 <20261209122806.87651-2-dennylin0707@gmail.com>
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
Date: Wed, 09 Dec 2026 12:47:52 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] filelock: deleg_block_age() expires before __break_lease()
  timer-wheel wait
- [Medium] filelock: nfsd delegation recalls bypass deleg_block_add()
- [Medium] filelock: lease_break_time sysctl change wipes both
  deleg_block bloom filters
- [Medium] filelock: global deleg_block_lock and div_u64() serialize all
  F_SETDELEG calls
- [Low] filelock: deleg_block_hash() hashes raw inode->i_sb pointer
  without seed
--

commit e368538c8398db1edc0672f04c1a14a7cec8f557
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: don't hand out a delegation that was just recalled

This commit adds a lease_manager_operations instance for F_SETDELEG
delegations that records recalled inodes in a pair of global bloom filters
and refuses new delegations on matching inodes with -EAGAIN for one to two
lease break times.

> diff --git a/fs/locks.c b/fs/locks.c
> index 6e4ff7fcec053..5a3aef8c7519d 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c

[ ... ]

> @@ -641,6 +642,113 @@ static const struct lease_manager_operations lease_=
manager_ops =3D {

[ ... ]

> +static u32 deleg_block_hash(struct inode *inode)
> +{
> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino), inode->i_generation,
> +			    hash_ptr(inode->i_sb, 32));
> +}

[Severity: Low]
Does passing unkeyed hash_ptr(inode->i_sb, 32) into jhash_3words() create an
oracle that leaks the superblock address?

An unprivileged file owner can read both i_ino (via stat()) and i_generation
(via FS_IOC_GETVERSION or name_to_handle_at()), recall delegations on a few
owned files, and probe other owned files with F_SETDELEG for -EAGAIN
collisions.  Because hash_ptr(inode->i_sb, 32) is the only unknown across
all files on that superblock, a handful of collisions lets an offline 2^32
search recover it, revealing the exact struct super_block pointer on 32-bit
or 32 linear address bits on 64-bit.  Using inode->i_sb->s_dev or mixing a
per-boot random seed from get_random_once() would avoid exposing the raw
pointer.

[ ... ]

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

[Severity: High]
Can deleg_block_age() clear a recalled inode before __break_lease() wakes up
from its timeout?

Because period is computed with integer division on ktime_get_seconds(), an
inode recalled near the end of period k is evicted as soon as period k + 2
begins, only break_time plus a fraction of a second later.  Meanwhile,
wait_event_interruptible_timeout() in __break_lease() uses the timer wheel,
where calc_index() rounds a 45-second timeout up by 1.7s to 5.1s depending
on HZ:

CPU0 (__break_lease)              CPU1 (F_SETDELEG holder)
fl->fl_break_time =3D now + 45s
deleg_block_add() (end of period k)
wait_event_interruptible_timeout()
  (timer wheel rounds up ~2-5s)
                                  [period k + 2 starts; >45s elapsed]
                                  generic_add_lease()
                                    spin_lock(&ctx->flc_lock)
                                    time_out_leases() -> removes old fl
                                    deleg_open_conflict()
                                      deleg_blocked() -> false
                                    inserts new fl2 (fl_break_time =3D 0)
                                    spin_unlock(&ctx->flc_lock)
spin_lock(&ctx->flc_lock)
first_visible_lease() -> fl2
goto restart:                     <-- 1-jiffy loop forever

An unprivileged owner can align recalls to the CLOCK_MONOTONIC period
boundary (for example by holding a parent directory delegation broken first
in vfs_unlink()) and deterministically trigger the same indefinite hang in
__break_lease() that this patch aims to prevent.  Separately, extending
fl->fl_break_time at restart: does not re-invoke lm_break() or
deleg_block_add(), so an extended recall can outlive the two-period filter
as well.

[Severity: Medium]
Does changing /proc/sys/fs/lease-break-time at runtime wipe both bloom
filters immediately?

When lease_break_time changes, div_u64(ktime_get_seconds(), break_time)
jumps to a quotient that is neither deleg_block.period nor
deleg_block.period + 1, entering the else branch and zeroing both sets.
That immediately unblocks any in-flight delegation recalls.  Storing a
monotonic swap timestamp instead of a divisor-dependent period would avoid
discarding active entries on sysctl updates.

[ ... ]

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

[Severity: Medium]
Does deleg_blocked() introduce global spinlock contention and a 64-bit
division on every new F_SETDELEG call?

Even when no delegations have ever been recalled, every F_SETDELEG
acquisition now takes the single global deleg_block_lock (while holding
ctx->flc_lock and file_rwsem) and executes div_u64() inside the critical
section, serializing unrelated files and mounts across the system.  Like
nfsd's delegation_blocked(), returning early when the filter has no entries
and checking elapsed seconds with a subtraction outside the lock would
preserve the per-inode scalability of fs/locks.c on the common path.

> +
> +static bool
> +deleg_break_callback(struct file_lease *fl)
> +{
> +	deleg_block_add(file_inode(fl->c.flc_file));
> +	return lease_break_callback(fl);
> +}

[Severity: Medium]
What happens when __break_lease() recalls an nfsd delegation on an inode and
a local caller races in with F_SETDELEG?

Because deleg_block_add() is only called from deleg_break_callback(),
nfsd_break_deleg_cb() never records the inode in deleg_block.  When nfsd
releases its delegation and wakes __break_lease(), a local F_SETDELEG caller
entering generic_add_lease() before __break_lease() reacquires ctx->flc_lock
sees deleg_blocked() return false and installs a new unbroken delegation,
sending __break_lease() into the same infinite restart: loop.  Similarly,
when nfsd and F_SETDELEG delegations coexist, nfsd_break_deleg_cb() clears
fl->fl_break_time so nfsd's longer lease timeout can outlive deleg_block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209122806.8765=
1-1-dennylin0707@gmail.com?part=3D1

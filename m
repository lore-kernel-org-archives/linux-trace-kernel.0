Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393635;
	b=P5COnCPUEk3uDeA4BkKfHHw1/q9M7MXd7GSQQnF60QqCLXFuH1FM5CUg7ET7ZQiYmFTx
	 ZCusDLOHtqR52k6Q90c8U1qY5gNa14066rJFMkkHeau+Stu6ESpvnuOX3tPW1RS2G0ZZ2
	 sMYd/05w8hLmda8dG9jga94oGaiq+QJ4BkxcKa/6pXsNdUk9RSbUG/ax7JmUnGPJ9BjKX
	 Ff9EpP0+pZ9y/0TsHhAc0QM+1wxtsebZ/pOVhxcPihPMFLs9/lAYfsJFfa6GfRNrw6g++
	 7AM8ZbFmTp+h5rpjJM7j4AJxONm74UHa54f/Qr1FLWoqRs1hZgWXxUv22tYUoiGihcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OLlmXObTzfkxKG6xcFnI/lHOyXDJD3KQPCnqip/Z0wI=;
	b=sDOljbt0NVa628VgUA/03nASY/bbv/3dSDGPxIOxMVUdqR8uahxsOeSBGcZYi15W2KNN
	 M5zJnBkFwQ+7xlazfue0ztZTVuHDLy3LF1O7wpT+2UrE2VTF8DJTdUx1nDC0Pfi6ciP9d
	 2hhq2b1juPI1kpBWru/smZmwXGGr/UfqEV8c8HlSXDj6fWeMVaYRSRCkYdI1HpyIU+sKN
	 G/WpRu5E1UvthM9CqubHqPvJesXn+zAct5jgMKNnGUygKlfSSMtq6xY0+aBL0ftGUVXA6
	 CMy9UF9jPrWOSmGn9p+u2oYxNBKQ5HvXiKf03jhPrQsLrbJnourglbkdjhB1qgxO6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XefKiE24;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5D3606A322;
	Wed, 16 Dec 2026 04:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XefKiE24
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3C61F00936;
	Wed, 16 Dec 2026 04:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393634;
	bh=OLlmXObTzfkxKG6xcFnI/lHOyXDJD3KQPCnqip/Z0wI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XefKiE24FzGVTm9uGt8D0dDqmsUJNy2DqCu4efm1PGWR/SL3X6moQvIjGDThzpaoK
	 FAliLPYIowJlnLJUjpT+Cp82K0PmOlYWbDPkuAgPMp+P/R/M2o913w1/bml0FlCJyx
	 OuMf/2nk1O4PRJ6QHA82jJpA7dRRC2OVCI5a1igmOIH7Np1VVLLrPLInrdnxgNHqvQ
	 p+qJE3amtU6neBRa0F6F6K69IXBBl3/E7Cx6uId/xUqfVj+UJ0DKz7OkrfjJtI8c7u
	 7yrUYbFx4/YJ9SSNAfj9A4xefeAxqxQ2EPR+w5hlOmhbVO1SA9SKJoegTGxjfsRld0
	 cNTwbLtTnCfag==
Message-ID: <sashiko-outbox-272025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/4] uprobes: Replace dup_mmap_sem with
 per-file synchronization
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SlAgS29icnluIChDcm93ZFN0cmlrZSk=?= <jp.kobryn@linux.dev>, bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com, peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org, hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org, x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com, andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com, linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216034126.786115-4-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <20261216034126.786115-4-jp.kobryn@linux.dev>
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
Date: Wed, 16 Dec 2026 04:00:31 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] uprobes: unguarded remove_breakpoint() in
  uprobe_flush_pending_mm()
- [High] uprobes: unaccounted GFP_KERNEL fixup amplification in
  dup_mmap()
- [Medium] uprobes: O(M) COW breaks for active probes in
  uprobe_flush_pending_mm()
- [Medium] uprobes: 13-bucket mutex contention in dup_mmap() via
  uprobe_queue_fixup()
- [Low] uprobes: bitwise OR of negative errnos in
  register_for_each_vma()
- [Low] uprobes: packed uprobes_fork_deferred in __read_mostly causes
  false sharing
- [Low] fork: dead if (!err) branch left in dup_mm() error path
--

commit 3d961b2087af6c834d2768fa2e734a774962a0fb
Author: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>

uprobes: Replace dup_mmap_sem with per-file synchronization

This commit removes the global dup_mmap_sem rwsem and replaces it with a
per-mapping counter table and per-mm deferred fixup list to synchronize
uprobe registration/unregistration with fork().

> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index c47b1ee266d51..0cfc65242e1a4 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -51,7 +50,21 @@ static seqcount_rwlock_t uprobes_seqcount =3D SEQCNT_R=
WLOCK_ZERO(uprobes_seqcount,
>  static struct mutex uprobes_mmap_mutex[UPROBES_HASH_SZ];
>  #define uprobes_mmap_hash(v)	(&uprobes_mmap_mutex[((unsigned long)(v)) %=
 UPROBES_HASH_SZ])
> =20
> -DEFINE_STATIC_PERCPU_RWSEM(dup_mmap_sem);
> +atomic_t uprobes_fork_deferred[1 << UPROBES_FORK_DEFERRED_BITS] __read_m=
ostly;

[Severity: Low]
Should uprobes_fork_deferred be kept out of __read_mostly and cacheline
aligned?

Putting 256 mutable 4-byte counters in __read_mostly without alignment
shares boundary cachelines with unrelated read-mostly globals and packs
16 buckets per 64-byte line.  During a uprobe toggle, atomic_inc() and
atomic_dec() bounce those cachelines against concurrent fork() callers
checking uprobes_fork_deferred_check() inside i_mmap_lock_write().

[ ... ]

> +/* Queue the fixup in the associated mm-specific uprobes_state. */
> +static int __queue_uprobe_fixup(struct uprobe *uprobe,
> +		struct vm_area_struct *vma, unsigned long vaddr)
> +{
> +	struct uprobe_fixup *fixup;
> +
> +	mmap_assert_write_locked(vma->vm_mm);
> +
> +	fixup =3D kmalloc_obj(*fixup);
> +	if (!fixup)
> +		return -ENOMEM;
> +
> +	fixup->uprobe =3D get_uprobe(uprobe);
> +	fixup->file =3D get_file(vma->vm_file);
> +	fixup->vaddr =3D vaddr;
> +	list_add_tail(&fixup->list,
> +		&vma->vm_mm->uprobes_state.pending_fixups);
> +
> +	return 0;
> +}

[Severity: High]
Can an unprivileged user pin gigabytes of unaccounted kernel memory here
during fork()?

kmalloc_obj(*fixup) uses GFP_KERNEL instead of GFP_KERNEL_ACCOUNT, so
these allocations are not charged to the forking task's memory cgroup.
If a shared library has many uprobes attached and a toggle is in flight,
a task mapping that file up to vm.max_map_count times allocates one
uprobe_fixup per (VMA, uprobe) pair in dup_mmap() -> uprobe_queue_fixup()
with no deduplication and no fatal_signal_pending() check, holding all of
them until uprobe_flush_pending_mm() runs.

With 65,530 VMAs and 1,000 uprobes, a single fork() pins around 4 GB of
unaccounted slab memory, bypassing cgroup limits and risking host OOM.

[ ... ]

> @@ -1312,7 +1363,9 @@ register_for_each_vma(struct uprobe *uprobe, struct=
 uprobe_consumer *new)
>  		    vaddr_to_offset(vma, info->vaddr) !=3D uprobe->offset)
>  			goto unlock;
> =20
> -		if (is_register) {
> +		if (mm->uprobes_state.in_fork) {
> +			err |=3D __queue_uprobe_fixup(uprobe, vma, info->vaddr);
> +		} else if (is_register) {

[Severity: Low]
Can bitwise-ORing __queue_uprobe_fixup()'s return value into err corrupt
the errno returned by register_for_each_vma()?

When is_register is false, the loop does not stop on the first error, so
an -ENOMEM here ORed with an earlier failure such as -EFAULT produces an
unrelated errno (-ECHILD) that propagates out of uprobe_apply().
Preserving the first error instead of using |=3D avoids this.

[ ... ]

> +int uprobe_queue_fixup(struct vm_area_struct *vma)
> +{
> +	struct list_head candidate_uprobes;
> +	struct uprobe *uprobe, *u;
> +	struct inode *inode;
> +	int ret =3D 0;
> +
> +	if (!valid_vma(vma, false))
> +		return 0;
> +
> +	inode =3D file_inode(vma->vm_file);
> +	if (!inode)
> +		return 0;
> +
> +	mutex_lock(uprobes_mmap_hash(inode));
> +	build_probe_list(inode, vma, vma->vm_start, vma->vm_end, &candidate_upr=
obes);

[Severity: Medium]
Can acquiring uprobes_mmap_hash(inode) here stall fork() and the parent's
mmap_lock behind unrelated uprobe_mmap() calls?

dup_mmap() calls uprobe_queue_fixup() while holding both oldmm->mmap_lock
and mm->mmap_lock for write, even on a 1-in-256 hash collision for a file
with no uprobes attached.  uprobes_mmap_mutex[] has only 13 buckets, and
uprobe_mmap() holds the same bucket mutex across install_breakpoint()
disk I/O and get_user_pages_remote().

While register_for_each_vma() is stalled on another process's busy
mmap_lock, uprobes_fork_deferred stays non-zero, so concurrent forks can
block on that mutex while holding oldmm->mmap_lock for write.

[ ... ]

> +/* Use after fork to drain pending fixups for given mm. */
> +void uprobe_flush_pending_mm(struct mm_struct *mm)
> +{
> +	struct uprobes_state *state =3D &mm->uprobes_state;
> +	struct list_head *fixup_list =3D &state->pending_fixups;
> +	struct uprobe_fixup *fixup, *f;
> +
> +	mmap_write_lock(mm);
> +
> +	list_for_each_entry_safe(fixup, f, fixup_list, list) {
> +		struct vm_area_struct *vma;
> +
> +		vma =3D find_vma(mm, fixup->vaddr);
> +		if (!vma || (fixup->vaddr < vma->vm_start) || !valid_vma(vma, false))
> +			goto loop_discard;
> +		if (file_inode(vma->vm_file) !=3D fixup->uprobe->inode)
> +			goto loop_discard;
> +		if (vaddr_to_offset(vma, fixup->vaddr) !=3D fixup->uprobe->offset)
> +			goto loop_discard;
> +
> +		if (filter_chain(fixup->uprobe, mm)) {
> +			if (valid_vma(vma, true))
> +				install_breakpoint(fixup->uprobe, vma, fixup->vaddr);

[Severity: Medium]
Does calling install_breakpoint() on every queued fixup break COW for all
already-installed uprobes in the forked child?

When uprobes_fork_deferred_check() hits (including on a hash collision),
uprobe_queue_fixup() queues every uprobe overlapping the VMA.  During
flush, install_breakpoint() -> uprobe_write() passes
FOLL_WRITE | FOLL_SPLIT_PMD to get_user_pages_remote() before
verify_opcode() checks whether the breakpoint is already present.

Because fork() cleared PageAnonExclusive on the shared probed pages, GUP
forces a write fault and 4 KB page copy for every already-active probe in
the child, duplicating anonymous RSS even though no opcode changes.

> +		} else if (remove_breakpoint(fixup->uprobe, vma, fixup->vaddr) &&
> +				!fatal_signal_pending(current)) {
> +			uprobe_warn(current, "remove after fork, leaking uprobe");
> +			get_uprobe(fixup->uprobe);
> +		}
> +
> +loop_discard:
> +		free_uprobe_fixup(fixup);
> +	}

[Severity: High]
Is it safe to call remove_breakpoint() here without checking
MMF_HAS_UPROBES or synchronizing with prepare_uprobe()?

Because build_map_info() prepends VMAs LIFO and dup_mmap() inserts the
child VMA after the parent, register_for_each_vma() can queue a fixup on
the child before prepare_uprobe() has initialized uprobe->arch on the
parent:

CPU0 (register_for_each_vma)        CPU1 (uprobe_flush_pending_mm)
build_map_info()
mmap_write_lock(newmm)
  __queue_uprobe_fixup(...)
mmap_write_unlock(newmm)
                                    mmap_write_lock(newmm)
mmap_write_lock(oldmm)                filter_chain() -> false
  install_breakpoint()                remove_breakpoint()
    prepare_uprobe()                    set_orig_insn()
      copy_insn() -> arch.insn            reads arch.flags / arch.insn
      arch_uprobe_analyze_insn()            <-- data race / reads 0x00

Without checking UPROBE_COPY_INSN (with smp_rmb()) and MMF_HAS_UPROBES,
set_orig_insn() races with prepare_uprobe() and can pass zeroed or torn
bytes to uprobe_write_opcode().  If the child page contains a ptrace or
gdb breakpoint, verify_opcode() treats it as ours and overwrites it with
0x00 (or removes a debugger breakpoint in an mm that never had uprobes).

In addition, if remove_breakpoint() fails (for example from an SDT
ref_ctr underflow on an mm without uprobes, or a truncated file),
get_uprobe() permanently leaks the uprobe in uprobes_tree while
free_uprobe_fixup() immediately calls fput(fixup->file), leaving a
dangling uprobe->inode pointer once the file is closed.

Similarly, in register_for_each_vma(), the in_fork branch queues fixups
without checking MMF_HAS_UPROBES on unregister, so an -ENOMEM there can
cause uprobe_unregister_nosync() to leak the uprobe even when the child
has no uprobes.

[ ... ]

> diff --git a/kernel/fork.c b/kernel/fork.c
> index 120a56756abcc..de8f997e7f74d 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1566,8 +1566,6 @@ static struct mm_struct *dup_mm(struct task_struct =
*tsk,
>  	mmput(mm);
>  	if (!err)
>  		return NULL;
> -fail_uprobe:
> -	uprobe_end_dup_mmap();
>  fail_nomem:
>  	return NULL;
>  }

[Severity: Low]
Can the "if (!err) return NULL;" check be removed now that the
fail_uprobe label is gone?  Both branches immediately return NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216034126.7861=
15-1-jp.kobryn@linux.dev?part=3D3

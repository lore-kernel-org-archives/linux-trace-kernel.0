Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619062;
	b=T7/P9S1rOLezVmlyTNs/UgY9FMs0KZJN0Ri/uB5ulx31g2PLsxI4cRm6c6GoP5meXx7w
	 rsQX+7U6UIuaCtcEWWs5lCf+K7YjJzvSDaXvAmv/uJ3qsokXTfITzQhOKvvXjWX8UEOho
	 TRll6dzf7zBOyPCA5xlZzMdMiZfaNNIkkW/1P11W1XLER5fOtMo1IxoAKcFQy+sBacFbL
	 3RAF0tMYb8tfTAv+8sUg2HRltpylCxlQDRSMQ78J6lgl0hFuFP0Zk/7EJ+ZnnLmGXCrdZ
	 FC4bbJyCjbwf6Qf6w3rQ8GFzh8KY3Qo/QM3GDeTOE5+AKjUFbHtqx7laYhhucFiRUig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pFpr4LcbGbusP4v6LRAI++cjc4idSLE3lCTUwBcjEJs=;
	b=nlgi3kOk1qylwbkZYAUUZ4p8z2t3U3FaTVnIjeSqZWELn7tcKoyoU7baywHrlLVK40wJ
	 dm2Jmwi9U2jvTrgZ/iCvJ5p6kZhNHW5RsU7+fyghGwbCbIUsb5ZD33kR4t079np+dDQAA
	 vNPDrAG3E+QlEoCHcIhUPQM8nPGXoAfMQfOaDENNSjRqzskC63am27ztjRWo319euARCX
	 e8MBLigLlSDpD1YeLcBUFMQpr2rrng98p2eE/hZoNocB6tisue5dnv+A/0j5GFl8kKWOE
	 ZvjosPMrfYJvyQH3QCIiDuVYp3OAETSu6XgUgJDCmyFqT2diJ45fsExe7EdCj/mRAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE3t3Y9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7527F606A31D;
	Mon,  7 Dec 2026 04:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE3t3Y9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234F21F0093B;
	Mon,  7 Dec 2026 04:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619062;
	bh=pFpr4LcbGbusP4v6LRAI++cjc4idSLE3lCTUwBcjEJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iE3t3Y9lzoqReMhAApvNmZw5HkAkG5X5SgfOjzPbbMdiJfMwyyshm0HSes0yJWCeZ
	 ajl5nFdB4jBmHl1bowhtzcqGG5leLKbq3RxJWi9PlC8w547w270hgjwEDYO0a+2rn6
	 SFoGhgGVAOBj8+DO/8ieuwwsyXE2/ftDgssB2Lkij1a7QHNwgaqUkM/Ax8EB7UTKGX
	 cstL1+DyEmXUZhx75iZvBcL1q596EbwyBvoWOKUrjP/dROV1chbWmc7Vk+EMDCF+ZW
	 KhWSZy42RLJcYs3l5jB/V4j6YI7CXGZkOPXB96wf71jUXm1aOnwI9DdoeSoLEsOmDz
	 m6QH2brxBKAsQ==
Message-ID: <sashiko-outbox-253299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lawrence Lin" <deduce@gmail.com>
Cc: linux-modules@vger.kernel.org, linux-trace-kernel@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
 <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:51:01 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ftrace: ftrace_mark_valid_locs() passes 0 to
  ftrace_call_adjust()
- [Medium] ftrace: ftrace_zero_weak_locs() skips init NOPs in stripped
  modules
- [Low] ftrace: commit message benchmarks compare against pre-parent
  v7.2.5
- [Low] ftrace: ftrace_process_locs() allocates pages using pre-zeroing
  count
--

commit c73db95137c540a630919a1583b4360518f85152
Author: Lawrence Lin <deduce@gmail.com>

ftrace: Drop weak function locations of modules when loading them

This commit zeroes module mcount locations that have no nearby symbol in
ftrace_process_locs() instead of filtering them in ftrace_module_enable(),
removing the ftrace_mod_syms lookup table and enable-time check.

> On a Ryzen 3 3200U (x86_64, v7.2.5, amdgpu loaded from the initramfs,
> three boots each), amdgpu finishes initializing 6.19 s into boot on the
> unpatched kernel and 2.00 s with this change, and the kernel part of boot
> reported by systemd-analyze drops from 6.65 s to 2.46 s. Loading radeon
> and nouveau, which have no hardware on that machine, goes from 137 ms to
> 64 ms and from 457 ms to 118 ms.

[Severity: Low]
Do these numbers compare against v7.2.5 before commit 976c208caaf2 ("ftrace:
Speed up module enable by binary searching module symbols") rather than the
parent commit?

Commit 976c208caaf2 already replaced the quadratic scan in
ftrace_module_enable() with binary search, so calling v7.2.5 "the unpatched
kernel" overstates the incremental speedup of this change.  It would help to
clarify the baseline or report numbers against commit 976c208caaf2.

> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index 958dd7c9bc8c0..bd0a4d5827345 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c

[ ... ]

> @@ -7618,6 +7612,73 @@ static void test_is_sorted(unsigned long *start, u=
nsigned long count)
>  }
>  #endif
> =20
> +#ifdef FTRACE_MCOUNT_MAX_OFFSET
> +struct ftrace_mod_locs {
> +	unsigned long *start;
> +	unsigned long count;
> +	unsigned long *valid;
> +};
> +
> +/* Mark the locations that lie at most FTRACE_MCOUNT_MAX_OFFSET after @a=
ddr. */
> +static void ftrace_mark_valid_locs(void *data, unsigned long addr)
> +{
> +	struct ftrace_mod_locs *locs =3D data;
> +	unsigned long lo =3D 0, hi =3D locs->count, mid, ip;
> +
> +	/*
> +	 * ftrace_call_adjust() moves a location forward by at most
> +	 * FTRACE_MCOUNT_MAX_OFFSET, so start looking that far before @addr.
> +	 */
> +	while (lo < hi) {
> +		mid =3D lo + (hi - lo) / 2;
> +		if (locs->start[mid] + FTRACE_MCOUNT_MAX_OFFSET < addr)
> +			lo =3D mid + 1;
> +		else
> +			hi =3D mid;
> +	}
> +
> +	for (; lo < locs->count; lo++) {
> +		if (locs->start[lo] > addr + FTRACE_MCOUNT_MAX_OFFSET)
> +			break;
> +		ip =3D ftrace_call_adjust(locs->start[lo]);
> +		if (ip >=3D addr && ip - addr <=3D FTRACE_MCOUNT_MAX_OFFSET)
> +			__set_bit(lo, locs->valid);
> +	}
> +}

[Severity: High]
Can this pass 0 to ftrace_call_adjust() and cause a NULL pointer dereferenc=
e?

ftrace_process_locs() allows zero alignment padding entries in start..end,
which sort() moves to the front of locs->start.  When
module_kallsyms_on_each_addr() passes addr =3D=3D 0 for an STT_FILE symbol
(SHN_ABS with st_value =3D=3D 0), this loop reaches locs->start[0] =3D=3D 0=
 and calls
ftrace_call_adjust(0) without skipping zero entries.

On PowerPC64 Clang out-of-line ftrace builds, ftrace_call_adjust(0) calls
ppc_inst_read((u32 *)0), directly dereferencing NULL during module loading.
Skipping zero entries here or advancing past leading zeros in
ftrace_zero_weak_locs() avoids calling ftrace_call_adjust(0).

[ ... ]

> @@ -7651,6 +7712,9 @@ static int ftrace_process_locs(struct module *mod,
>  		test_is_sorted(start, count);
>  	}
> =20
> +	if (mod && ftrace_zero_weak_locs(mod, start, count))
> +		return -ENOMEM;

[Severity: Medium]
Does zeroing symbol-less locations here prevent live static functions in
stripped modules from being patched to NOPs?

Modules installed with INSTALL_MOD_STRIP=3D--strip-unneeded lose their local
(static) function symbols from .symtab while keeping their __mcount_loc
entries.  Previously, ftrace_update_code() still ran ftrace_nop_initialize()
on those records before ftrace_module_enable() disabled them.

With ftrace_zero_weak_locs() zeroing those entries before
ftrace_update_code(), no record is created and ftrace_nop_initialize() is
skipped.  On configurations where ftrace_need_init_nop() is true (such as
PowerPC or x86 without -mnop-mcount), every call to a stripped static
function will permanently execute the __fentry__ or _mcount call instead of
a NOP.

> +
>  	start_pg =3D ftrace_allocate_pages(count, &pages);
>  	if (!start_pg)
>  		return -ENOMEM;

[Severity: Low]
Can passing the pre-zeroing count to ftrace_allocate_pages() trigger an
unnecessary synchronize_rcu() stall during module loading?

ftrace_zero_weak_locs() zeroes weak entries in place without updating count.
When zeroed entries leave one or more trailing ftrace_page groups unused (or
zero all locations in the module), ftrace_process_locs() allocates surplus
pages, links them under ftrace_lock, and then blocks module loading on
synchronize_rcu() to free them.

Compacting the valid entries in ftrace_zero_weak_locs() and updating count
and end (returning 0 early if count becomes 0) avoids both the surplus
allocation and the RCU grace period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-ftrace-mod=
-bsearch-v3-0-2c94043621d6@gmail.com?part=3D2

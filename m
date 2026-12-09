Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845503;
	b=hs3LGei6n44cDiBDjcvfAymMjM9gS2wzFpLv9osWdwk7JGpL5aISveBD8G7vWP3aYlNd
	 wS/sJbEPZl/B87SPvtlFVUUunObqGnt5zbEEe8eViitrz8If/TffvoAl+9p5bWJVK7IWt
	 jds5LotFfNZiYUY/JxKyWYo8WApXOfKvRWfBc7liP9WVVAAnUZgdhJNnWg5mzMwcvRlVr
	 WIilF0V4EUfQ68pGEtn3qz8wQqN2y7zjrWX3RaVHn4jIT22UyqfeftR+U4KUZTG80hIJR
	 akNr10qQRlyrc2V0hmYHsEjEa8ahH3lNibcWI2n9Xh1DMop/SmAx7d0YqOX6P7ozitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SWQHgmtZg6MEF8fKyRXhuIYyTq6vii+mfz7UfV0OxOc=;
	b=VCS2+gYGVWdj7+7mryunJdYIREBzajq8KetDhjf0W7+zwtaD9ZnEJ5AUHTdPwWjCz094
	 9wODExOCBveUW+7qWyaJCnpbEpmYS/HT0c3ihpbJkkLBAoY071SW5sCcFR3smz8Fricyg
	 BHWBSaIqYJ0STGQiLU9J5tIVBQoZourON55cRp/VfJQQEsvezW/QsTG+gwfAOr4GtkjqB
	 iiwr4UHluPuw17NHn3QuVKDOBiBkpdjzdj/ZbvSetqnLld7bXq04YGsETQDNH2NtSt4OA
	 85V4lsbek22C1R4KagfQQS4iZ13vO4nQl6cLqohMcBfek+xXdGyJdj4bzpmZQkS2p6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI2yMfz8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FCD606A32F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI2yMfz8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0747D1F00A07;
	Wed,  9 Dec 2026 19:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845503;
	bh=SWQHgmtZg6MEF8fKyRXhuIYyTq6vii+mfz7UfV0OxOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HI2yMfz8S6go8Vr3WvoDOLQZ9b+qIy9Vo0p5q+eOFoi1i88x9oi1TEUaSu4Ly20I3
	 aF+jLBx2Yc4mCmlUjhZYllUQndrN9gKg8qdQ8aWuJ/fXLjfVNoiW5Ohwi82lkfSqWI
	 RMk7PyD4X6ASRaYCkpbUt8qKYgAi8q6zXW9y6qr6wwCvgHcs3cwZ1vNviz1TXA+zov
	 WUCXjXwzrSw3WWvrTsb6oGtoLGXBC1a6DH8ebMarZzMIeQdDr3JSWxd8zi5UrDoQbH
	 8E5qzXngc71bCtJD3CMZwq056dGhfho38EGN+7+gh0HwIzPrjOtNn9sLXd5VmzLo5R
	 MPPRBnFeftOOg==
Message-ID: <sashiko-outbox-259535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/5] selftests/mm: add a test for MADV_UNFREE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-3-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-3-liam@infradead.org>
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
Date: Wed, 09 Dec 2026 19:45:01 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/mm: TEST_F(unfree, half) never runs MADV_PAGEOUT on
  the unfreed half
- [Low] selftests/mm: huge_pmd fails instead of skipping when
  pmd_psize() returns 0
- [Low] selftests/mm: FIXTURE_SETUP(unfree) fixed cpu_set_t breaks
  >1024-CPU pinning
- [Low] selftests/mm: TEST(refused) silently skips MAP_DROPPABLE on any
  mmap() error
- [Low] selftests/mm: small_pages fixture allocates PMD-sized region on
  large-PMD archs
--

commit abe94e323e2b7e7c4daabe9329f62d5fc2335140
Author: Liam R. Howlett (Google) <liam@infradead.org>

selftests/mm: add a test for MADV_UNFREE

This commit adds the madv_unfree selftest to verify that MADV_UNFREE
preserves pages across MADV_PAGEOUT for small and PMD-mapped huge pages,
leaves already freed pages freed, and rejects shmem and droppable VMAs.

> diff --git a/tools/testing/selftests/mm/madv_unfree.c b/tools/testing/sel=
ftests/mm/madv_unfree.c
> new file mode 100644
> index 0000000000000..a9aa2cbd0235e
> --- /dev/null
> +++ b/tools/testing/selftests/mm/madv_unfree.c
> @@ -0,0 +1,303 @@

[ ... ]

> +FIXTURE_SETUP(unfree)
> +{
> +	cpu_set_t one;
> +	int cpu;
> +
> +	page_size =3D getpagesize();
> +
> +	/*
> +	 * MADV_FREE moves pages to the lazyfree state through a per-CPU batch
> +	 * that later calls drain on the CPU they run on. Stay on one CPU so
> +	 * that the tests know which state they are looking at.
> +	 */
> +	cpu =3D sched_getcpu();
> +	if (cpu >=3D 0) {
> +		CPU_ZERO(&one);
> +		CPU_SET(cpu, &one);
> +		sched_setaffinity(0, sizeof(one), &one);
> +	}

[Severity: Low]
Can this silently leave the test unpinned on systems with more than 1024
CPUs?

When sched_getcpu() returns a CPU at or above CPU_SETSIZE, CPU_SET() leaves
an empty mask and sched_setaffinity() fails with EINVAL, which is ignored.
If the task migrates, folios stay queued on another CPU's lazyfree batch,
causing spurious skips or pageout_until_zero() timeouts.

Allocating the mask dynamically with CPU_ALLOC(cpu + 1) and checking the
return value of sched_setaffinity(), as pin_to_current_cpu() in
madv_cold_pageout.c does, would avoid this.

> +
> +	self->len =3D read_pmd_pagesize();
> +	if (!self->len)
> +		self->len =3D 2UL << 20;
> +	self->area_len =3D 2 * self->len;
> +	self->area =3D mmap(NULL, self->area_len, PROT_READ | PROT_WRITE,
> +			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);

[Severity: Low]
Does the small_pages variant need a PMD-sized region here?

On architectures with 64 KiB base pages such as arm64, PMD size is 512 MiB,
so each small_pages test maps 1 GiB and faults 512 MiB multiple times even
though it disables THP with MADV_NOHUGEPAGE.  That risks OOM in small test
VMs or hitting the 30-second harness timeout when swap is enabled.

Using a modest multiple of page_size when !variant->thp would avoid tying
small-page tests to the architecture's PMD size.

[ ... ]

> +	if (variant->thp) {
> +		if (madvise(self->p, self->len, MADV_HUGEPAGE))
> +			SKIP(return, "MADV_HUGEPAGE is not supported");
> +		fill(self->p, self->len);
> +		if (!check_huge_anon(self->p, self->len, 1, self->len))
> +			SKIP(return, "no huge page was given");

[Severity: Low]
Will the huge_pmd variant fail instead of skipping when sysfs does not expo=
se
hpage_pmd_size?

When THP is enabled in the kernel but hpage_pmd_size cannot be read,
read_pmd_pagesize() returns 0, self->len falls back to 2 MiB, and
madvise(MADV_HUGEPAGE) still succeeds.  check_huge_anon() then calls
__check_huge(), which exits with KSFT_FAIL instead of returning false:

tools/testing/selftests/mm/vm_util.c:__check_huge() {
    ...
	pmd_pagesize =3D pmd_psize();
	if (!pmd_pagesize)
		ksft_exit_fail_msg("reading PMD pagesize failed\n");
    ...
}

The 2 MiB fallback also does not match the real PMD size on architectures
with non-4 KiB base pages, and read_pmd_pagesize() is only a temporary
compatibility alias for pmd_psize().  Calling pmd_psize() directly and
skipping when variant->thp is set and it returns 0 would avoid the failure.

[ ... ]

> +/* Only the half that was taken back is kept. */
> +TEST_F(unfree, half)
> +{
> +	size_t half =3D self->len / 2;
> +
> +	if (variant->thp)
> +		SKIP(return, "one huge page is kept or freed as a whole");
> +
> +	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
> +	ASSERT_EQ(madvise(self->p, half, MADV_UNFREE), 0);
> +
> +	ASSERT_TRUE(pageout_until_zero(self->p + half, half));
> +	ASSERT_EQ(count_intact(self->p, half), half / page_size);
> +}

[Severity: Medium]
Does this test ever subject the unfreed first half to MADV_PAGEOUT?

pageout_until_zero() only passes self->p + half for length half, so
MADV_PAGEOUT never runs on [self->p, self->p + half).  Even if MADV_UNFREE
were a no-op or broken on partial ranges, count_intact(self->p, half) would
still pass.

Running MADV_PAGEOUT on the first half as well (or across the full self->len
range) before checking count_intact() would actually exercise preservation.

[ ... ]

> +	/* Droppable memory is freed whatever was written to it. */
> +	p =3D mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_ANONYMOUS | MAP_DROPP=
ABLE,
> +		 -1, 0);
> +	if (p !=3D MAP_FAILED) {
> +		ASSERT_EQ(madvise(p, len, MADV_UNFREE), -1);
> +		ASSERT_EQ(errno, EINVAL);
> +		ASSERT_EQ(munmap(p, len), 0);
> +	}

[Severity: Low]
Should this report a skip reason when MAP_DROPPABLE is unsupported, and fail
on unexpected mmap() errors?

Checking only p !=3D MAP_FAILED silently bypasses the check when do_mmap()
returns -EOPNOTSUPP on kernels without VMA_DROPPABLE, and masks unrelated
failures such as ENOMEM as a pass.

Splitting the droppable check into its own TEST() that skips on EOPNOTSUPP =
or
EINVAL and asserts otherwise, as droppable.c does, would make both visible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D2

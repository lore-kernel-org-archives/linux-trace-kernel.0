Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682061;
	b=advWKqyyh4BJeHYAFOi4uCm5mm4IRiZ8U4S9YSvHpGQeGu4hwqjgsH/f7XZhuMspmjER
	 WPnTi+mQDgEl30z9vwmF8KdvwC4W84MdiFoXzAUe/zlYYAtOJ4KtGMMW3L5bo2LDDdd9X
	 dhy6eoxQKaG91B7QrGJTiETojamw7j9LC3W+gkOel5Epjky/oQLbBQi3fwt9oPMvdNsbp
	 V+YNB+9R/xXaSkSvldS/ZrR0X0yFOPdb9mXJinqf4art26ic5okeaqD7P0gJIEJGAJ7hB
	 aWcElVHjN9xrZ8OpzH12oOnTEECQJQghPca4mS/3PrKCfGa8QtVvSkFOUC5f4M/aNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XQFIMOds9/F+gYfPd+8xX8R6l809Z+q9e0egNkzAITs=;
	b=rP6FNapKCWIaS2mkvXmu+YoqSz+kHkCwh1WeWJCy/l8hx3mU5T8YrBfXSRT5Z5h30quN
	 9CqdjCqN/vR6WEWl90umcn2OlZu9ZRptF5zrTDZOt5+QejlwIWOBFnzimfc9tTGNAYmc7
	 lBu541G2etLY13BsjOHczqvZk8bJd2iwyaDllVX/cNzGoimrl4Frnr+J0xfmcaHDjv0Cc
	 qGzf9PyrCf0GHnnQg9D9Pvrv4ocNNOUKEaFNDtEcu/udEispq0kfNh86uNnLP92PjgXj5
	 jZMF1IaRApLooG5mGDeBu7a2A29jho5mqvUSce7pXJjwraVxl/VpFa43Sad+aTE6V3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcPhxFfT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1D6606A336;
	Mon,  7 Dec 2026 22:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcPhxFfT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62EB1F00936;
	Mon,  7 Dec 2026 22:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682060;
	bh=XQFIMOds9/F+gYfPd+8xX8R6l809Z+q9e0egNkzAITs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mcPhxFfT/g9aiqQvfxQcFcS5eRYas67Xx0W9Ju1yQN6cWC3vW55ujpOXHAIbkCY7h
	 1fcymhcvMdoK+Dyc1as05YpTJlYfUhzY0uQ25MnmEDcH/YqidIrclmqUGYuFlvxdgf
	 skoOfG5EiqnQhW/eL8Jo3+YbXy34tfcGn/V3U/Ew/B6JEmQjmbGYeVJt4o7siBLZC8
	 4MvJTzZCQGgK4K5RLgHFS/eu7oAQpIQya5H6A0D2UZzN59XckSCedAnmg1/fkTvgeD
	 /unvCZFrqH98iGJ421TiMgT5nogZVivRGpXlYVLPCugXtgWt0yFkrIJaQISlVat85i
	 rdST5BkIkziQg==
Message-ID: <sashiko-outbox-255269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 7/8] selftests/perf_events: Add Minimal DWARF CFI
 deferred user unwind test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-trace-kernel@vger.kernel.org
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207212625.1532012-8-irogers@google.com>
References: <20261207212625.1532012-1-irogers@google.com>
 <20261207212625.1532012-8-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:21:00 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selftests/perf_events: caller_return_ip() keeps Thumb bit 0
  on __arm__
- [Medium] selftests/perf_events: unconditional skip masks missing
  deferred callchains
- [Medium] selftests/perf_events: undefined __always_inline on
  caller_return_ip()
- [Medium] selftests/perf_events: 64-bit __atomic_load_n() breaks 32-bit
  linking
- [Low] selftests/perf_events: report setup errors via
  ksft_test_result_error()
- [Low] selftests/perf_events: errno clobbered before check on main()
  error paths
--

commit c28fdaffbb579dcab695b1f40c41c7558e98e83d
Author: Ian Rogers <irogers@google.com>

selftests/perf_events: Add Minimal DWARF CFI deferred user unwind test

This commit adds the unwind_user_cfi kselftest under
tools/testing/selftests/perf_events/ to exercise deferred user-space
callchain unwinding across SP-based, VLA, stack-realigned, shrink-wrapped,
and anonymous JIT frame-pointer frames.

> diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tool=
s/testing/selftests/perf_events/unwind_user_cfi.c
> new file mode 100644
> index 0000000000000..fdf6ece237b0f
> --- /dev/null
> +++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c

[ ... ]

> +static __always_inline uintptr_t caller_return_ip(void)

[Severity: Medium]
Can this fail to build on musl toolchains because __always_inline is not
defined?

Unlike noinline, __noclone, and __aligned, __always_inline is not defined
locally, and neither kselftest.h nor tools/include/uapi/linux/types.h
defines it.

Even with exported kernel headers, include/uapi/linux/stddef.h only defines
__always_inline as plain inline, leaving __attribute__((always_inline))
unenforced so caller_return_ip() could capture the wrong return address.
Defining it locally as inline __attribute__((always_inline)) fixes both.

> +{
> +	return (uintptr_t)__builtin_extract_return_addr(__builtin_return_addres=
s(0));
> +}

[Severity: Medium]
Does caller_return_ip() leave Thumb bit 0 set on 32-bit ARM Thumb-2 builds?

This test enables __arm__, but on Thumb-2 link register return addresses
have bit 0 set and __builtin_extract_return_addr() leaves it intact.  In
contrast, arch/arm64/include/asm/unwind_user.h:unwind_user_strip_pac()
clears bit 0 (ip & ~1UL) on every unwound compat frame.

As a result, all expect_ip_* globals are odd while kernel-reported
rec->ips[i] entries are even, causing every exact IP comparison in main()
to fail on AArch32 compat tasks.  Masking with ~(uintptr_t)1 under #ifdef
__arm__ aligns the expected return addresses with the unwinder.

[ ... ]

> +	fd =3D (int)sys_perf_event_open(&attr, /*pid=3D*/0, /*cpu=3D*/-1,
> +				      /*group_fd=3D*/-1, /*flags=3D*/0);
> +	if (fd < 0) {
> +		if (jit_page !=3D MAP_FAILED)
> +			munmap(jit_page, page_sz);
> +		if (errno =3D=3D EACCES || errno =3D=3D EPERM || errno =3D=3D EINVAL ||
> +		    errno =3D=3D ENOSYS) {
> +			ksft_test_result_skip("perf_event_open(defer_callchain) unavailable: =
%s\n",
> +					      strerror(errno));
> +			ksft_finished();
> +		}
> +		ksft_exit_fail_msg("perf_event_open failed: %s\n", strerror(errno));
> +	}
> +
> +	mpage =3D mmap(/*addr=3D*/NULL, mmap_len, PROT_READ | PROT_WRITE,
> +		     MAP_SHARED, fd, /*offset=3D*/0);
> +	if (mpage =3D=3D MAP_FAILED) {
> +		if (jit_page !=3D MAP_FAILED)
> +			munmap(jit_page, page_sz);
> +		close(fd);
> +		ksft_exit_fail_msg("mmap failed: %s\n", strerror(errno));
> +	}

[Severity: Low]
Can munmap() or close() clobber errno before it is checked and printed on
these error paths?

Saving errno right after sys_perf_event_open() and mmap() fail preserves
the original failure code for both the skip-condition checks and
strerror().

[Severity: Low]
Should these setup failures use ksft_test_result_error() followed by
ksft_finished() instead of ksft_exit_fail_msg()?

Since ksft_set_plan(1) has already been called, ksft_exit_fail_msg() emits
"Bail out!" with a planned-vs-run count mismatch instead of recording a
setup error distinct from a failure of the unwinding behavior under test.

[ ... ]

> +	ring =3D (uint8_t *)mpage + page_sz;
> +	head =3D __atomic_load_n(&mpage->data_head, __ATOMIC_ACQUIRE);

[Severity: Medium]
Will this 64-bit __atomic_load_n() fail to link on 32-bit targets without
native 64-bit atomic loads?

mpage->data_head is a 64-bit __u64, so on targets such as RV32 or
arm-linux-gnueabi this lowers to __atomic_load_8 from libatomic, which
Makefile does not link.  Because the architecture check is a runtime skip
that keeps __arm__, __i386__, and __riscv enabled, this breaks linking.

Following tools/include/linux/ring_buffer.h:ring_buffer_read_head(), a
volatile load paired with __atomic_thread_fence(__ATOMIC_ACQUIRE) avoids
the libatomic dependency.

[ ... ]

> +	if (!got_deferred) {
> +		ksft_test_result_skip("No PERF_RECORD_CALLCHAIN_DEFERRED records\n");
> +		ksft_finished();
> +	}

[Severity: Medium]
Can this unconditional skip mask a regression when deferred callchain
delivery breaks on a kernel with CONFIG_UNWIND_USER enabled?

perf_event_open() accepts defer_callchain even without CONFIG_UNWIND_USER,
but PERF_RECORD_SAMPLE callchains distinguish the two cases: supported
kernels emit PERF_CONTEXT_USER_DEFERRED with a cookie, while unsupported
kernels emit PERF_CONTEXT_USER.

Inspecting PERF_RECORD_SAMPLE records allows skipping only when the kernel
lacks CONFIG_UNWIND_USER, while failing if deferred delivery was promised
but no PERF_RECORD_CALLCHAIN_DEFERRED record arrived.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207212625.1532=
012-1-irogers@google.com?part=3D7

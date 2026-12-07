Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675429;
	b=sfDgYFTzK1mYeYUj88c7KNJ/3cFuhaGClXFu1hB5UFYkBwO47OlRzzYRv5+vsyotZLRH
	 7VXPlPUDVSPGTqz+enY5X5HN1PmFOozZaCcUZPwcsUsQ+pKm6/L5EBgHbSU3U0Jxjaex1
	 UGM1ckYECDSjwNaK/trFC8zLmNisVF7/D3dCvAOqsW99xx4aiMT8zWwc1z3jXeCxXALG0
	 urltWizjW/CSMlHaoecNz5KUN9SkTGHEjivKA22aSk3SiqQlcHSwAjRPYne7ITCWK7Kci
	 WzOOYsWnuqWX3hirNmrTNaEpWTKt5HZxCiy+RvWlOLorTAdIp5ckIANEDqEjR/zh4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675429;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lVWANvDfiQM8eShqoFrb0PF4++dQBZFCCzv8he0Ggug=;
	b=RgXcuuCocM4QIlSF0qh74RzW8gHCSvPfhEsv/sxUc2sTCRXy/mLnxuLSDcXKQdqDckim
	 aPs1GfdJIZgQSFxWrdnRtyRqJwQYxo0TeBh7OHDP3e2YfuokjQMnb8VuoXKeXqya++YCs
	 qJio02S5br9074+gZ/ihdRRonbfjHMsgN3+QYNScJJiwz0ff64zeEW4CNTw/JI/ApgfRQ
	 Jut6kjHLU6oBeSHl01VRL2WNP66K9i7X6D5udp66vKp4cDHmOMXnzzUiXHIjW74uwA/RW
	 Pz835kYAA27vcYjMJZBnBAWNuL3/6yWz4MkhjB8Of14KbM/nAEn7ZhhU1Jr68Bfw7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKRJmg0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFC2606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKRJmg0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AFFB1F00936;
	Mon,  7 Dec 2026 20:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675429;
	bh=lVWANvDfiQM8eShqoFrb0PF4++dQBZFCCzv8he0Ggug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GKRJmg0S54x05DfdlaD7c8yER2lCRkLZRrjNOygrS8/ugf5aNbKt0GFpaUn0vmsOA
	 hf4bTQfsKXr6cGckI/32Tj4uItsafp6YbJY1E/B8lfmTa/UCLJWdRF5yAmvoOXH/Bv
	 9XO54EaO1jyweJHGR+I26Od55FGpajPTuPPmveUXEmqTyenMqYvNbU4mu9xS4v0GNh
	 epDrKaO9/e5jrhEnk1T4HyNoiLnLXQw6NF8rXKHuvKNW9tABsWPghtUSDwy+L2+4WR
	 +6QhAcAUotfUqz7lxfTukN0WsGHyWdvFbDN5JYt08ISg1vfcwaDmLFDQZSy3jBQ5kX
	 1cQfT3K1iHDZQ==
Message-ID: <sashiko-outbox-255022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/40] timekeeping: Add a test for auxiliary to
 monotonic clock conversions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-15-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-15-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:30:28 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] timekeeping: uninitialized struct tk_aux_mono_conv in
  mono_conv()
- [Low] timekeeping: undocumented rename of time_test.ko to
  time_tests.ko
- [Low] timekeeping: missing linux/export.h include in timekeeping.h
--

commit 44d92604104c0e29b8630584123311f5551847d1
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Add a test for auxiliary to monotonic clock conversions

This commit adds a KUnit test suite in kernel/time/aux_clock_test.c for
converting timestamps between auxiliary clocks and the monotonic clock,
exports the helper functions for the test module, and builds it alongside
time_test.o.

> diff --git a/kernel/time/Makefile b/kernel/time/Makefile
> index eaf290c972f95..0e7331a8e1ada 100644
> --- a/kernel/time/Makefile
> +++ b/kernel/time/Makefile
> @@ -32,4 +32,6 @@ obj-$(CONFIG_TEST_UDELAY)			+=3D test_udelay.o
>  obj-$(CONFIG_TIME_NS)				+=3D namespace.o
>  obj-$(CONFIG_TIME_NS_VDSO)			+=3D namespace_vdso.o
>  obj-$(CONFIG_TEST_CLOCKSOURCE_WATCHDOG)		+=3D clocksource-wdtest.o
> -obj-$(CONFIG_TIME_KUNIT_TEST)			+=3D time_test.o
> +obj-$(CONFIG_TIME_KUNIT_TEST)			+=3D time_tests.o
> +time_tests-y					:=3D time_test.o
> +time_tests-$(CONFIG_POSIX_AUX_CLOCKS)		+=3D aux_clock_test.o

[Severity: Low]
Was renaming the module from time_test.ko to time_tests.ko intentional?
The commit message does not mention this change, and it breaks existing
scripts or users running modprobe time_test.

Keeping aux_clock_test.o as a separate module would preserve time_test.ko,
avoid coupling auxclock with the slow time64_to_tm_test_date_range test,
and keep EXPORT_SYMBOL_FOR_MODULES() scoped to aux_clock_test.

Also, MAINTAINERS lists kernel/time/time_test.c individually without
covering kernel/time/aux_clock_test.c.

> diff --git a/kernel/time/aux_clock_test.c b/kernel/time/aux_clock_test.c
> new file mode 100644
> index 0000000000000..93666c9d2507d
> --- /dev/null
> +++ b/kernel/time/aux_clock_test.c

[ ... ]

> +static void mono_conv(struct kunit *test)
> +{
> +	const struct mono_conv_test_case *params =3D test->param_value;
> +	struct tk_aux_mono_conv conv;
> +
> +	setup_aux_mono_conv(&conv, params->speed_difference_percentage,
> +			    params->mono_base, params->aux_base);

[Severity: Medium]
Is conv passed uninitialized into tk_aux_capture_mono_conv()?

mono_conv() declares conv on the stack without initializing it and passes
it through setup_aux_mono_conv() to tk_aux_capture_mono_conv(), which
reads conv->mono_mult and conv->aux_mult before computing the conversion
multipliers.

This reads uninitialized stack memory on every test run, triggering KMSAN
reports and skipping multiplier calculation if stale stack bytes happen to
match.  Zero-initializing conv (struct tk_aux_mono_conv conv =3D {};) fixes
this.

[ ... ]

> diff --git a/kernel/time/timekeeping.h b/kernel/time/timekeeping.h
> index 936e189fd1dd7..0fd9ac7cb4634 100644
> --- a/kernel/time/timekeeping.h
> +++ b/kernel/time/timekeeping.h

[ ... ]

> @@ -36,4 +42,10 @@ extern seqcount_raw_spinlock_t jiffies_seq;
> =20
>  #define CS_NAME_LEN	32
> =20
> +#if IS_MODULE(CONFIG_TIME_KUNIT_TEST)
> +#define EXPORT_SYMBOL_FOR_TIME_TEST(_symbol)	EXPORT_SYMBOL_FOR_MODULES(_=
symbol, "time_tests")
> +#else
> +#define EXPORT_SYMBOL_FOR_TIME_TEST(_symbol)
> +#endif
> +
>  #endif

[Severity: Low]
Should kernel/time/timekeeping.h include linux/export.h?

EXPORT_SYMBOL_FOR_MODULES() is used here without including linux/export.h,
which leaves the header not self-contained when CONFIG_TIME_KUNIT_TEST=3Dm
and triggers a warning from scripts/misc-check under make W=3D2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D15

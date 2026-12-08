Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694844;
	b=zbtJIAgsTgOTpP4PekAAay0tY4+V4xfPA07Evhyz6ELbk1Otq44FKgVwXbPm/dZxitwT
	 qUkT03e64X1QVY9PhM/xRs2CnhUTH44afuRV0vEZLDgX3Q1DWlMLVxSg1S1ifR6+NLHcm
	 K8+lmMk/D1thx4CMyyEbngPlILdbrLk84nxQ4Lv2mxPXm26Ehz7HOJIDfj64g55mcLhm0
	 N4t65E2t0xIqCNwEinSkWoqM0SJUvDV5Jm+iPJGdxplIvyZPEnW00Vc8jTbAOEv6Yxoib
	 tKMRf5M5QOnrw77sOZ0FA3iqu0RojXQT6TvdOdXGAf0+cBWhvB+BRrbZsnmO4a7QEKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m9yc8kQvDtqDLdDgIYLtp+aYzTGGRY1AhzzooRXYtLU=;
	b=sT3B2AQeQU+RjhX0ZXvXxI/kWRoPqJyykGLRyKeI2w9tAkjktMQkyn02A6dF6uz6jilM
	 01CdIDAmmy9f8gqzbEXHfSXXfU9tOqEbHKT88qK5JjmxT2xqlYwPw6du+gl6S3ypzsxsC
	 Rg80GoU7kHg4//eQdWsUtyzGYBIqqqXEGodr1UdwIxGJvkYzO8vi0C7b3j/ISyoBpp7Tt
	 wn7uX912oykbYdYFRY2jsAEtTciNiKPPLZq53CTv37gHtE2D7by+4KOGHl+G68WBysym0
	 bdEF7VLec4t9AsvQOoKtjZ+OAQOFVsQrRS+LfMYSFKoO88PXskJfucZ24HsLiGNaDGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4RXeWy1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D947F606A32D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4RXeWy1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7021F0092B;
	Tue,  8 Dec 2026 01:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694844;
	bh=m9yc8kQvDtqDLdDgIYLtp+aYzTGGRY1AhzzooRXYtLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B4RXeWy1LEpO2DhZ1Pg5ZeevxjdXuKhVmHHNXojhRS6o08YxbKWQuNS2018kPlANj
	 jjBkLbBQYpwnAPL5teRzH8gaC8M80StKI+2gxq2XyWnTYe2X6dh+47yhn8X72KkxTM
	 Sk4Mq7RInuLL3EL9KFzEVJjJRmW7+l8rRFcvVJnkovkkpw9x4m8YUd7FuEoBLTs8tv
	 +eFaWtWWLoqxhn+khimLOyWNyjbBgqxLmTUYyv1G2xI18yPqVHDU+TZot35tFEpV7Y
	 hknfQwA7BzLVENag6gS9ikW8LyFzfBBCd40fVf5YmEzJJHJl3Pbcc6O2IeMG6f/Zrj
	 JXgzGuL7mlXcw==
Message-ID: <sashiko-outbox-255577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 37/40] selftests: timers: nanosleep: Test auxiliary
 clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-37-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-37-0cd360894879@linutronix.de>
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
Date: Tue, 08 Dec 2026 01:54:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/timers: silent KSFT_SKIP without reason in nanosleep.c
--

commit 03c11307ce72b76f3d932822436020ff8427f1b7
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

selftests: timers: nanosleep: Test auxiliary clocks

This commit adds CLOCK_AUX + 0..7 to the list of tested clocks in the
nanosleep selftest and skips the remaining-time test when timer_create()
returns EOPNOTSUPP.

> diff --git a/tools/testing/selftests/timers/nanosleep.c b/tools/testing/s=
elftests/timers/nanosleep.c
> index b45e4c8552599..3be7de68dd256 100644
> --- a/tools/testing/selftests/timers/nanosleep.c
> +++ b/tools/testing/selftests/timers/nanosleep.c
> @@ -101,8 +101,11 @@ static int nanosleep_test_remaining(int clockid)
>  		return KSFT_FAIL;
> =20
>  	ret =3D timer_create(clockid, NULL, &timer);
> -	if (ret)
> +	if (ret) {
> +		if (errno =3D=3D EOPNOTSUPP)
> +			return KSFT_SKIP;
>  		return KSFT_FAIL;
> +	}

[Severity: Low]
Should this skip include a reason string explaining why the test was
skipped?

nanosleep_test_clock() passes the returned KSFT_SKIP directly to
ksft_test_result_report(), which logs only the clock name and
"(remaining)" without noting that timer_create() returned EOPNOTSUPP.

Logging the reason via ksft_print_msg() or including it in the skip
message would follow kselftest conventions against silent skips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D37

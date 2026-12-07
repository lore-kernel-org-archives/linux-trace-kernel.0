Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680519;
	b=LOaCcgtkJ1hkNO77zoX3ZVUD90Jf6piPQH9YGKlBNB/45wq1/uGX1SRQm/ytVpXSXB43
	 nnsJDiXx2bfEMGWHjuKTcJdejqYbXlyhAzi2Z0KqJNlhO3CCtpTFStw9bK84NP1EN7nia
	 O2Z+xvpjcLl5fN90CDqwcc1+GYKG5stWhBRA3zcIwrdechIyFNCxNKYkr9eK8Ckn8VVjc
	 DN/SNDbzXLZlhXH/G4YENbm/YL6jLk83VifwVB7aMg5pGXBUd01QuRMKv3E12VFq3v8R5
	 1HhcRtb1mJ+7rX88RP1Uy6ZbO0J0QPqx2p8c/ymvHFn2uuI+30dGyJWYy/6V/HDS+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ptMJLAtozQ9tqB/hPqVqbUqDh6BWQWcQvKuGZJGuWLg=;
	b=Gu67pGo/3rSFKBT65Jk74X45iMxA7T7z+CKB+YMpQpg6qo9IvA19Aq3IbNGEQoVGOEdj
	 LckytD6pjHUIuRH/rha6uUG3JQFMUa4EbzoOgdNok/glNjvx2XGKpFgQwaaZZeFMiXbj+
	 dERKTzNr/OK/qgRTIzze6mtmsPit7UMJF+b1gfFjQYZiY3kEeHKm5pT+xJJFpvOneT99B
	 T93Fxocp87s2cWi5vA2jSxVyFgAvP1yM0eygc0eeC0GaHKflilO1JsOtMj5isO4NS2kP6
	 cNlmu+GdfO8XCitzZ42+Edq4yGOnixY90KClyoo9fSxGsxnmxx85asUTsfh+v7w5T2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOUAmlI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958E7606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOUAmlI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240351F00936;
	Mon,  7 Dec 2026 21:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680519;
	bh=ptMJLAtozQ9tqB/hPqVqbUqDh6BWQWcQvKuGZJGuWLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOUAmlI+IjZCkGGzjovMQwQ7jmbYsMQ6vrX9uJIC+JGpXbXN0q9v5w68EoblHjQvi
	 MeSLO1Kpqi3m7+Jz2Vm3EviqkAe7HpnCggLsjaocfsWYVUUf3Mtlm+QMxK7/wmZfKY
	 7fdiH9p3r8u//yQO+gO2NviwLE4Hjqdtd19k3yPdDER67VyUYQkI8hWUNTVC5rBA3g
	 0fPlg4qaTgfqUG1LiOeygFGoIqZtrGbcH7ah+BvxBnE29kyDhYZXcoPufcZsNrZ5W4
	 GwBeD2L0OtcMsoHJuTHAtOAFST4ZOHo/Jlh8leBU7p2Ff2p/XduvcCTQp46OgNjezm
	 SWUOAnFASwGcw==
Message-ID: <sashiko-outbox-255215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/40] tracing/timekeeping: Decode auxiliary clock IDs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-21-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-21-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:55:18 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing/timekeeping: trailing comma in decode_clockid()
  breaks trace parsers
- [Low] tracing/timekeeping: missing linux/build_bug.h include for
  static_assert()
--

commit 253cccca0352155e960bcbc768d93356a59287ce
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

tracing/timekeeping: Decode auxiliary clock IDs

This commit extends decode_clockid() in include/trace/misc/timekeeping.h
to decode auxiliary clock IDs CLOCK_AUX0 through CLOCK_AUX7 when
CONFIG_POSIX_AUX_CLOCKS is enabled.

> diff --git a/include/trace/misc/timekeeping.h b/include/trace/misc/timeke=
eping.h
> index 28b23a23d385f..c1e76f454753f 100644
> --- a/include/trace/misc/timekeeping.h
> +++ b/include/trace/misc/timekeeping.h
> @@ -5,10 +5,31 @@
> =20
>  #include <uapi/linux/time.h>
> =20
> +#ifdef CONFIG_POSIX_AUX_CLOCKS
> +
> +#define _aux_clock_clockid_symbols					\
> +		{ CLOCK_AUX + 0,	"CLOCK_AUX0"		},	\
> +		{ CLOCK_AUX + 1,	"CLOCK_AUX1"		},	\
> +		{ CLOCK_AUX + 2,	"CLOCK_AUX2"		},	\
> +		{ CLOCK_AUX + 3,	"CLOCK_AUX3"		},	\
> +		{ CLOCK_AUX + 4,	"CLOCK_AUX4"		},	\
> +		{ CLOCK_AUX + 5,	"CLOCK_AUX5"		},	\
> +		{ CLOCK_AUX + 6,	"CLOCK_AUX6"		},	\
> +		{ CLOCK_AUX + 7,	"CLOCK_AUX7"		},
> +
> +static_assert(CLOCK_AUX + 7 =3D=3D CLOCK_AUX_LAST);

[Severity: Low]
Should this file include linux/build_bug.h for static_assert()?  Only
uapi/linux/time.h is included here, so including this header standalone
under CONFIG_POSIX_AUX_CLOCKS fails to compile unless an earlier header
transitively pulled in linux/build_bug.h.

> +
> +#else /* !CONFIG_POSIX_AUX_CLOCKS */
> +
> +#define _aux_clock_clockid_symbols
> +
> +#endif /* CONFIG_POSIX_AUX_CLOCKS */
> +
>  #define decode_clockid(type)						\
>  	__print_symbolic(type,						\
>  		{ CLOCK_REALTIME,	"CLOCK_REALTIME"	},	\
>  		{ CLOCK_MONOTONIC,	"CLOCK_MONOTONIC"	},	\
>  		{ CLOCK_BOOTTIME,	"CLOCK_BOOTTIME"	},	\
>  		{ CLOCK_TAI,		"CLOCK_TAI"		},	\
> +		_aux_clock_clockid_symbols				\
>  	)

[Severity: Medium]
Does the trailing comma before ')' in decode_clockid() break userspace
tracefs format parsers?

When CONFIG_POSIX_AUX_CLOCKS is enabled, _aux_clock_clockid_symbols ends
with a trailing comma; when disabled, it expands to empty and leaves the
comma after CLOCK_TAI before ')'.

Because TP_printk() stringifies __print_symbolic() arguments verbatim
into the tracefs format file, libtraceevent-based tools such as perf and
trace-cmd emit parse errors when reading events using decode_clockid().

Placing the conditional entries before an unconditional final entry
avoids the trailing comma in both configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D21

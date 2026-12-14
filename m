Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270582;
	b=5qXk3ioxMAz/HIZShwLqlLFHznpD5wnpGTwjbz8g+tI6vliyR1Jwscz9gtgszZsqzvin
	 KKowYhg3c4kvGFsr3AHup9+Hgav+sQURSIUhyj1GaSEj5jUpmbVDbj8mTKV0scoujiNGv
	 1GhQ2Nuy/G8z/676SQZ+qM49K80DfMOyUj169Xa02PXpk3EJUiEABR7CA8nrMthVEbOs2
	 E6NlgCWYuNK+7LWQXVxBgxj65zMevPcgQOIlXLrb67AKNMZxuJvmqC2i6FOqnsr15ceL+
	 7Zw9klEZDuZSuK2nH0E0MdivETAayR33n80cKOwenVqr/QS4dO46o8V3mJBp6R1Uydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pxMQG+KuefHFESoT+GG94fca3zjXS3CLqbiel//X8PU=;
	b=rVUv0npY75D3HK20Qm58SySJPSQRjIJecZ/nKCnsV07GTFm5BouRTA3xnBN8SX7x66To
	 4v9uMnnAwTCEsRCBgvJzXznuV3PugIoKyzd1dhkvzR05wYYaUPcL2R1UTHg3Q2la/2CvS
	 lr4gyTZWFeQiZXIFAey5AnPdRImrQELzorRQxJYJj3cINmU3bOqXsAVUEmk5la/EiOjEN
	 APGDitlc4Sk3FCYGzxPymrjv3XVfxnE6U8x4aFGyu59CbBW6Js2JGhpVIwmZ5jyqnhPlY
	 bUdBNIeLRGmL+xrCi1tL8pJBdJuIQc5c1cOODPJbEOPuu1lzQwkrd23Lev5l1AarhWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="axN4yEN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7051A606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axN4yEN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E83B1F01564;
	Mon, 14 Dec 2026 17:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270582;
	bh=pxMQG+KuefHFESoT+GG94fca3zjXS3CLqbiel//X8PU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=axN4yEN/4sG7WaoZ/eCTb1/C7d3NvU0Qzw1ThZeC5KycL7dVjX8TBfDlcxyhXeYHk
	 E+CQCBWahBOjjznLbTTssmhQAPvRp64ScsJfMQm0nP9Nklj2LZp4HxA4bPpK+i/tA8
	 LhunH89IjHuqZ1a1l0VHqPxOB+HDuLKSE/yRq3yaqG8QR/wAMNHWt4xV28rIrTQYUE
	 o78A7gQPlh3dQcUag5LVIXsa5BMMW8bSwqaFs8A58sYDMVYxB7Jp253TLQcmLga1yC
	 KzOK5rpGbpHGOfTFANDGPbQWpuC+YoZlYF4kSCpb1IVd5+kB/RxVWk7rHP5dtM74gl
	 Z1xA22Ksn/yFg==
Message-ID: <sashiko-outbox-269201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Batch evaluation maps by trace system
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Fainelli" <f.fainelli@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OlRSQUNJTkc=?= <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <20261214173817.4179345-1-f.fainelli@gmail.com>
References: <20261214173817.4179345-1-f.fainelli@gmail.com>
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
Date: Mon, 14 Dec 2026 17:49:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracing: update_event_printk() early return aborts batched eval
  maps
--

commit 2c6968a5c9a38cfab07d5e8e18852380e2a5cee1
Author: Florian Fainelli <f.fainelli@gmail.com>

tracing: Batch evaluation maps by trace system

This commit batches contiguous runs of trace_eval_map entries for the
same trace system in trace_event_update_all() so update_event_printk()
and update_event_fields() scan each event once per run instead of once
per map.

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 0d4195b43208e..8b8d1086dfccf 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c

[ ... ]

> @@ -3629,8 +3629,16 @@ static void update_event_printk(struct trace_event=
_call *call,
>  			continue;
>  		}
>  		if (isalpha(*ptr) || *ptr =3D=3D '_') {
> -			if (strncmp(map->eval_string, ptr, len) =3D=3D 0 &&
> -			    !isalnum(ptr[len]) && ptr[len] !=3D '_') {
> +			for (i =3D 0; i < nr; i++) {
> +				struct trace_eval_map *map =3D maps[i];
> +				int len;
> +
> +				if (*map->eval_string !=3D *ptr)
> +					continue;
> +				len =3D strlen(map->eval_string);
> +				if (strncmp(map->eval_string, ptr, len) ||
> +				    isalnum(ptr[len]) || ptr[len] =3D=3D '_')
> +					continue;
>  				ptr =3D eval_replace(ptr, map, len);
>  				/* enum/sizeof string smaller than value */
>  				if (WARN_ON_ONCE(!ptr))

[Severity: Low]
Does the return after WARN_ON_ONCE(!ptr) now abort substitution for all
other batched maps in call->print_fmt?

Previously, update_event_printk() ran once per map, so returning when
eval_replace() failed only abandoned that map.  Now it receives a whole
same-system run at once, so returning leaves later valid maps in the
batch unreplaced in call->print_fmt for userspace tools like perf.

Since eval_replace() returns NULL before modifying ptr, saving its
result in a temporary pointer and falling through to skip_more on NULL
would skip only the failing token while continuing the scan for the
rest of the batch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214173817.4179=
345-1-f.fainelli@gmail.com?part=3D1

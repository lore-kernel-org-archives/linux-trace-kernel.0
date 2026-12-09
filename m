Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835270;
	b=DdNH4JmlXCRdggg30tRMUH8ZNr8YDWNLsyTTw0tenKtb1ZocBwHaEEjl9hhQ1Z+CXbKi
	 xRaJFVytrnoD2WbShWekJXVbyjQRfKlY5ULTjk1DO4OezKD1JJch7ZpG6aX9AIzRwtsM6
	 kpHDi4TSyexg+45pMn7+4ACQ8wjv0zkbYLHezWbszcjLiWIpC1lLcdH4hv0DExT+3d8q0
	 tMsmkZ3g9a9MCRN5KNVaZpT5IWZUxGunoI9teKswKfjhE4/pNqdf2wPi8HpeYNS2Nrb2M
	 /mfYjKEpTDWilQsKkO9DaAaKkLPh7zrHkBhqOCR2iHd1eam72jjCZFENiibR9f2QR2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d3LTvYt6vWtRRuGSA60XLQOj1VcDzAxGlSPdDA3hRdQ=;
	b=Xaeih5jnBGujFvG/DIBF5bStj06ThGNFe9NggZslOISdYDK65hagB8eUMhwcBciMBuaB
	 D7hsPWZ2Whv5+axkGOXcDix9FMxpeSeYK7odxdSLuZetZQFs53vA32r8K38sRW/UJ02RM
	 cqRhHTkz6bwzC3JeXsZ7UW8huBpVniOUlNIq1+5TizVInxp7S6nU3/vr01j4KbaG+LY73
	 eXeAqawKL1kVrHAmA3Cdczu9PQJhT++F5u5NtKfD6uvRAwM3dwo120vWQKgS99cOQduqZ
	 VFG4ZLU6W7xa44J5tCIcJcNj0Mb3cJCPVeIPEyY550+MoWocxZa4uQKLvqCcDQYoJhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gst66xnp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA0D606A31D;
	Wed,  9 Dec 2026 16:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gst66xnp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE781F0092B;
	Wed,  9 Dec 2026 16:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835269;
	bh=d3LTvYt6vWtRRuGSA60XLQOj1VcDzAxGlSPdDA3hRdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gst66xnpICLpfvfLjurNXl7Pk5Wj29nQfXtEHkOd2/I/cNiw0skls0E0r1xW5R3HX
	 8BDQBiObsy2dRmeJozBdcTXBeReIV7NNleJRjSFvT5YCmtNVv7iq1ebVz0UkwXjGuT
	 g53WsLnMU2B8nbOy+0n0xwWpOIq4Lv2AQNtoYUPkR7bDXlV+5jHl1ktW9/nQgqu44Z
	 uBLtwQFcXHhyU+uApacKWST1oHf/cAlYIhaPvJd9v3wYjq0qx8dv9dUE6SBeJgkpUp
	 AsXofr0vpSjtO0ueKVja3WZiXBx8cA7yHhqSXqGMKRK3ITsUXw7WGWYO02lzqnUzuS
	 5+zaWODCEalcA==
Message-ID: <sashiko-outbox-259200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] uaccess: Refuse and warn on more user accesses
 without an mm
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Jim
 Mattson" <jmattson@google.com>, "Jens Axboe" <axboe@kernel.dk>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>, "David
 Laight" <david.laight.linux@gmail.com>, "David Hildenbrand" <david@kernel.org>, "Chris
 Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh
 Nguyen" <dinguyen@kernel.org>, "Simon Schuster" <schuster.simon@siemens-energy.com>, "David
 Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "KP
 Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
In-Reply-To: <20261209163830.476066-9-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-9-jthoughton@google.com>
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
Date: Wed, 09 Dec 2026 16:54:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] uaccess: missing uaccess_without_mm() in iov_iter csum user copy
  helpers
--

commit 8fcfcc51ba3a57d7c9ce7ad32ca5fdb886abcd66
Author: James Houghton <jthoughton@google.com>

uaccess: Refuse and warn on more user accesses without an mm

This commit adds uaccess_without_mm() checks to strnlen_user(),
check_zeroed_user(), and four iov_iter user copy helpers in lib/iov_iter.c
so they warn and fail when current->mm is NULL.

> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index 61055cce3f421..1738abf9a6131 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -204,6 +204,8 @@ static __always_inline
>  size_t copy_to_user_iter_mc(void __user *iter_to, size_t progress,
>  			    size_t len, void *from, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	if (access_ok(iter_to, len)) {
>  		from +=3D progress;
>  		instrument_copy_to_user(iter_to, from, len);
> @@ -277,6 +279,8 @@ static __always_inline
>  size_t copy_from_user_iter_nocache(void __user *iter_from, size_t progre=
ss,
>  				   size_t len, void *to, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	return copy_from_user_inatomic_nontemporal(to + progress, iter_from, le=
n);
>  }
> =20
> @@ -296,6 +300,8 @@ static __always_inline
>  size_t copy_from_user_iter_flushcache(void __user *iter_from, size_t pro=
gress,
>  				      size_t len, void *to, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	return copy_from_user_flushcache(to + progress, iter_from, len);
>  }
> =20
> @@ -451,6 +457,8 @@ static __always_inline
>  size_t zero_to_user_iter(void __user *iter_to, size_t progress,
>  			 size_t len, void *priv, void *priv2)
>  {
> +	if (uaccess_without_mm())
> +		return len;
>  	return clear_user(iter_to, len);
>  }
> =20

[Severity: Low]
Should copy_to_user_iter_csum() in net/core/datagram.c and
copy_from_user_iter_csum() in net/core/skbuff.c also check
uaccess_without_mm()?

Those two callbacks are the remaining iov_iter user step functions that call
arch-specific helpers (csum_and_copy_{to,from}_user()).  On architectures
such as x86, those helpers call user_access_begin() directly, bypassing
copy_{to,from}_user() and uaccess_without_mm().

As a result, passing a user-backed iov_iter to csum_and_copy_to_iter() or
csum_and_copy_from_iter_full() with a NULL current->mm will neither warn nor
refuse the access on those architectures, unlike architectures using the
generic fallback in include/net/checksum.h.

Adding an early if (uaccess_without_mm()) return len; to both helpers would
make the coverage consistent across architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209163830.4760=
66-1-jthoughton@google.com?part=3D8

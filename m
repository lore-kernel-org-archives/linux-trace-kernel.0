Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678716;
	b=deEP2635NowXJRFaNwOo3O9dFkRzzZouq90py+8x3QqLdIRN1HtYxEUKuwRTHt1GJ2cb
	 d735kHIfSU+BAiCSFfZhsJT5bUrWzl0TRY/KQQepL8NaPBwH28oPNXltLT71EhT+bsYBx
	 42lYz0S0dkWivV2KTmWJtRj1YgEAR3UMXC+uG7D5qKoRmc3DMN5rQb9M1h6C6B6I2pDok
	 gUkq+aa6m9EI2bAaEqBUo8X0wpcRWurO11SYf1GZeVD1ErjwiNSfHRLF9M14UaIjPlKeM
	 tD6JCduzdvTS9Ji2VhkaOXsby7Mkn/Fv5ycGJ0w5H16D7jZuCBoqYRVVp5QU3aoOujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JdeGXr/iA7ZcSbIWqlLtCfMbm+oSECu2dXSR4dOBb3U=;
	b=NhOE6OlAAXwxjrHtx1I9Sr1I8xGFjFASIU2qB7p6iNSf0P9nScYXO7Oci59Yidumf98w
	 b31tx8IeiEwg+j9N5dR8UyK4QZGsPtIUkAbY+bRUSQbZvCzeZIRw9Ecn38pLg+SEB+yZD
	 xaJRSOozf9J2Ur6XRbUFGRnpC2dJ6JjOsbUvFBAxzunu4XwF8u5ZdfekF/rnJtiZRFHVe
	 RmwVGmhgiJoa4piGTgScVlmy2pCg/tV/x78ttuUm5v486IofEa6nqmD9Doddb1/LrQHAI
	 35BiYP0JLuXYwfqvvX0xxpjwnT5zZYweUroJKjHTo/3uLF2QlsovI8DJORISY3Yhgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBlB5R0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC0B606A31C;
	Mon,  7 Dec 2026 21:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBlB5R0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22B881F0093B;
	Mon,  7 Dec 2026 21:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678716;
	bh=JdeGXr/iA7ZcSbIWqlLtCfMbm+oSECu2dXSR4dOBb3U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JBlB5R0hs/yeHnnuttGjs+yq4QUHH4f0Eaf2nQuSAATrvUfgtLPKAUzzZwIXyt4aa
	 IPnmJj/+K4FV1XAABqm1ZTMosANFgB9a/AiFn/SPpmT0QMIXUqQFgfTEhMYjr/NvDN
	 bQgkqFGUhCDhvihUdW1cLEMqspYxmO1PmVJb3aNiJfNIBGTXKp85SkK3p7bXcJku/T
	 kEb+yFVl1dhZX5iJ8QbanmZeDS5+BXttz4T69kO1xOEHyMwECvpcJbAWJ4U8vLXyQ4
	 dLC28dKRUBQnVrkT/KS6DKx5e1a1vOL2kcaDsIyfw6yxdPYVZIc/LfNaualfeaPP4l
	 DZQ8H9QXISsWw==
Message-ID: <sashiko-outbox-255156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] fprobe: Use unique IDs to tell fprobes apart
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207202447.15984-1-mason@kernel.org>
References: <20261207202447.15984-1-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:25:15 +0000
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
- [Medium] fprobe: 32-bit headers collide with stale fgraph_ops
  timestamps
- [Medium] fprobe: fprobe_registered() regresses to full-table scan
  under fprobe_mutex
- [Low] fprobe: 32-bit next_id wraparound can reuse IDs on sleeping
  shadow stacks
- [Low] fprobe: removing asm/fprobe.h leaves arch headers and Kbuild
  entries orphaned
--

commit 1b6346bd3343007bef8aae14146afd468abd5ff4
Author: Chris Mason <mason@kernel.org>

fprobe: Use unique IDs to tell fprobes apart

This commit replaces the fprobe pointer stored on the function-graph shadow
stack with a unique per-registration ID and re-keys fprobe_table by that ID,
so fprobe_return() does not mistake a newly allocated fprobe reusing the sa=
me
memory for an unregistered one.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 47d565a1e2c56..b6beaff7c12cf 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -15,8 +15,6 @@
>  #include <linux/slab.h>
>  #include <linux/sort.h>
> =20
> -#include <asm/fprobe.h>
> -
>  #include "trace.h"

[Severity: Low]
Does removing asm/fprobe.h leave the arch header encoding files orphaned?

kernel/trace/fprobe.c was the only user of asm/fprobe.h, so
include/asm-generic/fprobe.h, the arch fprobe.h headers for loongarch,
powerpc, and s390, and the generic-y +=3D fprobe.h entries for arm64, riscv,
and x86 are now unused.

Switching from ARCH_DEFINE_ENCODE_FPROBE_HEADER to CONFIG_64BIT also changes
LoongArch from 2-word to 1-word headers without mentioning it in the commit
message.

[ ... ]

> +/* Check existence of the fprobe */
> +static bool fprobe_registered(struct fprobe *fp)
> +{
> +	struct fprobe_hlist *fph;
> +
> +	lockdep_assert_held(&fprobe_mutex);
> +
> +	/* Only a registered fprobe has an ID, so look for the address */
> +	for (int i =3D 0; i < FPROBE_TABLE_SIZE; i++) {
> +		hlist_for_each_entry(fph, &fprobe_table[i], hlist) {
> +			if (fph->fp =3D=3D fp)
> +				return true;
> +		}
>  	}
>  	return false;
>  }

[Severity: Medium]
Can this full-table scan regress registration and unregistration scalability
under fprobe_mutex?

Every new register_fprobe_ips() misses in fprobe_table and now walks all 64
buckets and every registered fprobe, turning bulk attach or detach of N
fprobes (such as BPF kprobe_multi links) from O(N) into O(N^2) under the
global fprobe_mutex.

Unregistration via unregister_fprobe_async() also runs this full scan twice,
once before calling unregister_fprobe_nolock() and again inside
del_fprobe_hash(), even though del_fprobe_hash() already has fph->id and
could check find_fprobe(fph->id) =3D=3D fp in O(1).

[ ... ]

>  static int add_fprobe_hash(struct fprobe *fp)
>  {
> +	/*
> +	 * This sets the top bit of 64-bit headers, to tell them from times that
> +	 * an earlier fgraph_ops with the same index left on the shadow stack.
> +	 */
> +	static unsigned long next_id =3D (LONG_MAX >> FPROBE_DATA_SIZE_BITS) + =
1;
>  	struct fprobe_hlist *fph =3D fp->hlist_array;
>  	struct hlist_head *head;
> =20
> @@ -134,7 +154,13 @@ static int add_fprobe_hash(struct fprobe *fp)
>  	if (WARN_ON_ONCE(!fph))
>  		return -EINVAL;
> =20
> -	head =3D &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
> +	/* The counter can wrap on 32-bit, so skip 0 and the IDs in use */
> +	do {
> +		fp->id =3D next_id++;
> +	} while (!fp->id || find_fprobe(fp->id));
> +	fph->id =3D fp->id;

[Severity: Low]
Can 32-bit wraparound of next_id reuse an unregistered ID still on a sleepi=
ng
task's shadow stack?

find_fprobe() only checks currently registered fprobes, so after 2^32
registrations on 32-bit CONFIG_FPROBE kernels (RV32, PPC32), next_id can
reassign an old ID to a new entry-only fprobe.  When the sleeping task later
returns, fprobe_return() calls fp->exit_handler() without checking for NULL.

Using a unified 64-bit ID and 64-bit header on both 32-bit and 64-bit would
avoid wraparound in the same two-word shadow-stack footprint on 32-bit.

[ ... ]

> @@ -202,24 +222,22 @@ static inline bool write_fprobe_header(unsigned lon=
g *stack,
>  	if (WARN_ON_ONCE(size_words > MAX_FPROBE_DATA_SIZE_WORD))
>  		return false;
> =20
> -	fph->fp =3D fp;
> +	fph->id =3D fp->id;
>  	fph->size_words =3D size_words;
>  	return true;
>  }
> =20
>  static inline void read_fprobe_header(unsigned long *stack,
> -					struct fprobe **fp, unsigned int *size_words)
> +					unsigned long *id, unsigned int *size_words)
>  {
>  	struct __fprobe_header *fph =3D (struct __fprobe_header *)stack;
> =20
> -	if (!*stack) {
> -		*fp =3D NULL;
> -		*size_words =3D 0;
> -		return;
> -	}
> -
> -	*fp =3D fph->fp;
> +	*id =3D fph->id;
>  	*size_words =3D fph->size_words;
> +
> +	/* No header has such a size, so an earlier fgraph_ops left this data */
> +	if (*size_words > MAX_FPROBE_DATA_SIZE_WORD)
> +		*id =3D 0;
>  }

[Severity: Medium]
Is checking *size_words > MAX_FPROBE_DATA_SIZE_WORD enough to reject stale
timestamps from an earlier fgraph_ops on 32-bit kernels?

graph_entry() stores a 64-bit trace_clock_local() timestamp at offset 0 of
fgraph_reserve_data().  On 32-bit little-endian (RV32), fph->id overlays the
low 32 bits (reaching initial next_id 0x08000000 at 0.134s after boot) while
fph->size_words overlays the high 32 bits, which stay <=3D 15 for ~68.7s.

On 32-bit big-endian (PPC32), fph->size_words overlays the low 32 bits and
passes through 0..15 every 4.29 seconds.

If a stale timestamp matches an active fprobe ID, fprobe_return() calls
fp->exit_handler() without checking for NULL or validating size against
fp->entry_data_size, causing a NULL pointer dereference on entry-only fprob=
es
or passing bad entry_data to an unrelated exit_handler.

Tagging size_words with a distinguishing high bit (or using a unified 64-bit
header with bit 63 set) and checking fp->exit_handler !=3D NULL in
fprobe_return() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207202447.1598=
4-1-mason@kernel.org?part=3D1

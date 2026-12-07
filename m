Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652943;
	b=0I0JeL3Xkb4Uchp8aJzNdrl0fjSJN9MF+t2lYeVIA52wv+3lIXhksnqTrdhw8vq/89P2
	 IugW/H2DCM04lZf/1xTAQHd3lUNP4itk4+rrjQi2ebRixzs+GHuTH7YOY1tLa7D/2LA7f
	 Q/YqCqmV5k+3avV2OO9GIx5foV4as6wk8XvFx2MPCDfJ4+eAKLzL/wsKkGk1kQ26GzIaf
	 gZ2uFWccreXjIyXg4aIEpKmyjC5vUd/cRI1If70D3WlFkR8EEsrUliXjEy5UHkls+mGD7
	 ZxXFoinqCUXUn3w2iQNJZYz0q1/J4ET5qVX/UDW1bx/CgCltzn/HdED1JQtKOiort8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AmBR/9BVOlf94oycMKhZjUXwp3qb499SNtjwVDozv4M=;
	b=R68t3QUlUb1+wjjFS1UjcdPGObH/GftU/22+Kyr/gQUc0JPJBuPzcTyWCfAFEQ+zJJdC
	 pmgYaz0D6jWBIyMXD0Zs9R/oL2SQasyRQoSrEUiRHwsGjtS9P+EwZ/okkn4qpEjR9eDG/
	 1by9TbE09LCUUtuiMCNFS7rBdxF4ldJpAa6Fr9ZIuooEhRRGvykaSkmWw7Y0foM6KAZOl
	 BOJhZ3u0Ae5xYmc1jvChw+TNlR2A9QJo7JT0X++YsvZp/CKEKt8WsAKbBOd06eviCzU+e
	 pgkp8vW4scyZVNg+2hRRkf9bZiPE9vK4ouQhiHfGvEjfCdI7wp4hVw1zDD488BGcZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1ubkowM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0732D606A32F;
	Mon,  7 Dec 2026 14:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1ubkowM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26091F00A07;
	Mon,  7 Dec 2026 14:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652942;
	bh=AmBR/9BVOlf94oycMKhZjUXwp3qb499SNtjwVDozv4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O1ubkowMHdxQYLh+ZnYuhoL7m9ULv750fljamZOxt6ZMMyE0wVhhhloP4D3oFscn6
	 X8egXxDBJBA+zLvWhpMr7VwbQPe0mEsPTveYo+7NpnHAkn+1WBTaaESIubp7Dsd5+6
	 phzZIsot7UXODCu4sjUsSA+SxkGnfW9LgxkV/iEyeQ5gkIkubnfFa9JFWBc8ud9h4q
	 uyqnV3IImQo0HXswkEm4jhE/EO7crJlZo0X9jjRWoJ99BZLr+hN5FlKe+5D23Fqp0r
	 8I4eRNy66pZsqfqmhnNzorbTcTYPi72jaV2brSDUfjx23dF7a6JBh0bLcINzINOFA5
	 LmMBgoBIJ2deg==
Message-ID: <sashiko-outbox-254220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fprobe: Use unique IDs to tell fprobes apart
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261207012423.15984-1-mason@kernel.org>
References: <20261207012423.15984-1-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:15:42 +0000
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
- [Medium] fprobe: out-of-bounds read in 32-bit read_fprobe_header() on
  zero terminator
- [Medium] fprobe: 32-bit next_id wraparound causes ID collision, UAF,
  and NULL deref
- [Medium] fprobe: 32-bit next_id collides with stale fgraph_ops
  shadow-stack timestamps
- [Low] fprobe: find_fprobe() dereferences fp->id on collisions and
  crosses cacheline
--

commit d985e0ae0a0ccf7b5e4bdd99db59070e95d6b786
Author: Chris Mason <mason@kernel.org>

fprobe: Use unique IDs to tell fprobes apart

This commit assigns each fprobe a unique ID and stores that ID instead of
the fprobe pointer on the function-graph shadow stack so fprobe_return()
cannot confuse a newly allocated fprobe with a freed one at the same
address.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 47d565a1e2c56..21c1c049adcde 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -108,21 +106,29 @@ static void __delete_fprobe_node(struct fprobe_hlis=
t_node *node)
>  	}
>  }
> =20
> -/* Check existence of the fprobe */
> -static bool fprobe_registered(struct fprobe *fp)
> +/* Find the registered fprobe with this ID */
> +static struct fprobe *find_fprobe(unsigned long id)
>  {
>  	struct hlist_head *head;
>  	struct fprobe_hlist *fph;
> +	struct fprobe *fp;
> =20
> -	head =3D &fprobe_table[hash_ptr(fp, FPROBE_HASH_BITS)];
> +	head =3D &fprobe_table[hash_long(id, FPROBE_HASH_BITS)];
>  	hlist_for_each_entry_rcu(fph, head, hlist,
>  				 lockdep_is_held(&fprobe_mutex)) {
> -		if (fph->fp =3D=3D fp)
> -			return true;
> +		fp =3D READ_ONCE(fph->fp);
> +		if (fp && fp->id =3D=3D id)
> +			return fp;
>  	}
> -	return false;
> +	return NULL;
>  }

[Severity: Low]
Could id be cached in struct fprobe_hlist to avoid dereferencing colliding
struct fprobe objects on every fprobe_return()?

Previously fprobe_registered() compared fph->fp directly without chasing the
pointer on non-matching entries in the 64-bucket fprobe_table.  Now every
hash collision dereferences an unrelated struct fprobe.

Also, appending id after hlist_array in struct fprobe puts fp.id at offset
128 (a third cacheline) in struct bpf_kprobe_multi_link, adding a cacheline
fetch on entry and exit when attach cookies are unused.  Placing id before
hlist_array would keep it on the second cacheline with the other hot fields.

[ ... ]

> @@ -202,23 +202,17 @@ static inline bool write_fprobe_header(unsigned lon=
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
>  }

[Severity: Medium]
Can removing the !*stack check here cause a 1-word out-of-bounds read on
32-bit architectures?

On !CONFIG_64BIT, struct __fprobe_header is two unsigned longs, but
fprobe_fgraph_entry() terminates an under-filled reservation with a single
zero word (fgraph_data[used] =3D 0).  If a probe reserves 3 words (header p=
lus
1 word of entry data) and is skipped while another probe with no entry data
writes 2 words, only 1 word remains at fgraph_data[2].

Because fprobe_return() loops while size_words > curr, read_fprobe_header()
then reads fph->size_words at fgraph_data[3], past the reserved slice into
the adjacent FGRAPH_TYPE_DATA word on current->ret_stack.  Keeping the
!*stack guard (originally added by 1d653a183973 ("fprobe: Terminate the
fgraph_data list when the reservation is not filled")) avoids reading past
the terminator.

[ ... ]

> @@ -903,6 +898,11 @@ static void fprobe_fail_cleanup(struct fprobe *fp)
>  /* Initialize the fprobe data structure. */
>  static int fprobe_init(struct fprobe *fp, unsigned long *addrs, int num)
>  {
> +	/*
> +	 * This sets the top bit of 64-bit headers, to tell them from timestamps
> +	 * left on the shadow stack by an earlier fgraph_ops with the same inde=
x.
> +	 */
> +	static unsigned long next_id =3D (LONG_MAX >> FPROBE_DATA_SIZE_BITS) + =
1;
>  	struct fprobe_hlist *hlist_array;
>  	unsigned long addr;
>  	int size, i;

[Severity: Medium]
Does next_id still collide with stale fgraph_ops timestamps on 32-bit
little-endian kernels?

On !CONFIG_64BIT, write_fprobe_header() stores fp->id unshifted, so starting
next_id at (LONG_MAX >> FPROBE_DATA_SIZE_BITS) + 1 (0x08000000) does not set
bit 31.  A stale 64-bit timestamp left on the shadow stack by an earlier
fgraph_ops places its low 32 bits in fph->id, which sweeps past 0x08000000
every few seconds.

Because entry-only fprobes are also inserted into fprobe_table and
fprobe_return() calls fp->exit_handler() without checking for NULL, a
timestamp match against an entry-only fprobe causes a NULL pointer
dereference.

> @@ -920,6 +920,9 @@ static int fprobe_init(struct fprobe *fp, unsigned lo=
ng *addrs, int num)
>  		return -ENOMEM;
> =20
>  	fp->nmissed =3D 0;
> +	/* Re-registering keeps the ID, for functions that have yet to return */
> +	if (!fp->id)
> +		fp->id =3D next_id++;
> =20
>  	hlist_array->size =3D num;
>  	fp->hlist_array =3D hlist_array;

[Severity: Medium]
Can next_id wrap around on 32-bit kernels and collide with a zero sentinel
or an active fprobe ID?

Because next_id is an unsigned long incremented without wraparound or
collision checks, wrapping to 0 causes fprobe_return() to treat the probe as
the end-of-list sentinel (if (!id) break;) and skip its exit_handler and any
following probes.

Once next_id wraps to an ID still held by an older registered fprobe,
add_fprobe_hash() prepends the new probe to the bucket so find_fprobe()
returns the new one instead.  unregister_fprobe() on the older probe then
fails with -EINVAL in fprobe_registered(), leaving it registered; callers
like __unregister_trace_fprobe() ignore that error and free the enclosing
struct trace_fprobe, leading to a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207012423.1598=
4-1-mason@kernel.org?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703685;
	b=x9PIT/ygqHWlNEqC8/3QT1mOhzPypkYYC3EijvrCCNKux8VvQzGdib4Z6KiIFJrXuaxm
	 lRzNADUMjtOUq9E8nI6FWfSei83VinvCcx+RvegkHlzd1b4wszBxDNfHLGvc1j3ol9n1S
	 VEbEdRObCk0RLWnu5730KFIWw+r0qTAb4P0A85vohJKiPiXtDYgkcJtYdfC1VWkwjHEQj
	 fmf0uqlT6+/hoRdpq7hXwDCtRpEWaBGuIf0n8KqKz5M+E7vuxMA0yHJMhe8eIAwiNHwtd
	 qEgPqfrfMfTgQJNEeebP0tnsqxXPVbE8XoOzi7Fy25EuVPk4dJfVeQhUMBur4T6HneQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+sia1f3wekgCmoDuP0/9yOuFm9pGXoEM+SJPQWi5wcc=;
	b=DoefIdhX9tRS9eRS4YADkxkSdXQ4Eyksb1jXVj4t8yIlCR3Nizy9oSJ5S3zbtVTc2SAZ
	 vz2IIqNaCS3S1xMDSUPro2u5Zt6mdjUH4xa9sc56x9KgjCYCEgEwmSX+4S0BiR4UJp9s9
	 Fe3UKRbxO/2XptOah2TAv6nnh+CfkBmrKo2F4j/MZPNyVlg6CXno9LFiFMu3fgTwv6MgR
	 kriFS5A9XoedPtMbKWbPtz54PBshduApZSu+LMSQGA52xr9QK/FmaduhRrXtDYpgcS5RQ
	 Tp5s5MPpUHFzQemFB49MP8vjXV59Z5q768nmfcOQhc9pl8f0+o1Ed7RM+UXqjR6/iIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khrynVAj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845C9606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khrynVAj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297C51F0092B;
	Tue,  8 Dec 2026 04:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703685;
	bh=+sia1f3wekgCmoDuP0/9yOuFm9pGXoEM+SJPQWi5wcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=khrynVAjkjmKzH/rlynR4zdfkWD+Rj7fqGFpOGcFP7rk3pq5xl9m3DzH/CrbRL5U9
	 dsCDK5ic6FV3cXkpnGE5HhY0nxxV8bt4azMoCLDn8oFHi5feio0CJhWhTUGflyzS9m
	 kAMwreg/EsHqfX9PyHXbOtThj2j6Tq20WEcJnv4KM+5orLl13DLNkTIckR28WE/eDJ
	 hppy8y2OsB8V9JZlAVGMap2grlKRSoD3hcR7fE2wHJhb0ANn2r2K4cbaAsl50i6SlR
	 AR70Lz8ydp8Qng74rwIesdgTK+08fa0MBubzVhNdre6raWxCgN0kzfet9wrB6sE4Hg
	 KO6akonZdo4zw==
Message-ID: <sashiko-outbox-255723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/5] tracing: Add lock-free stackmap for stack trace
 deduplication
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Pengfei" <ljdlns1987@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208035113.853398-2-lipengfei28@xiaomi.com>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com>
 <20261208035113.853398-2-lipengfei28@xiaomi.com>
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
Date: Tue, 08 Dec 2026 04:21:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: hot-path atomic CAS and false sharing on
  stackmap_elt ref_count
--

commit c9621cab0913900454964f3f99d782d71b4f95ea
Author: Pengfei Li <lipengfei28@xiaomi.com>

tracing: Add lock-free stackmap for stack trace deduplication

This commit adds a preallocated lock-free hash map for deduplicating
kernel stack traces in ftrace, returning a 64-bit cookie per distinct
stack and exposing a tracefs interface to read and reset the map.

> diff --git a/kernel/trace/trace_stackmap.c b/kernel/trace/trace_stackmap.c
> new file mode 100644
> index 0000000000000..75ea3704ee353
> --- /dev/null
> +++ b/kernel/trace/trace_stackmap.c
> @@ -0,0 +1,386 @@

[ ... ]

> +struct stackmap_elt {
> +	u32		nr;
> +	atomic_t	ref_count;
> +	unsigned long	ips[FTRACE_STACKMAP_MAX_DEPTH];
> +};

[ ... ]

> +bool ftrace_stackmap_get_cookie(struct trace_array *tr,
> +				unsigned long *ips, unsigned int nr_entries,
> +				u64 *cookie)
> +{

[ ... ]

> +		if (test_key =3D=3D key_hash) {
> +			val =3D stackmap_load_elt(entry);
> +			/* Insert in progress; from NMI it may be the interrupted one. */
> +			if (!val)
> +				return false;
> +			if (READ_ONCE(val->nr) =3D=3D nr_entries &&
> +			    memcmp(val->ips, ips, trace_len) =3D=3D 0) {
> +				atomic_add_unless(&val->ref_count, 1, INT_MAX);
> +				goto found;
> +			}

[Severity: Medium]
Can updating val->ref_count on every lookup hit cause cacheline bouncing
and atomic contention on hot stacks?

In struct stackmap_elt, ref_count shares the first 64-byte cacheline with
the read-only nr and ips[0..6] fields.  Because the struct is 520 bytes on
64-bit, elts[i+1].ref_count also shares a cacheline with elts[i].ips[63].

When multiple CPUs trace the same recurring stack, atomic_add_unless()
runs a compare-and-swap loop on every hit.  That dirties the cacheline and
invalidates nr and ips[0..6] for concurrent lookups in trace or NMI
context.

Since ref_count is only displayed in stackmap_seq_show() and is not used
for lifetime management, could lookup hits remain read-only or keep hit
counts out-of-line?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035113.8533=
98-1-lipengfei28@xiaomi.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515914;
	b=maTYgQYxNA4BAJcY3r5NjvhVv+Lvu3z/ocjsi0ZLt49X6KfCtk8HL2PLWW+375RytjEh
	 3DfW718hg0piny6ZCwa1OvkWkF1Ey5uL2BlW6ti8Ta4sKflGrUgvj6yo4pVkHAhkNSCZx
	 B0hiFe4Nf9PScvnmlPDaMxX4VG6fJmMfdW++hB0m17gbtauBk7PG66biX+PM2c8ZX3p+N
	 3A7G6ZWXeAHpGxVzaxWiRCwpl83kOSAibND7m76a6DlmjfGqlCKF4i7Vsr/5Li6zmXWQK
	 wJyYzryNhTv/Q0r/E0JKga9hiN24i9+Ybmaov0mTOv/mu1RyOwxZ6CAXcRjQH3I51Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ceMBLAr+nUDT4X6VzXG+ijStpElEtR2fWBKYlqnQ2lA=;
	b=ZUgANwBLHSu6YEp77KDQjSby2TaDhtHoJTKU4SQK1l7wSe+zASXjgsEe+SfbF6J12uj/
	 UJKQEbcwJR2PhhBtYWiBSVrQ4hNkhf8Nf7Ro75V3DouNogLCFwYO701K7hqRk0bW43Io+
	 mHfHtTH4wI9XjE9b3lj5/9JjxdQFWGQmhO93irhk7nlr9SxWtJt805XsBHQONQWQBCYZR
	 kY/7V27LLMgP6wsuK15l2iW5wncxbszgI3Q63A8kjlWeKCMig8sJGvf+XteGL2bMzuT4p
	 iS9gNdjftCbCokdEh9BmzA3eKaAVbq6dx2cdWTlPcHi1aUtFzn7+K9z51OXge+5vtdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="emQIr/Lg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9694606A685;
	Tue, 29 Dec 2026 03:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emQIr/Lg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40FE41F000D9;
	Tue, 29 Dec 2026 03:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798515914;
	bh=ceMBLAr+nUDT4X6VzXG+ijStpElEtR2fWBKYlqnQ2lA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=emQIr/Lg2zWhM26/ub8aHw1Z3hP1gTol8Dr0HiWonvN5wlYBfUWMV5feGt/fnKx2I
	 IwtWSAgAjd1hBJ37cdEo3F30PQ4fQ46VAE5llbMTGR7mW0zCisbFZTKHp/ZU1lNEra
	 ++Uw//Z5Q4O/PgsCJ5bBkey8kQki46hq1d8lEMeBP2fJkJdp42jyEWNWGqDy3rbIwG
	 coUo//8j/WKD/DV033lGXpSArpGdbcNjxuL2AtpSilnjlbWghhFUCe3GJs684TwGlk
	 1oeX8Z97wHkIH1LeHQ0f14DFea5lasfjWXPlhuLIwEGauRZ1gx2cNhSrsR9FYB3N3J
	 4eAnyozVB9VVg==
Message-ID: <sashiko-outbox-291132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test tracing helper permissions
 across tail calls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-2-c4e6a5139a95@gmail.com>
References: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-0-c4e6a5139a95@gmail.com>
 <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-2-c4e6a5139a95@gmail.com>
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
Date: Tue, 29 Dec 2026 03:45:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: bpf_link__destroy() overwrites captured d_path
  result
--

commit fe6083fa83f0ff79e4b58f23fb9c922019516642
Author: Pavee Zheng <pavee.zheng@gmail.com>

selftests/bpf: Test tracing helper permissions across tail calls

This commit adds tailcalls BPF selftests verifying that tracing programs wi=
th
differing bpf_d_path() or bpf_sk_storage_*() helper permissions cannot share
a PROG_ARRAY, while valid sharing and BPF-prog-targeted tracing across atta=
ch
and detach continue to work.

> diff --git a/tools/testing/selftests/bpf/prog_tests/tailcalls.c b/tools/t=
esting/selftests/bpf/prog_tests/tailcalls.c
> index 88d223110ecd5..8b1acbda004c6 100644
> --- a/tools/testing/selftests/bpf/prog_tests/tailcalls.c
> +++ b/tools/testing/selftests/bpf/prog_tests/tailcalls.c

[ ... ]

> +static void test_tailcall_tracing_d_path(void)
> +{

[ ... ]

> +	callee_skel->bss->my_pid =3D getpid();

[ ... ]

> +	/*
> +	 * filp_close_sync() may be inlined into close(2), so use
> +	 * close_range(2), which calls it directly.
> +	 */
> +	err =3D syscall(__NR_close_range, (unsigned int)fd, (unsigned int)fd, 0=
u);
> +	if (!ASSERT_OK(err, "close_range"))
> +		goto out;
> +	fd =3D -1;
> +
> +	bpf_link__destroy(link);
> +	link =3D NULL;
> +
> +	ASSERT_EQ(callee_skel->bss->d_path_ret, sizeof("/dev/null"), "d_path_re=
t");
> +	ASSERT_STREQ(callee_skel->bss->d_path_buf, "/dev/null", "d_path_buf");

[Severity: Medium]
Can bpf_link__destroy(link) overwrite d_path_ret and d_path_buf before the
assertions run?

For tracing links, bpf_link__destroy() detaches by calling close(link->fd)
via bpf_link__detach_fd().  When filp_close_sync() is not inlined into
close(2), closing link->fd enters filp_close_sync() before fput_close_sync()
releases the link and detaches the fentry trampoline.

Because callee_skel->bss->my_pid is still set, fentry_filp_close() runs aga=
in
and overwrites d_path_buf and d_path_ret with the anon_inode:bpf-link path,
causing both assertions to fail.  Clearing callee_skel->bss->my_pid before
bpf_link__destroy(link) (or running the assertions first) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-patch-fix-=
kern2-bpf-dpath-tailcall-v1-0-c4e6a5139a95@gmail.com?part=3D2

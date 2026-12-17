Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542546;
	b=wazevyrShMSib+9dJ69onGAWgegfkR97zWqoM+oqw31tAYtsJUWUTfWBU5sfiRTL19I6
	 manYCMMi4KE18zLP/+xJLyFBukqANBpTZgCQFXymIdvWYEuq5JbtYuW4p5jkYXziLI7hQ
	 ZLCWlpFMPsLwJzCQHLPYUzCBJld+0qpyDWNtkvDSzLm4/d1LYlwup8MwH1VQ+xsTnubyT
	 9Y1/MScOw7E2uZ3mPZ+TYfxU+CCed8316Kcg4gIcolqIkv8yP3v5n4RSjoXdz5yFEOghB
	 9LiY88RcxOSH1OHdl6xuGtxhTtBxBbHXazf8xWKmjg/lTBpkqiywn/Xg1y9BTPvfhsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y/VI6cAt84CSSk/gmerNonddnIdvRWXN9B2Vr/k0WPg=;
	b=DVvkmt4d6AQyF9ecKDTBJb1oXT4BxMWREOCrg1EdhzE35/ccu0Y/ioPTQyBQSyyfrEBg
	 cWtzEkVFKSxPorcY8JzAwiElnRdfWPshZR7ZzIZI2D8LsyQ+PAC3XZ1rZo+GTjifEXLo0
	 PrAJe9xT2woYCe7/v5tldp/DYyie9YusCYQ75MDBYhX0GuGwidJpxbA+LEr98tNcuY6m5
	 /7t7Vrmtky0Hsha6UruS2yfc40xmkimh+k6VnjeJZGmz8IgyY/ch+/biK+Re7nYAQDOHD
	 IK/OWBN/TMCOibjbirA1MvjbJgdXOIZ2S5JKzTArsJ3UboSxiMJnV51mrTb4HN0EF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJdADsQy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3F1606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJdADsQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5802E1F000D9;
	Thu, 17 Dec 2026 21:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542546;
	bh=Y/VI6cAt84CSSk/gmerNonddnIdvRWXN9B2Vr/k0WPg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJdADsQy8miwj8mbN/nf/4ogiH1tSpV4xclRTTXPWEpfUKJdq+lq4GBcj2G3NcvY9
	 S17t8Z0lGdKvmqP1gqlDXpiO6Gk6d8yhr4OrM2QyY+nWIOcFAqQANNuoPm6QlHiD9I
	 9Sl9JZMH16O66Q/oBi5sSdJ64KiR5h9vA5hH/rgJxm5hZ+E7skZzyEZFk5+ZJQQDWZ
	 iF/PbqZnzk12A/afL2LfNx8XcN5d8VETb08oLM5OLcOquREGbbSSfN1mro5FF+34OW
	 yfolCv8Tvv6v/20w34yXCUfCxxe2DbUcNNtD7Z8RDtSgynW9v39jzAKDhWIZv9Wgxx
	 tra6ixW3l+soA==
Message-ID: <sashiko-outbox-276239@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 9/9] selftests: bpf: Adapt test for new command name
 length
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-9-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-9-84c6c6e7172c@igalia.com>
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
Date: Thu, 17 Dec 2026 21:22:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: kernel_btf_array_out_of_bounds() misses comm
  array check
--

commit af8eaa5d4234ab05a1415225f46aedd85c7ce874
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

selftests: bpf: Adapt test for new command name length

This commit updates BPF selftests that test out-of-bounds accesses to
task_struct::comm to account for comm growing to TASK_COMM_EXT_LEN (64
bytes).

> diff --git a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.=
c b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
> index 9dc2c9a5f8b79..af7b08dec824d 100644
> --- a/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_btf_array_access.c
> @@ -348,7 +348,7 @@ int kernel_btf_array_in_bounds(void *ctx)
>  	return val;
>  }
> =20
> -/* task->comm[i], i in [0, 31]: max offset runs past comm. */
> +/* task->comm[i], i in [64, 127]: min offset runs past comm. */
>  SEC("syscall")
>  __failure
>  __msg("invalid variable offset access into struct task_struct")
> @@ -363,7 +363,8 @@ int kernel_btf_array_out_of_bounds(void *ctx)
>  	r1 =3D %[task];						\
>  	r1 +=3D %[off];						\
>  	r2 =3D %[i];						\
> -	r2 &=3D 31;						\
> +	r2 &=3D 63;						\
> +	r2 +=3D 64;						\
>  	r1 +=3D r2;						\
>  	%[val] =3D *(u8 *)(r1 + 0);				\
>  "	: [val] "=3Dr"(val)

[Severity: Medium]
Does adding 64 to r2 cause kernel_btf_array_out_of_bounds() to bypass the
comm array bounds check and fail its __msg expectation?

With r2 in [64, 127], min_off lands at offsetof(struct task_struct, comm) +
64, past comm[64] and onto struct nameidata *nameidata.

btf_struct_access() calls btf_struct_walk() at min_off before reaching
check_variable_offset, so the 1-byte load fails on the pointer member with
-EACCES instead of logging "invalid variable offset access into struct
task_struct".

Using r2 &=3D 127 keeps min_off inside comm while pushing max_off past the
end of the 64-byte array.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D9

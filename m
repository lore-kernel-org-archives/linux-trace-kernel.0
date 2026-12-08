Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768997;
	b=MWE7PhDIbVbITJ1XkCC70aBMZ0ZYCrxuwLO0E5MbFicb4vH+nbfvEM0MO5aeFzk3XGah
	 1x5RlqUAX/FVGYtNRWeiEpxocyL3N4kg+ke6naLWHFKN8VdGiiwEKLoFReRXGTXVCLr6l
	 ynejAWw+v2EyhkBKL25LJjQVhUaN+FbUxbMmvFEaavXVnkqqDiJ5zCPrh6yDCpe6rpJO0
	 naUUoLfT1GrLa7RUFWFuvHdeIe3JHwZ4mjV5w6UXZyE9xUD0s+JGpUMi+W17v+p2fOMii
	 pLORhIQimR0SxcEDA3rGVq5M/+k+woBfOtlgAIgpQXvCaEtL0rMDncfoLY6Zwd5YbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UKxjxojR+nrcaoWYnwXOFpgmMRi1TaMXTCT/TUzE9Mg=;
	b=FdIHqukxoLBd3w4+9jo82H+JkHGrCGrF4QPRABxMmpLyTfegCvPsIPqvra6s+9bRQWBt
	 H/OGn/VxOe34YGJxD/v4w+9H3tow7EUmFRt+74q4Esn0ZIQmuWKqrFVsyWSkXqdJzLkGe
	 EpNzy+bJ3HzNp4QuCuaUGuLiWvVjfctem0Rd62QYE4iDhrixWKEkMYSiugGPyFIBrpLmO
	 djFWhPQOPfqz3ulBENEfR8A9tZRPb64JZnr+PQLgr/SwhsuyZHCE12rwQT3JkaNTiUjJD
	 oxc2ucgX+BhHl3gExBkS6vZ9JaZMOiLjgqnoRTGUJhe1GdPoJ7/tcooUKvHiEunCzDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrE37r2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28911606A31D;
	Tue,  8 Dec 2026 22:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrE37r2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42A41F0092B;
	Tue,  8 Dec 2026 22:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768996;
	bh=UKxjxojR+nrcaoWYnwXOFpgmMRi1TaMXTCT/TUzE9Mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WrE37r2mNsRB9XPBUE1jKjVuuAvEjVdWLgdAf8kkAm6BfNejkbi7R30dkwGiGMdIq
	 Vjjymx7vVxWFlS3mAQ4O7lbm2/UdN2BVERCOXy0RB98vPjmwjhclciaPDbazMspJDQ
	 TgthhwTWyIVmwXdXFhpU4BWXINSYd50B8Q91nUagt2tNMI2yjj1yKYTonTZHNj/et/
	 BPtWbkhdeQ5XckRALHEd2KHZoLS/ci0Zbl99ubn1hmSowpTNJyqRQcRGwoNMQN0277
	 mcSPx4M1lgP+2IN5EX6xNnSrp/jQeUSLxTJHjNIJyQutFwyEg32AwyRuc+NO59Baic
	 +c+jDJ50br0kw==
Message-ID: <sashiko-outbox-257620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 4/5] selftests/bpf: Test current user SIMD
 register access
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208213000.2441599-5-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-5-deparker@redhat.com>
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
Date: Tue, 08 Dec 2026 22:29:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: user_simd_uninit() passes regardless of
  dst__uninit
--

commit d6c40413354f1cf838f5bb27a0b32e89104d1ca0
Author: Derek Parker <deparker@redhat.com>

selftests/bpf: Test current user SIMD register access

This commit adds uprobe and verifier selftests for the
bpf_get_user_simd_reg() kfunc, checking floating-point argument
registers, full-width XMM15 reads, invalid parameters, and destination
buffer bounds.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_user_simd.c b/too=
ls/testing/selftests/bpf/progs/verifier_user_simd.c
> new file mode 100644
> index 0000000000000..d10c6644479be
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/verifier_user_simd.c

[ ... ]

> +SEC("uprobe")
> +__description("bpf_get_user_simd_reg: destination need not be initialize=
d")
> +__success
> +int user_simd_uninit(void *ctx)
> +{
> +	__u64 v;
> +
> +	/* dst is declared __uninit: an output-only buffer */
> +	bpf_get_user_simd_reg(&v, sizeof(v), 0);
> +	return 0;
> +}

[Severity: Low]
Does user_simd_uninit() actually verify the __uninit annotation on dst?

bpf_get_user_simd_reg() is registered with KF_PERFMON, so
check_kfunc_call() requires CAP_PERFMON via env->allow_ptr_leaks.
bpf_allow_uninit_stack() checks the same capability, so
env->allow_uninit_stack is always true whenever the kfunc can be called.

In check_stack_range_initialized(), STACK_INVALID slots are accepted when
uninit || env->allow_uninit_stack is true, so user_simd_uninit() passes
identically even if __uninit is removed from dst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213000.2441=
599-1-deparker@redhat.com?part=3D4

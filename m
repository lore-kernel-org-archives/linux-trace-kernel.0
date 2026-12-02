Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238747;
	b=DkZRTTKcEIRx2121hE7iY+fQJ9lnL2SebTpwmKJb53MwaHFYxatieiBUEIus/wsgatNC
	 K8QRcqJVCHYQRw+poTQ6g0hB3fbKyxxO1OyNOf3Ji6PDjTVjrtSEoFmZJNRTusrpUF6SD
	 1eQrL5crRdjtkZ4ysDSPVPOv8so8CFNQtTlmdWiLgdUeuGn/R3gxj6VPGVussrIwjZMjs
	 ZGe6Rr2X0aSzQczbWhZztM8/Ha8m2qALz/TWI8pV4avFizR0AeJ+FxXJ1rVvn6GuCrqlx
	 SRmz66iNlEL2W0mTzMjK/9M8+3vWHYytoNNMK7ibjigdDqqpAW4/UH+ccxIOr87zbhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238747;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	b=Lvtpvhhj8qrVGRvm2KPsxJaThOJr0Qv+kupePto/49tHgyHYh7LHtMgwe0mUJlMdpAKt
	 a1nxWuVI57wyqW25nmLgvHW0Ep2Qg2wORXP1zLASPV1TyFS2kwLpHwNFTyn1Z42Ed5e3C
	 AP6Mdbxi6b+sC5y5r2I8XXnBXS6w2rw+xhK5NG2NA8qsdNNG/wW+BmMalniWitYWYNKxs
	 7/v7haplycRD4Eghu2manv/+/bRbpVFaCWXiJ1la6gN0vkrOkvTlRFkropWKcPTyFDRsm
	 3MwyJ/SiXkyAfyXs87JJ4U4rlQjTH/I4xY1kjZSfqyFKvLT+Cd/qI8hhGMdGYJ9mgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGOzByQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327FE606A32C
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGOzByQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2A21F008A0
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238742;
	bh=MD82S1+FRuyfe5k6uZcW7ZIvveJ+CbPOBcICnpssa9I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XGOzByQ2WiH8pS5JfN2LimaYtTLNer23eDcSH+4sFpC/hAR8k8BbklbieJLirbXYe
	 diHw+8J3ExxbPmsyp3qFFab/sE1+eeHOHWeJJt/BGAbOgNPgmfVmq22CR51TJGq7Zw
	 97iR1nANQxhBO3bh3eRpRx7dKjM0tjtULrCQQUKSRkk1V65SGoZQ3McsCEF1JpNDNm
	 JQEZNlx8zU7TdLU4XvROSdFXRrhz6HviLt/gzdqlWVw06pdpDdJD3G+iFJiG8ekoD/
	 6+QkyX6NzpgN2Nir3DW+aKAzbPF2PqTsnGqxbpSBs9x/oiv/trQLvT/uetPv3D5vp9
	 olKSyDYrfR+PA==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949dcf80821so968972785a.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:12:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHJzV8OUtCzX+L9WkL09nF3maAUs6XkOxHEbY8H1CHMx8MbT1zmVeFZ6bk/GOO/4kUfePy2XRJmT2mX+nmAJEPKPkQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9izK+trLLhe866hks17UxJgXQIyTA7wcdKGJ9Z/lajATUuvpsV
	cHwl1UZj+zEGCvcMjGLb5GXaSjmdog+c0k0p0DC7Q+VSoq/9WB4PS14iyScTuze6AqkT3YI8pcX
	Z/Ta7nJ7fyWhU4xTKGGc4vzUZJwLGHlQ=
X-Received: by 2002:a05:620a:29c5:b0:947:7857:bb7c with SMTP id
 af79cd13be357-949ba9e257emr7316034085a.33.1796238740973; Wed, 02 Dec 2026
 11:12:20 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
In-Reply-To: <undine-1796219381766788557-2cd50063816d16a4@undined.local>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 11:12:09 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
X-Gm-Features: Aa3M54pI0o_OcGvkUgmuiuAITeRz_AxzB-OfeF7wAhHhaWl_Mkp97eXkiWBh-v0
Message-ID: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

Thanks for your review!

On Wed, Dec 2, 2026 at 6:49=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
[...]
>
> In my view, ftrace operates on the following assumption: it is always
> safe to call a standard `static inline` helper function from within a
> function marked `notrace` (or from within the ftrace recursion-
> protection path in code compiled for instrumentation).

Hmm.. Do we really have the protection today? For example, on x86,
__switch_to is marked with __notrace_funcgraph. But __switch_to
calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
is actually traceable.  Is this a problem?

> If the `notrace` designation were removed from an inline function, that
> function - should it be generated as standalone code rather than being
> inlined - would become subject to tracing. This could trigger recursion
> within ftrace or fgraph. If this occurs before the recursion-protection
> flag is set, it could even lead to infinite recursion.
>
> In v3, there are still some problems here:
>
> - Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
>   but arch_local_save_flags() and arch_irqs_disabled_flags() that they
>   call remain plain static inline on arm, csky, loongarch, mips, and
>   parisc.
> - trace_test_and_set_recursion() reads current_thread_info() before
>   setting current->trace_recursion, yet current_thread_info() in
>   arch/microblaze/include/asm/thread_info.h is still plain static inline.
> - Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
>   by the MIPS function graph tracer), but in_gate_area_no_mm() that it
>   calls remains plain static inline.
>
> More importantly, there is a structural maintainability problem.
> It is impossible to know in advance whether a `static inline` helper
> function will actually be inlined or generated as standalone code.
> Unlike `noinstr` on x86, there is no compile-time check tool
> (such as objtool) detecting - across different architectures -
> calls from a function marked `notrace` to a function that is
> traceable.

To clarify, the motivation is not to trace functions marked with
"inline". We observed the issue when we want to livepatch a
function marked with "inline". If the function is actually inlined
by the compiler, we will livepatch the callers of it, which works
as-is. However, if the compiler decides not to inline this function,
we need extra work for the livepatch (basically apply a bunch of
s/inline/__always_inline/). This is not too difficult or too much
work. However, I still don't think "inline" means "if not inlined,
still not traceable/livepatchable".

Thanks,
Song

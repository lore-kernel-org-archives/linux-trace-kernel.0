Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161567;
	b=oECXvjXflfLKX3WU9XcaqS5YpF2MyR8GaGnF/zFnVRNXDnBOaNWqa5RiQMLx5fPAWnwh
	 W2vLHz98dGg1Lvix4Em/rfS+Mmd0+CyyxcES1Yr6/2P1tIAwP9ozVJbzVPzEU6PAVjq1w
	 1XuygIymToKuZqs0IZKK2QfOilboXUkZ/YqBR9By8eZPit0qsUkBAc/M1YeRS7zuj3jND
	 qgi3wTMKfiWS+MqYWjJxCbbOB+wtv5Ue2F0oh6k8njGl4cc6xsC844pGwjEO8C0V1cruE
	 NLHYB8OzFCprscqHopaNJ7hB9uozBl4me/wsNWYCgLAdoQxkw4jaODE1HS8ktXZVEcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161567;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wUXSBYaUe6vHrh++UBlUPfAhplbrKQAGaYCULaMZXRA=;
	b=sD9NAnaAnHrUm2fPKfWKse5a785kz6Oto+pYUaoopOGV1b/7iV4/T52ZpJHFcUBQZe/F
	 yuQkl3RLkOg99+v1uFSKZVfgfPvchL8y7FGwoDocGwgF6Y4Tk66/Q1BPGPlTtXUw+DPvK
	 ZH4IhWiL110TBAMHonfuwweG9ZMZqBegL4fsK9kRz0xAfrZb6+w8SPhMj2UCF1z3+g0jW
	 ZanzCPWZvEfyhehqY1m3a406R2Xe7v7gh4PbmywMrof8KbS4YBpN5+ZuaI7hl/eSxp+/6
	 MurDRAyTQXPZPmBdXp4xYhmtbmTwPrCzauvSqRq8MnWtXG5CGdV85b7Mc2MyIZQcldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3fTBgFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE76606A327
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3fTBgFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370F51F00897
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161567;
	bh=wUXSBYaUe6vHrh++UBlUPfAhplbrKQAGaYCULaMZXRA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K3fTBgFEeoiUqz4c5A5Iyko6PMvXI88r0IjL063lm7fued40mbXWdvLqWGi24XEwG
	 4/BcNKCei3ms8Wjc/Ny+zpVsM7lYP9QzZnC6FDN1Oxtqhjpqf5UP2Apy9TaM6UWDND
	 tw7yn40vV9Fgm2blws7hSyKPVl6k/u4+lzVQktCC7OHJN4qEQr0BILHivG8uov/MaF
	 nxIi65ybJpkceVwdMnwN5R4FhfAHzpgp6WEf3u2BpJ9y4CtMSKmCWmm6bZzDoFiAXZ
	 /4x8BD8E0L7XuHN0GttAKtyd53zGGm/nXSUT8EQuN0O2gs4SYbJduAI3ohSOqF0jrE
	 4rorD9VQpg78A==
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9215934a14cso103417006d6.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:46:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6v6gWTvJ8MoTXyfwv3G4BRaq7PAjDUF+71Ptu8qASPSSr7bgXwqQ9nZU/A0JQ01iTTcFlrWtGcFxBJ0lc+puFOvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F49mKLjLTzcXfT+E4PD6kg1ZyRf4stl6Hb+7s7sQns/9GvfYQ
	ErUB2KtFkTAEL5aqvVHMODxjkOtxugpuWtV3UcQHlY5/YJJGwCkxaOt4CRwkiH8HlMu583MX3gG
	VmzKtCqbbJVjsRrFctdX7s0zH14CxWF0=
X-Received: by 2002:a05:620a:448e:b0:949:673f:72b8 with SMTP id
 af79cd13be357-949bab7c484mr6588776885a.82.1796161566275; Tue, 01 Dec 2026
 13:46:06 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-2-song@kernel.org>
 <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201074353.GB2883950@noisy.programming.kicks-ass.net>
From: Song Liu <song@kernel.org>
Date: Tue, 1 Dec 2026 13:45:54 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
X-Gm-Features: Aa3M54r49r9vyLEjdDfWC1tX6EcCpBukCGA9PCKoevK80h8X1fUKb0drYHdd5N4
Message-ID: <CAPhsuW5MhbQqfGxrvp9LyT2W6_7C=w5qxDF1y8PiktASztYdzQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers notrace
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, tglx@kernel.org, 
	frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:46=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 08:21:40PM -0800, Song Liu wrote:
> > The native implementations of several pv_ops are static inline function=
s
> > in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL th=
e
> > compiler emits an out-of-line copy of each one, and pv_ops calls go to
> > that copy. Today these copies are not traced only because the inline
> > macro implies notrace.
> >
> > Some callers of these helpers must not be traced:
> > restore_processor_state() is notrace and runs during resume,
> > __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> > and arch/x86/kernel/tsc.c, which call several of them, are built
> > without -pg.
> >
> > Mark these helpers notrace explicitly, like native_write_msr() and
> > native_write_msr_safe() already are, so they stay untraced if inline no
> > longer implies notrace. No functional change.
>
> I must say.. I hate this with a passion. This is unmaintainable garbage.

For these header files, shall we just s/inline/__always_inline/g?

Thanks,
Song

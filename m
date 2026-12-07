Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671276;
	b=kE3SpGxS4iS4bqSHlhyi5aCor9z7BeCzwVkXakMzqf/yV/9o7UoBTas1GKxUp80FvgWg
	 NrIDT/WDjYvXmodTa5msurwc+MsHgh37+pf1R2y3QxpXG7Lh7WXo+DEwQ92XYqAQOK3B3
	 yXrAxyoHFYKBT0qGdtIDub4laRYK7oTRW1eek+39C6VH+eoQqd/6YnHFM2tTVCEzHD6H5
	 N4DFvgygXg4PVRKADeJU3N/74SBA0Ki7TDBzcBom4Rp6nCvvWycz3dheXs52X4Jek1YlW
	 fFY/b6lkplQCXIt4c0CY5jb3tBiN9YkbcEdZAK5djtAgKUCr5WizV4oH2oyfQ6fDfHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=AwMOddnl5PaBM0cMt+cYkRURvg8RfQ2uTMzC4UlVOOpp6o85L0ZwPOnjeYeU3D63GWWD
	 f5PVZIwXKi0yLJwdmDhik+QQRg5/guNN6F4xDBA1/mq7pazXatFlW5TdTV4/AMq7maa0n
	 in4FAfrUmoY1/MTmLDQDj69qosyFABmwuNjSmgoJCABZdFRpf63hrilLOGLltwvNBR3HG
	 EWbZtEa7mWC0zJSV23xAdNzdXd0aXs9nVMN/82g5+VPkDKYYlr7lgsz3AZLwdzVjQgIOT
	 yqK19PV53nBh1318GGKA6LQ/2kxfYDbLGRURFgcO3/IZ1WCceoGI2HgumfjheoFS1MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pcm4YnRz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF60606A33C
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF60606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pcm4YnRz
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55be673e029so38051cf.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671275; cv=none;
        d=google.com; s=arc-20260327;
        b=Mbq36RR9RvXMt8QrUvnbf2Sy0kRmDdjaLTACQwH1FPxkuewQD5iPQg4Bh/ArSX8vax
         G2ZV2mauH7iQuRIXXix1Bo+URU0enEe1jv3DX1LbPxkcHVJ1dRkYDStaEVW7uEDfBfCG
         9xHXEFAz2KZ6Tkocgi1Y5n1L2U1j8e2O3TRIDufhbt9UYTVsvPVYdPaIaVtgaAqybIMx
         2xKcQeB9jAvW6RBNtXm7uZKe/nUPr7NuBPbROQQBxa5qI7d01d8w2+uMO9jmrmkCz5aQ
         BoPiGgEHIMROXz7GB4S9DVgOdvFEjTXZo/dpQ19tPyiClUELJFmJFRRkAwu1psyfPnDZ
         cP4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=NIzkGRbJyzq40TSGGPgkpf5js7WFZ/AgFY6gd5dhEW8=;
        b=e2IXycseC1Vyv8Y5pgy+xnfKdQE7Xh3DOxQ1jXxSqhNIOPrcImFmt3YNSXqvO92B/0
         luQpjAs0BWjgIGJI4D7nuzaCtydDBzEyAHnTjRrQOVwtKUFhwkvXD2mmvtIglKSfk7gX
         IW/Cw1IHsFGplWGBEi6SPrELhT0esQgEWWgQcJsefxJEiiBEUt8iFkJBDBrpqWXwdABL
         aHee2lCkRw6QcAf0zAe5AZUs1nEJvh3lORjpDKZ6OtDSoOXRzEEZs2a5mKgvn/aHJIJV
         rOkFePk+oqiyXbtYlnrIp/p+FLVodD71KJy7rmnza4LQ9VjFFPwb14ZBouaHhA741xdK
         qtAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671275; x=1797276075; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=Pcm4YnRzlNp11NsDDM4dRFIgv5eJ4gTfh/3XumtiuyImR2W7XYxfiQKqZEXfu/zxd6
         W4BL1h3w2vWbQP6BunM6MyB2HquMSkrHsfPswaZJq3KY/v3/2z3nVWeUM18c3eZIY+Ta
         5KTvRFTyzvMAU5X25DAxObv6iLmUq1hmh8jK7HaK32y41w84zOJOZ3/SwVoZ8C2wiHSg
         vMBBH0xzSwXTWGoY3kVP/JAkNMWTqWyprdJrwVk1+JeQHndqulIWBnyZO7enD3CJFEUI
         fxy1fbFMxQGkcyveo8GcDAZVGtm09KunFhilEqMeJR/uoEGYATahr0uS5SJEe+WMIaR9
         8QHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671275; x=1797276075;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=NLPJEz3VW9shKf39e06VhzNDYn9G8MBHM1p+Op0EFkvt91T+pd7HzifuDywJr1W4GD
         xlP8+z0LWwsFykKOj7fajX8NS7cnQnl9FrwbHVIqysIQPXS2VFxNtsMPv1O2TFzN2sgv
         LTxrFliTYrvhwjjZHqpKX1BmZHvJEDyBYZvorZ4fF8QZot2p2bDXVJhh3e09Z37+OKWb
         5ewCmCHiWiSy/eT4imCmDdTH9fEzWrzzs5rSk0952K23WGMqfnHUfhf6uwD+F2p4qxVu
         vpZhcVIKSM+776LhVgUD75Z/BvjqAXs9hPOHnWVpxNlTjW6WklEm9nUCNfi4gRyywYQx
         cI9Q==
X-Forwarded-Encrypted: i=1; AL+hErFQaHCzMe0uEWt9zSzSUo6RvV3UIl/cnE+sYeSIGdcYiScbai7uwYa7V/0FYMFSsR9XFCcaAmhFERGbv17tfPtgVP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1pcYbbiP8qpQ/Zx9vgQm2CGc8OIQeZy/gMI/6AJtHW6kGOBeE
	DpN5yDCaM36TpzZuTpjdwEXky2dU1pAQTdZ99gYAg+iiTFo7yOYWAOX9Xq4yrH3NpwREn+QGKhJ
	G3yNy5LLRprMl4L/JDyFRrPnDCneogF4GvT4MI7B3
X-Gm-Gg: AZFdTZdKZYw47usQGmb2rhZ5FsAA24CuORDAyTPnGRoDb99nfO7z8cFGJD069k9hiQf
	EcCMr6z9cp6tU0weRUh/nhCBZVRcLp5XXl51PpB5hE4SeVdasO13haXx1EjGxw/kJW9DiAd3pxr
	Od5kgF7fPtXlN7kL3jgdHr+s78QnzbrBgqljNwcPA2y/h5SAmFFNz+g+PFBPV+49K1R7cDPm/pD
	0XRIVIIlvolvwJKLgJJ+3J+p4tzmtSv+vjucvLG1hhnpMYEBOh+u7+ZOQTwqlfR+/+iY/S6PKUs
	dagI30d1qwsO1dh+GuXpjPuu/mEtUYAAv0vCL/NvNlzHIH9mrM657bOVeBp51uFtS5aUs8UGXsD
	FsjFHVI59Xpsi8qXybMXyiiPIL8A4qcXBK+PVtR2rrW7i9TpUvxwT1cR1BxR6PbmiRlE=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548840;
	b=C0Dy5T5ZcbnZE3TyBuz6ldQD76fNsnKgmmVC3utrTfS9c1ELPtFKTxGaQhbpJI7Bo0Lv
	 MDnd7G9Qz+U2p9dOgttGSCiXLyFP7RTdQmhDVaHPp4S6U/wBYmtVEfAP8PSFMjE/BrNp1
	 /IExQ1fZJuIuSMA2C6I+Ukq9xxHD1/JWpkIlnDN+uH55aMrGxCdD25zacjKoQ3UsukClY
	 1F9+jqvW1DzJtkWNW1KqFG60lOYDeTlGCnT8Od3hDe36TYlQne+M5RglQB0FRd2W7ATHA
	 IIRSkk2lgoMYeLJ+oEnWqnWo5MxtP3UDOPBm9WkPx91pcQvGizep3bXrW/Xl8N08UPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
	b=04iwu1/8Y1+JX7vMUvRFMHR4JrPgU/YtlGKjPVU7iPyplj03u97eo0ZuGiRVZmix2mKd
	 c7MjfrUnuNzxiTdEDHRRKRj1T2Mpj2nNvGXTM3F0Ifx5akmUPGQGXudV05SZejoeJ7YHV
	 pm5e62B2eTb+ixLENcdGNbLa1QfgI5TDiohotWRVjDHPaooslTeO7D5vRZa8XR/jc0sdL
	 SV1ak/wcXcmWL5ZhqMXn2kzSyz5DxiXGaVU3eE9iSAcfpwNYjEW8TN8yhCpMP7SvF8Jns
	 9Q6mDOPFQegV41ozmhsXZcJU2fvnP5fGHmO3BNKR/N/Nj7A3gxzcJhmWLN5W7/EmowQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="gvv/cfsK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108BA606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gvv/cfsK
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55df91cf1e0so149001cf.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:07:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548839; cv=none;
        d=google.com; s=arc-20260327;
        b=kP4Xg6wgLkEU379ZiluaW1U/9j+VZCrTCQatMuZaKdNS2eMDx6gFgyDDWyz5qWsCYs
         CK7e8OmK11y4+4FjcOrrO9uPbV9dSYVli4FoRWJUKqjG5qf8gv/dtdeq9OMSukDa706A
         k+jExZAQJ5qTFTMEkISNLoJBqQYhpzO9Ksix4Ba68zrvLmxCTJSsSj5X8Oa5uYQdTmQd
         ABzJebh10WBkOlw70G3awg7wwaVlJGh+3kUEOqkZ2PvtznpXnzEaq/kYP99RsVCsg73x
         b1+A5GyTr9E9IU6gVNZxUTHrSLnv7u7aCYiyzeRGfNcR/BolU7TTUys3LTMzgj7w2z0u
         IlSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        fh=bSC6ESwyWx2bvyC/xxXycC56JRpEHxFI8TcAsuZdZM0=;
        b=gtbhpJo58e1Ki+/UU8ZFlxrazY+qC99w3A/nUwxMELyv/TgFhlbdFYbZi1HU0Vynhc
         KW1K59mcGuNP+WhjZIZ6h/JvOU6emyIdFZ91zeDLRhWSRpbm5tgy5K3NbRmhfe4SMwY2
         ALs6nCAS1YtP3ag2BuOkCq4Vjit+c307nPnlh7Lurr5L6mGZud8MBL2BLqSwg0ZJ9pNZ
         yf08YZPNasssbbWEMOQfVtwsOISo23iNizs7q5ZtYBj8SFkq0D9nH72OAdIyTrk4QqD8
         AQ5W8XAoj/OCV4VgNAiN4EnGJYapnVr3uwdrQC6hHWXb7s+swDnlseXPV3GPKee1kYzR
         I8vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548839; x=1798153639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        b=gvv/cfsKW8xdmh5CEqos8sLehFoQuPZ71RWym0pxZgIvO8ws3h0Q+BTZ9esFfPv2EM
         spPyE/PgUxAOud7TsTddiDbCYtTwWPoROdENE8tlZwoiWUvntCiZw1aonXI8WReTHrt+
         jU+5hxU6znS26E6W95SUs/klmYFQAOyQ0AvitoB55Xy8UX3/LkvTEZ3QehRYD0c70jDR
         se7pEH1SSKkvia6IbU5QcDx6hPKrjfRbYdU1IDkfBrMCqnO5MuwK0nrxB9X/g1+DY3KB
         EXmUYYCaRDGtsdtQaagAiqA9MkmopcSBP2aUXnuBgFLrpHz35obvLOwLkKqik0BjEm7Z
         hsxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548839; x=1798153639;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCLREzGdu/9bQJEtqWhaLNQc2xWHN3k4eRHTXAVxbWM=;
        b=CQpbfXhK555ESNbH3TkOfB0YL0vWqR6NS+E5li/DG+e/Tb4hqOwta8W7Fr/Agfhw/s
         O/1tO3gemBiWDW3gEayWOp6CP5gI7ONu0mVOKA2q+2K91g1m5Fbj+FPNkMGQtOjsP0Fg
         Z/3/RDKBTwbGnIncBCFgiQ6FFtBMO4JkmPCEWLw5tcZ+i2jT4smVih67maRUbkGct75/
         tV0k8DkUKsnCmTiVyeL/4G2Rm3TH2a5k72OG3VO4XKGEzxfClxgeWw4kdpDCl/vvqAeg
         mKNX6fBLjMcdQRlSPHeuDWHX8EW2QRXPCsg9NaQk4wUkI5gLLAwdRS36t+sZkOtRJXsH
         ySXQ==
X-Forwarded-Encrypted: i=1; AL+hErHQSYpzm1QnqcheR6dh2UnXbdvpR53045yWuFS5evNETIFQ2IjLvwC3Yna+LMxeYwDf+EO4+TaVZThiyEPVi+vvbjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uENJ2mBDCi+5duNjMjVRC91f4cuTkeLjnweuE5BcCgd+xhYQwf6
	TIYKak35QJV6mceJ28MUHq2rpws5yipJSwstD8jIX+wlt3m40lLl1XchXPYrFDTIxV9SSoyipSj
	MLkiG5qvEm7XmMpSFDIaRKCB1fBrro/auiPQXxNsS
X-Gm-Gg: AZFdTZdei810W3Lpk2vaP5IDoil3BQL3Vg+JfwoSgq99H8oB6S3v+/lZ8VsI6DgXQLL
	UW/ryr4fmn1QCr/pYV7woPadu5zbxycgorYG1QGehkSVZIhU7darpGPpWWOhl+8RRWMwI4QcNes
	L8wC0NW4ufe8zbfktCzCirva931EZGRVxSu3F/SWDvSbPtn0gOBs4j2+45ytx1+EV0uuZ3peOXn
	JvK0+mahS9z0eqRxv1LljJZk2V57ThcloDnDgdB2ZUcegL6Vtpm8oHWU6vLWKfiO8Bygie5NRU7
	JOCJVbRNae3J1hbcKzjWQ96jYjYrJjn9KUasGjNxCHenIJrpESZaXvtxpJqvf1xVeHnWfnSYGVo
	bztFZgTgNvAe0am9lHCdyxCRmt2IGmB3N5JwTM1ckh1oHStlxEUlpaZIayRZv1/OenZRokEKVE9
	mrGEyFFpOxvIXU
X-Received: by 2002:a05:622a:8412:20b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5605c33329amr3480571cf.14.1797548838310; Thu, 17 Dec 2026
 15:07:18 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 17 Dec 2026 15:07:06 -0800
X-Gm-Features: Aa3M54roji017RTykC5_gWwkMaVdgQl1i_pr0SU4f9G0b8TQ7JMBesF8tlmGX2o
Message-ID: <CAP-5=fUqyfM97Y4peZLE6kUQiHjTwRG+UKaw6cjhsdsnnB6E1g@mail.gmail.com>
Subject: Re: [RFC PATCH v6 00/15] unwind_user: Minimal DWARF CFI user-space unwinding
To: jremus@linux.ibm.com
Cc: dylanbhatch@google.com, Steven Rostedt <rostedt@goodmis.org>, 
	Linux Trace Kernel <linux-trace-kernel@vger.kernel.org>, linux-s390@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:46=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> Overview
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> This RFC v6 series introduces Minimal DWARF Call Frame Information (CFI)
> user-space stack unwinding (UNWIND_USER_TYPE_CFI) in the Linux kernel for
> deferred user callchains (unwind_user / PERF_RECORD_CALLCHAIN_DEFERRED)
> across x86 (64-bit and 32-bit IA-32 compat), ARM64 (AArch64 and AArch32
> compat), RISC-V (RV64 and RV32 compat), and s390 (64-bit s390x).

Hi Jens,

(Trimming the Cc list to keep inbox noise down.)

Sashiko finished reviewing v6 [1] with 0 Critical / 0 High findings. On
the patches I wrote there are a few small Low items I can fold into a
future revision (handling -EINTR in unwind_user_next(), adding
array_index_nospec() on the s390 FPR path in patch 12, and x32/i386
timespec/syscall portability in the selftest in patch 13).

It also raised 4 questions on your patches 4 and 11 that I'd appreciate
your input on before touching them, especially on the s390 specifics:

1. Patch 4 (unwind_user_next_common() SP monotonicity check):

   In kernel/unwind/user.c:

       if (!signal && (state->ra_valid ? sp < state->sp : sp <=3D state->sp=
))
           return -EINVAL;

   On architectures without a link register (e.g. x86),
   unwind_user_init_regs() sets state->regs_valid =3D true while leaving
   state->ra_valid =3D false. If a topmost frame has not changed SP
   (sp =3D=3D state->sp) and recovers RA from a register via
   UNWIND_USER_REG_REGISTER (for example an epilogue that popped the
   return address into a scratch register with CFA =3D SP + 0), this check
   rejects the frame with -EINVAL.

   Since unwind_user_next_common() clears both state->ra_valid and
   state->regs_valid after one step, should we allow sp =3D=3D state->sp
   when state->regs_valid is set (or specifically when state->regs_valid
   && frame->ra_rule =3D=3D UNWIND_USER_REG_REGISTER), or is there a reason
   to keep strict sp > state->sp whenever !state->ra_valid?

2. Patch 11 (per-frame get_user() on user .text in unwind_user_sigreturn())=
:

   unwind_user_next() calls unwind_user_sigreturn() before CFI on every
   frame, so on s390 every aligned normal frame executes
   get_user(insn, (unsigned short __user *)state->ip) to check for
   svc __NR_sigreturn / svc __NR_rt_sigreturn.

   In setup_frame() / setup_rt_frame(), the kernel installs
   VDSO_SYMBOL(current, sigreturn) or VDSO_SYMBOL(current, rt_sigreturn)
   unless SA_RESTORER is set. How common are custom SA_RESTORER stubs on
   s390 in practice, and do they typically carry .eh_frame FDEs? Could
   unwind_user_sigreturn() match state->ip against the two VDSO_SYMBOL
   addresses first (avoiding get_user() on every normal frame), and
   defer svc opcode probing for non-vDSO SA_RESTORER stubs to only when
   CFI lookup fails?

3. Patch 11 (raw svc opcode matching before CFI after noreturn calls):

   Related to (2): because unwind_user_sigreturn() inspects the 2 bytes
   at state->ip before CFI runs, for a non-topmost frame ending in a
   noreturn call (such as abort()), state->ip points immediately past
   the call instruction into whatever follows in .text (an adjacent stub
   or literal pool). If those 2 bytes happen to be 0x0a77 or 0x0aad,
   unwind_user_sigreturn() would misread the normal stack as a signal
   frame (or hit bad_sigframe and terminate the walk via state->done)
   before CFI can unwind state->ip - 1.

   Splitting the vDSO address match (before CFI) from SA_RESTORER opcode
   probing (after CFI miss) would seem to avoid this for any caller with
   an FDE. Does that work on s390, or can non-vDSO SA_RESTORER stubs
   also have empty/unusable FDEs that require running before CFI?

4. Patch 11 (empty vDSO sigreturn FDE at UNWIND_USER_MAX_SIGNALS):

   In arch/s390/kernel/vdso/vdso_user_wrapper.S, vdso_syscall wraps
   __kernel_sigreturn and __kernel_rt_sigreturn with CFI_STARTPROC /
   CFI_ENDPROC without .cfi_signal_frame. When state->nr_signals
   reaches UNWIND_USER_MAX_SIGNALS, unwind_user_next() skips
   unwind_user_sigreturn() and falls through to unwind_user_next_cfi().
   If the context is at __kernel_sigreturn or __kernel_rt_sigreturn with
   state->ra_valid set, the empty vDSO FDE has row.signal =3D=3D false, so
   unwind_user_next_common() bypasses the UNWIND_USER_MAX_SIGNALS check,
   accepts sp =3D=3D state->sp, and steps using state->ra instead of
   stopping.

   Would annotating __kernel_sigreturn / __kernel_rt_sigreturn with
   .cfi_signal_frame in vdso_user_wrapper.S be safe for existing s390
   userspace unwinders (libgcc / gdb), or would you prefer handling the
   UNWIND_USER_MAX_SIGNALS limit inside unwind_user_sigreturn() (setting
   state->done =3D true when it matches a sigreturn trampoline at the
   limit)?

No rush on this given the holidays =E2=80=94 just wanted to capture these
clearly on the thread while they're fresh.

Thanks,
Ian

[1] https://sashiko.dev/#/patchset/20261217054630.1711222-1-irogers@google.=
com

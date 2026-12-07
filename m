Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671706;
	b=iSXl9KvqAM5X5RTqYzEWmJ0cUK2gFiE+4HqvxmVzREKl/F0urOELooexhIG+m5IOhqfO
	 SXYoUodIWmXNQ/Y4kOe/NIvfETi1aBDqD4jYtvTbAqE5pAyhykH+QnROttrvCQH+299ve
	 17Cw3givg+fhZ/qk5yFyo4lcm8Ed67L8jpz8tp+IwHq19YqbZEyDCZ/Xm9gUu5xndDCjg
	 ukcBtieSbmA6m8LYXNGr3cL6BGcigciGSZyQAgq5fbDNaXVmwL9ugj+Qn+DLiFA1RWFPk
	 vccyDwndkz6hCEt8nf3GLb/OhAMS9IsEfGq7QSe6DRc/L38UnmFKCR/CCL9hBZGkPRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=VrcUA1glYR+vH61SFSGggBHkW7jhStyZJ5RlCvJubOlof5ddq5hz6kwwXf0XaXoQHmCk
	 kNwJJDDGF3VNRODEGF5AGxKo56YLyBM0nMhJ/spfPT79yKhiX7g81qjUP+/uyOVQke8Zh
	 91Q3CAXq9MMQWX0ulQCV6qo/xKCH20cljc84ttwQCM5CROudVsfXQy7rwvXy6eZG13Btf
	 d3LdLH7qk97tEmQJVPVdWaNbhsb1vAwt4FYMR+wXlePaAEFWtJDWg+O55Tb0QCCxt5yIs
	 l7++pVuf4FMuJS1VH2DTSz1yN9nqNUsykIYhXlzEYyuDHmpqhZqDBEwTg7nLRpOHUBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5F8606A333
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F5F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so40531cf.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=SwGrPam8iKzx4yRbUazD8W7ma/9xRgHqIkCJDiT/cL3u9OIG1Xcx/eMCH0OwqNYTxP
         B/T3yozQacDpY/i/bcui+4O4AnCi2nNVPt0qNaksM/ajJ10XY2cMadIwGYY4y1WgcM8s
         vP8Q1lDJl+AlX0KmvKGoj3NGoy5cRPVa52SlJ7yx8dJUeIwc7ESoOlcZem26TQWUtK+k
         +ImMh6tCbm5fdAD+X4Kcn+UUNP25lYMPmZkap+k2s2ZAyG3Eu2ovfC96wrshab4i6kwL
         Ese6QHOuJCF6aCSd9JCKc6PsfToHs81NHLAc/2GD2zdUl5RbSbIaR11ET4o0XvPZ+kGc
         ZwGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=Sr5Y/saZ10E7MWZmnAmJDmPO/qwMX9sFvgrHDavm/AY=;
        b=f0IhsRC9zLVF05roKFpjAnia//Ua42r2ZuLBrP16DxbiOPdgyT7FffaIBf068UUcwz
         rSAbgNIpcWanBeomTuEC+5UDRef28fzvrE40KPo1wr+72RLboLFlSeJsL+BFTl7wfA5H
         hWH2FaValPXOWnAtrmy9TJ0/LpUaMXWpRBDEU5sLNylMAnTUmI9gESuBWsU7fNBR0h7V
         M6xaLOctBstSouL7xI5L/ahte7z2RUKigAYjvFdTP4jHOj6GUQ6IYLrHVDeWp0EtefAy
         PCkv4/b1dTCvfE0ftVaZfHPSmrkx18vhvxxU/mU9UCWo9m/h3VCOcNW+8NA9+6p4WouZ
         ogxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=ZMmgMhxTcgwpkEoaPWqTdR/vIvKMqRjW4WhVdt7IJMFJY7c4nHo8jvNuL2wcl0uegR
         dfirGJz/29+X5xRq/Uvu+CZTDrRJ9wam/APw6sKorbc5VUUoRsJD1kkTA9VD5o9dV783
         VStoajsZOx7xi4k3Bp2K8BK2xbhpW75dvSdHNHyYWDtMO6oVdJL9mliPQoxHyCCNJPNy
         UePcTwPFd+cV/pmr4/PflRCGW6cUovmX3Mk4zes8R+ymukqqzEZOG4qj7q9mAfAve2en
         GIrNlMZwYyNAV4lGbOprxpqwA5P0+HLVZ7zpuXTiWsW+mqwTijyvJzh67uZEMjE2MWr/
         DP+A==
X-Forwarded-Encrypted: i=1; AL+hErGHaqQI0mrpttWRb+J+qK+GHhtAky+sYhSEEykDzfJNSws1Eqgx5GanltDngRLFGNsoQBRwPYWPGKpQyVn7JVjLR6M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vzTN1bG/xR96l1089H1iwTqkEGxgeuRZM+amOQDkzqksGnuZV
	rcMWPGuh2Hrb9v9RrUeC261KQtPZFB3/iZWNV9Uh7MSbiWRJRmB1zk/n3fQ9lRzVKEGyGcT8jvM
	jgswwVdfRGtZB1LXTNc1xGJIinm92YJQRlZwhMAP5
X-Gm-Gg: AZFdTZe9/N88w26YlLPq6ZtfO1tEi4r5ptFDtuBUf4l80q/Rz6+z12MyOfN4akKJyiW
	YjuTAcLiQADK3Z+0heXEsw4E0lfKxSMUrB1eqdtsRp6wt0SgL1OW80J7/h5mVvKnvZQpig5AVql
	7ulG8xCVTLSzkzf5yLRYTQyHK3OvAq0R3Kj6JqKINEnKVzvsQHoVPM1/5PzWwSXL2t2rOdRvFKT
	RQK5YDr6KaP2JSLxXBpL1rhYUI309FFAOn8SpdXfjHfNZbMSkSu56dU0rXemm9Zlj+0772vV4LN
	T6zLoRRIROlDRwNJaJ2bEFjANf5uUpd6Z0OzinK3hrWkRjgd+g8hFexWyTCwqJxY9/1BezLc5Hw
	XovqNJzIhYphu+kCCL+flBFolX+rjilpBtehe0DGzQPqIr/xhXpf1Z1elhIj9k+jQENo=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157615;
	b=JvP0FB3ne1vCH/KqhYaNC+/TxXO/EGXltxz0eetyaH3hRxDb0c18MXmuFP66t0P1vvLG
	 ZoCWAFFC/T8WKfl0Iu67WH4xLFKytYxeFxHGiCu6I4A+Stu7OeFEEQrROnq2OsQZsdp80
	 P7VcEE9oEjTjIuc4yappQ7YVTkQnfhZWwU4OGq4Jrv3MmfgO4/XQMz1OlXul1W9PTcZ2h
	 nKP575R/Xxxo7MGBtOJQmVruJ6XcHUC+LL+634PpAt7UZbHnR4cenMkHiubISo6maRUIm
	 4BBfNh5WeI2Gm26lVCn2haE9DVCZ9eO3UWp4LcUzR1DiPI/DB+uMqW4eqMr+YI4UOng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
	b=D+MziqQyVKZd6LEKK+gM/M4adva/Tj05466QJQt4gthmod2MkstyIwC9n8jjoaKhcHLh
	 cBtqpUF24ow+jZ0+lbWuBpHkjtlAQ3rRNRnh1g2EEAb8lspETOwU/qnIYBSNWQcSlq7FB
	 FqN/T8ANQ+HOxOhoM0bzt75jiNtx0QEckijjZ3yzLJY2WKCYm+3lkqlfbmcQqbsk3LVTB
	 VOfqK/u94iRghqI+yHEkvLQIPcmQBS6xcnuIBLqxa1FzsVi85NhcJFeNWTaCKDbzG5+Uj
	 n/2vwISxb1xn+wnEmGxKl9txT73+VqjLXo4DgikImNKOIQ8ov7u+cw7+kiYDLGp//Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZOiFIbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C90606A320
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C90606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZOiFIbz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so7811846f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:40:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157614; cv=none;
        d=google.com; s=arc-20260327;
        b=GPbR+ImhGXoPMkpY4pyNkn6gXuyB1kG7BE0ld6sLdEcQBrZ7oKY8LHSJflWvov7tIY
         g5Ws66BTJiGAtLZGk1ToLJre/dAadSjnxZU8p9Aax/qS5IOPBsZRfpFn9oEFadSu0/xA
         muC3Zw8y4BtEiYblW/HExwUk1uuuecZN9P+ecS+VQnfgNl+Au3SE3/GBb5pAhYZj9J4v
         CdbYzRrFN3lJGP1+APl8KonkRaizdBxtM4EIIYn/edd1NaM6KuBjfDWtBmqqDiRb3d1M
         hoEfJ3OJ/lcssey9OAxr7WOXRKMPMwpwDyb3iNc1eVz7Le66Il44P9qQS2uuGYGtcks8
         5jIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
        fh=m7T8AXlSSmwZadNaWfQzKGHNOoFajqIAK2JNLCRZRV4=;
        b=OIiKK+NkNa4BFmvO7IWZAMbnN52m7r0WcRXsftC9prQ1w92TQoG4Q/JmiebvniBaJ8
         j6pTpBJl//VnYSLURbqVofPhlRf1FObwTqN81Q9R7bAWVjx05cUcm+xv3VsnsVgwtXkN
         90Z5Etb9ZbB045Ck3y5+c9CZRqMGhsLjtItZqaNOuS1wefeI1+3FnDGXmGl+tgSUESmX
         gs+aEK4KlXex/QQUJni11lvktRFHgDzNBjI53JJtyrjCk3tN0O/78faMnzeD68nmKMz8
         TIjtrd4d0d1WxzOhbEhx/3CSRuJ3Onw7S0mbhB3Wr+HPe+3978pbdULY7qC8qb8or9Zn
         H+cA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157614; x=1796762414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
        b=EZOiFIbzsLCVmuNHjJ19EgoSB4cdKe4DYTJEIYz2dZG+mMMFXYFYnVD9UMVoK4iuY4
         rITXu76EkvEpKJ7WKyyDBZuZsMARIu/2ALsoZdRvZUme7nNzFxU1pB0dg97v9XX/WOFe
         VQgfBK/v0l0VljTjXQQsEPTfdUU0qWxvbX1gq06cqMdeUvQRwyG3CUrzX9RWbEDVoGvy
         1j3vSWJnBZ2L1exzRwSxRPPioB0eK3ux85SBk9icuKPxodiCJg8vqibXdsklslQg2fP8
         OD0iRmftEXZb/MBs7hf29uj7tRU1DjzQPeUr5Y6d8JYhfuVUxlBadeI+4DqAAxyS/Td4
         uGhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157614; x=1796762414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGcdbq2MU585fsQDFkKWwGoPVu4cnD8DI037pTg9CKk=;
        b=MVCsjchv5MO7BDw0m5IE3AFzz3rsbegLWQIYBKc2m9U2eBhlrTXwghmGaoBLiobKLj
         ceTi9YF08N2qoeGDmU3Bu/J+51ST7LlZCbg4a3h0r4tx3EZrJMPrLo30+JTJZtk8GOGS
         LviohAB96E1Im19c6RCuJ4z+w0FgEFiR6PaKqYuJQFJMqLHrFXZ4klj3XQTXb99ZBmNB
         7kbTbCiUVrOJ7Strx7bvleZisgLXchxAUSIEJCh9aGViNZnlRFft/LmlOiWlRbhcfV5u
         4UuXajo5565Scm2hbYlbqVfpRY533OLO6TWagtItHJyBDF92oHTiEmTv3RFXwTY5w/ug
         NgUQ==
X-Forwarded-Encrypted: i=1; AL+hErFowaIkH47S/eNEjwoXkU+D9wlhgDFO2E3+3RdDQw/cDS09wx+xGYEVMTLjvuFqI0bsmtrbwZ2fr2Kin7ybhw6hlL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/F4vfpM347MwSwU8AJXCCpns8PD7YSyGKCZTrSPn3GRoG0ZtSG
	IE4g2fOT6YK6NoH2Xsuwd5nn2Q/X1Rj1ROh9FzZR4QZcxsuoAcxtrrJNHbEUBDbq02iey6O1ayL
	/iG1h2ALFypC9zTGn+2xx2ZVUZtFG3ew=
X-Gm-Gg: AZFdTZc74FOZii0mqxFmtHAU9h7+O/l3dtRBxjV2c3BMXkeMjU2/1qTEAt636HoFMZC
	B1Qpg5TE2PF4CWlUeVSPXzO5HbRJbYWDYS1feJYyeXJ8YfdGJoHXr2/6va67FGBGaZdqRf9javA
	w8VNDBCWo33wx99S6STjCDSSIECDQ15yLCIh0jDZMbzkNdhAguqK4yi1rOStWvEnO3cGFvZKujQ
	dcJ9UiGoBbFnTmiY+EzV/F/4MX+Voweb8rws/1W7IYAr2kCimL4892Liz/7KTGENrHclLbD7hjF
	e6/sseD0ZEwnvCcdIDWcgqP8NcfAkv+kKbrh170Ybg68EmjUk0xNN42+RJVu1OXzuF3z2vEpFxz
	jdtTduECUO4g7jwMqfHxUf5jAjZjmOn1Np+UEjKSJTHLOSqqpowDgOodnfd16fOvRg0KjBba11b
	LnyNWMml4MmLJIWvWv+fGRyE5Hctkc5d9LgZc=
X-Received: by 2002:a05:6000:2c13:b0:491:fd47:5df3 with SMTP id
 ffacd0b85a97d-4abab02d216mr72153527f8f.7.1796157613642; Tue, 01 Dec 2026
 12:40:13 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130122035.1586780-1-dwindsor@gmail.com>
In-Reply-To: <20261130122035.1586780-1-dwindsor@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Tue, 1 Dec 2026 13:40:02 -0700
X-Gm-Features: Aa3M54rdT2stOTbDPzB3xcwUcuHEhWC6BY8CJF21EA278Y9gvnFm__pnWi2lQQ8
Message-ID: <CAEf4BzbBxNWrT+VNwXKFwgjqid9xWACxD1jzwE-=FyOJ9wHVOQ@mail.gmail.com>
Subject: Re: [PATCH] uprobes/x86: Recognize user ENDBR64 without kernel IBT
To: David Windsor <dwindsor@gmail.com>
Cc: peterz@infradead.org, oleg@redhat.com, mhiramat@kernel.org, x86@kernel.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, andrii@kernel.org, jolsa@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:20=E2=80=AFAM David Windsor <dwindsor@gmail.com> =
wrote:
>
> When a uprobe is placed at the start of a function, the prologue has not
> run yet and the return address is still at *regs->sp. To capture the
> caller, the unwinder checks is_uprobe_at_func_entry(), which looks at
> the probed instruction for a push %rbp or an endbr64.
>
> The endbr64 check uses is_endbr(). On a kernel built without
> CONFIG_X86_KERNEL_IBT that is a stub returning false, so a uprobe on a
> function starting with endbr64 is not treated as a function entry and
> the caller is missing from the stack trace. Most binaries start their
> functions with endbr64 since -fcf-protection=3Dbranch is on by default.
>
> Whether the user binary contains endbr64 has nothing to do with whether
> the kernel was built with IBT. Compare the probed instruction against
> gen_endbr() instead, and move gen_endbr() out of the HAS_KERNEL_IBT
> block so it is available without kernel IBT. is_endbr() is unchanged.
>
> Fixes: cfa7f3d2c526 ("perf,x86: avoid missing caller address in stack tra=
ces captured in uprobe")
> Signed-off-by: David Windsor <dwindsor@gmail.com>
> ---
>  arch/x86/include/asm/ibt.h | 39 +++++++++++++++++++++++---------------
>  arch/x86/kernel/uprobes.c  | 11 +++++++++--
>  2 files changed, 33 insertions(+), 17 deletions(-)
>
> diff --git a/arch/x86/include/asm/ibt.h b/arch/x86/include/asm/ibt.h
> index 5e45d6424722..c0cf481d50d5 100644
> --- a/arch/x86/include/asm/ibt.h
> +++ b/arch/x86/include/asm/ibt.h
> @@ -17,6 +17,30 @@
>   *
>   * When all the above are satisfied, HAS_KERNEL_IBT will be 1, otherwise=
 0.
>   */
> +
> +#ifndef __ASSEMBLER__
> +
> +/*
> + * Not dependent on HAS_KERNEL_IBT: userspace can contain ENDBR64 regard=
less
> + * of whether the kernel itself is built with IBT.
> + */
> +static __always_inline __attribute_const__ u32 gen_endbr(void)
> +{
> +       u32 endbr;
> +
> +       /*
> +        * Generate ENDBR64 in a way that is sure to not result in
> +        * an ENDBR64 instruction as immediate.
> +        */
> +       asm ( "mov $~0xfa1e0ff3, %[endbr]\n\t"
> +             "not %[endbr]\n\t"
> +              : [endbr] "=3D&r" (endbr) );
> +
> +       return endbr;
> +}
> +
> +#endif /* __ASSEMBLER__ */
> +
>  #if defined(CONFIG_X86_KERNEL_IBT) && !defined(__DISABLE_EXPORTS)
>
>  #define HAS_KERNEL_IBT 1
> @@ -41,21 +65,6 @@
>         _ASM_PTR fname "\n\t"                           \
>         ".popsection\n\t"
>
> -static __always_inline __attribute_const__ u32 gen_endbr(void)
> -{
> -       u32 endbr;
> -
> -       /*
> -        * Generate ENDBR64 in a way that is sure to not result in
> -        * an ENDBR64 instruction as immediate.
> -        */
> -       asm ( "mov $~0xfa1e0ff3, %[endbr]\n\t"
> -             "not %[endbr]\n\t"
> -              : [endbr] "=3D&r" (endbr) );
> -
> -       return endbr;
> -}
> -

would anything break if is_endbr() detect endb64 instruction even if
!HAS_KERNEL_IBT?


>  static __always_inline __attribute_const__ u32 gen_endbr_poison(void)
>  {
>         /*
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..bbb71ec44c6a 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -15,9 +15,11 @@
>  #include <linux/syscalls.h>
>
>  #include <linux/kdebug.h>
> +#include <linux/unaligned.h>
>  #include <asm/processor.h>
>  #include <asm/insn.h>
>  #include <asm/insn-eval.h>
> +#include <asm/ibt.h>
>  #include <asm/mmu_context.h>
>  #include <asm/nops.h>
>
> @@ -1928,8 +1930,13 @@ bool is_uprobe_at_func_entry(struct pt_regs *regs)
>         if (auprobe->insn[0] =3D=3D 0x55)
>                 return true;
>
> -       /* endbr64 (64-bit only) */
> -       if (user_64bit_mode(regs) && is_endbr((u32 *)auprobe->insn))
> +       /*
> +        * endbr64 (64-bit only). Compare against gen_endbr() rather than
> +        * is_endbr(): the latter is a stub when CONFIG_X86_KERNEL_IBT is
> +        * unset, but userspace can contain ENDBR64 regardless.
> +        */
> +       if (user_64bit_mode(regs) &&
> +           get_unaligned((u32 *)auprobe->insn) =3D=3D gen_endbr())
>                 return true;
>
>         return false;
> --
> 2.53.0
>

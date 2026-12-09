Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838901;
	b=1RDwL4Hsk8IczKZcr6yEA0oK9RsUNLS0eiqTH8ho3tk/WPvaJT4/81/9eoG3eFkrWasS
	 H5X2ypjdiOkqHB/Zl7c+EDVtYymJj3eIGgTF0OuxkXWMsE8nVFy2fm59oSr1gzc4qJ5z2
	 X7D2pLONBdRfgq7oc5Vg42Wl6O7ARntrYmVlgS4NqozMQqxZg8lrM9guUsEoUIao3qRSe
	 pz+dWQrYP6zbCoruvjKj7e1E5mrixgCRWSxOP0/zAU2J+6j/BXd7rFG4K6ug2ERKylXwH
	 u80Iemj0FNn6KZU2Lj0YdaagDsxXb2VbXrB+tPCNRZcZIGrcskUh9i/sVuPGvkyy/fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
	b=gngfI2xuJjE3qgD3mzukwQa5fdOA3vh1OTAJZ0dPUOoXtBbIfG4/kErwwXmGF08T0tAB
	 7ptubvrY8Y2KQbvOG4XyvL8c7EMR+qImFQoKbG+RGG23ZToIxfxItAWTWs9o4yQgIq2bF
	 LpmjXcGpl95+WWoxefDT/fc9lVV0mWaL810IDb0xXTgE03p9xsyGrERa+tdJeWipvouuR
	 81FFzFOCl6bnFS2VCJZS8kwGn6xbFFP5Kiapqdc0qUdmvi0I81wkfMcKV7w1sTc/jrfXD
	 ZcBZcBFzOOfh0fIbymrfZP410S2FkqTwI2sf1ZsKdluCUGhb1jY0iFsVqsKiEAzdh/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4C0606A32A
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4C0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52640e8b95so233543666b.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838899; cv=none;
        d=google.com; s=arc-20260327;
        b=V9oeh3mPPYUJbp3z8r8JZYWIDKXhRWEiByyeaJgcFgjAg5v8WEuHeW1FN3luvwLmvK
         3dOZHyrwIxP0lH44Vk4qpmwApBfPVPEmESDHiXeXK66lnGGcDMZiK1rzk8VB3vz/yhWq
         0O4kuPncMvEez16aLqjtnRRuJqoVi+BQuLkvotUBiL+q3A5uEM1byJM0MZFeCBZMd5Ym
         WGXFc/oGdGkaPryTJ6YWDxd9Fv/j+X9C7cXAPoabdv571edvET6kEV9s6T18qoGq4bHJ
         ZqEDftIN/SlOGz0NXaKEBKY3NGUMxd2DCC0U4En3y5v8pTLwXZHCsB2glKflWNAvz0fd
         1MDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        fh=erkxiiOYz45wFHRarLn9ntfn57eGfBsEqkxh+HlwhqM=;
        b=Y0bS1ZT2xAO/vEjdp7ihyR3KcTkgHsYkrBqakniXQgvwiGFIaFdx3yvHVf4pJXRwqY
         R7iRkcsvWo68OlXrVxMfiEsf+QRh5re7mN4BJRZZsFm5tyB5G3WyzgqojFsHpzbpNq8B
         8Y1Yp+0tGSQ9mnZyaphjj2JT/WedbildXqBQX9VbOf+ydXf97o376Vju3IIgpmM6Cgph
         U0qESkeKoAg6rQt5K6OwdjI48XkHx1DdVADvOyI9mkf4B7UP8lx73oFH6dBl+QvLWTsy
         X6vGROwPZ+Cr0YT2p4KQSIi4t73+03joBX6Nt9U8yTc4gC1qHfui8bdCB4AIK1R5rizY
         sEDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838899; x=1797443699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=Vfl7MlzIH1LFyK5ZnJ7yxN4G1B6KjllavLURWSiMtJUhV9/pgU5rO14XeclerA89uO
         47weJ1U9qwmJnNIiM1HU6G0xwkkJztpQB1W89ZGh2d/3vUStcYC584HfGVXFAxxBMwes
         eoAc2HfXD7Mx14CmAatnLR+TovBpqEucOG7fYrNA1Dnyksf8CaFR51X0XHY9iPmF7fv4
         yIKLgn27OeiNGer54YrvPVo/nNZHCCRaRYeKThN5Et2Ql1fAI374jiKLn17Yd2UGlCFY
         ZzrD5U6VBY+uzjauplj7NtNJ6i6AxAZWPd9ZPZDXXcKvdS31a2Xj08DrGWRlLoz8lFJg
         u2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838899; x=1797443699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=agGRN3nEQD73PO5aYcg+diA62CNZbG63gLDimZ5IZKnMIFmyHUQCnxJ8k+sNYjNE/y
         RuVA0LJKSQUq7p4eVuKBjzVIOkfWxtnWfAKg1ohJh1kVBIouBaeuQDSw9sbrplMQ8ZER
         Lp1JUjwq2rJwucHPjva+7fldHYDyMYc0KOB9mGMQNm7cmESY4XXsyr5GSdZ+YBQyL7pH
         92TKXi2a9Tt1jWNqCKRBmMDg/JBapuDxhxg8OmrdolLPgM6MVs/j/hXLFWG/MpwCgyeW
         1NipRZVj39A7ECowp5Lf3W67TMcu9EciTAitbLjpd2d+Ib+qABdYYMm/lhPu1tb15dv8
         RMGg==
X-Forwarded-Encrypted: i=1; AL+hErE9GFAwUblJAtYo3RVWq5Pv53N3CRSEw7Wdfl3fvbmwc0ucUEUdbPAAQV92NuxRGkDwJgdVvty1sVYfyzI8NE54P3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5a+dcl8FAHn4oz7DbXHh2T4oXqxKlHxb+ukjBn+P4odHgAys6
	xIu3se0WMGiC4an7o80OWZqsbdzyiTr36x+nzJNq6/I6s/EDUn8OrGOzydsS9aGrTj4twYFvSvP
	9xmr1m5fWyP04TH3lROytYpcTbqKhMnIeJMMQ38mh
X-Gm-Gg: AZFdTZdKBFmwVCM2k4mP6xMdfJX3mhHoTPIdDoYbhd5XiheGD7nPN5Yu8Xz1edN52gG
	RuiYA76fGSdX8O3VKhXbARVUr0UkNzUL0uc7YbY5dij94znc4i7O7IYiPwz80a8Ddzue39M0EGf
	wa5g1BvbjLruWr6uyOgHjEcsse1qOrLx+ApShaoU04V4hQdH0LOLAJV+IwcYtwOCk+rBpWYVmB7
	n9NbLfse4PRTwwD1q5a/+2HT1EK0KkX+AlzNKvYw01/gbtfiElvF+LXKST8orC15rr3KdvrUOJ4
	kaPFtgkFCoLW03aLFGc7yUJpRbkAH7GTT7PYVE/W0E81e6tYDS3XWLNnDLjaLNxrz7I8qoCXW1R
	YKPoFRo9Oia+OMfbORKH0VF0r4f2W0Dpx/8tp40bRSidhU4LDv0zQYyknXofBZild0z73Os9Xd7
	R857se1jGJRf+Cv8RMGh2ujZzC7xhOC0kq4n+39qSBPlf9DliWWpcK3QFRYIvqXhjj5nra5zJ5q
	KtXFppZV4AusSm7r1i2JJZM5kHA1Usqiw==
X-Received: by 2002:a17:907:934e:b0:c50:79a1:2a9f with SMTP id
 a640c23a62f3a-c5596244316mr271070566b.38.1796838898980; Wed, 09 Dec 2026
 09:54:58 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <sashiko-outbox-259234@kernel.org>
In-Reply-To: <sashiko-outbox-259234@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:54:21 -0500
X-Gm-Features: Aa3M54pCYXiDLJBQrV4Ml3gTPukSUT2SJWN0QzkNzyhqTSwa-NxLLKwaMAuj3Dc
Message-ID: <CADrL8HUMn5RMdTCUM_yE=HpqLp=uzgncmdajX-OikTw70vLBbA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] uaccess: uaccess_without_mm() calls empty exported helper under
>   CONFIG_BUG=3Dn
> - [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
>   re-inlined
> --
>
> commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Move the NULL mm warning out of line
>
> This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
> a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
> lib/usercopy.c.
>
> > diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> > index 067f919e47321..bb8f5a111b3f4 100644
> > --- a/include/linux/uaccess.h
> > +++ b/include/linux/uaccess.h
> > @@ -25,9 +25,15 @@
> >   * that keeps user addresses belonging to a specific mm must check
> >   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> >   */
> > +void __cold uaccess_warn_without_mm(void);
> > +
> >  static __always_inline bool uaccess_without_mm(void)
> >  {
> > -     return WARN_ON_ONCE(!current->mm);
> > +     if (likely(current->mm))
> > +             return false;
> > +     /* Warn out of line to keep inlined user copies small. */
> > +     uaccess_warn_without_mm();
> > +     return true;
> >  }
>
> [Severity: Low]
> Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls t=
o
> an empty uaccess_warn_without_mm()?
>
> Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
> with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a ca=
ll
> to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
> exports a no-op function and ksymtab entry.
>
> Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
> include/linux/ucopysize.h, and wrapping the definition and export under
> CONFIG_BUG would avoid this.

Reluctantly... okay. It's a small extra diff that I don't like, but
sure, I'll add it in v4 (unless someone tells me not to).

>
> > diff --git a/lib/usercopy.c b/lib/usercopy.c
> > index 9146c729c47ac..3d547ecb74df0 100644
> > --- a/lib/usercopy.c
> > +++ b/lib/usercopy.c
> > @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const v=
oid *from, unsigned long n)
> >  EXPORT_SYMBOL(_copy_to_user);
> >  #endif
> >
> > +void __cold uaccess_warn_without_mm(void)
> > +{
> > +     WARN_ON_ONCE(1);
> > +}
> > +EXPORT_SYMBOL(uaccess_warn_without_mm);
>
> [Severity: Low]
> Can the compiler still re-inline uaccess_warn_without_mm() since it is
> only marked __cold and lacks noinline?
>
> __cold does not forbid inlining (and expands to nothing on GCC when
> CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
> EXPORT_SYMBOL() does not prevent direct-call inlining.
>
> Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
> to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c=
,
> re-inlining would duplicate __bug_table entries and defeat the size
> savings.
>
> Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
> of line.

Thanks, but I think __cold is right. If the compiler wants to inline
it anyway, that's fine. There's no real need to override that decision
IMO.

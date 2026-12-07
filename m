Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642867;
	b=JFPv5XjlOkepwu+mvpGoNvRcJGGcoMiFV96CkQomLjsYC8fMIRak7kYN3FJMMlyJ1naP
	 lPw7ZDEb77PUB14E48bRBgzLpE1ZdWS5TbP4JoxIPhd0z/ae22tZDK4pM2AFn/YW+FmhQ
	 yVD8XvAlc0JMpmjUAWUuvDlpjcE//slXL6Ts6IKm89H9OGwjyKp3YTyqWd8qK7EcAkjNj
	 GMuL5MV3gupoOyMS74Wd+F2Mu53uKvnY2dWbabZEwCbpFdXHrrOPh9dgoQzaYy98cx1Aw
	 4VEaNhz9D8B4HLCta26lG52UIb517lOrfIkNSZjIZHmzqP8kwqNMYICXCMWW3okmo+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642867;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=DM4fkQzmJhVQfzK9S5ABKx2lQArFT1wlmMEd0YSJFAU=;
	b=owL+P56+XADCXxxl0d1gt9HB/3iJdst7B3Dwc7rAbxV4fCfySVEIbW8oQTGK5G6/MGUK
	 9XUbdRSkqK62rSqBcc4uOct+NBUI6hOAp0uJiPgH4TX5bAVyu+iF7I6zHggNP1dHunKex
	 GgA4UH1iuv/FXag/bd/wRzZlr9OMeoSci3BcBqKOyHIHE3u4SfSe3JZxS709prMXiDSZU
	 9BgExtBb4WgAox9J1+6ZRFzwb+TPw5DNOYpS6VKXt2SojZbsuAie9BQHOV0cm8gWrpTUl
	 oLdfmi9W73M+id0g7jM69SZ/kDEmKqvmZsujv1AZBj//s2O5p9lCxr72MBbMB7ubScQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hLmWSGoA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8278606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8278606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hLmWSGoA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796642865;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=DM4fkQzmJhVQfzK9S5ABKx2lQArFT1wlmMEd0YSJFAU=;
	b=hLmWSGoAZfli/WRbDr0aFhclSZGH8in2geRdgCj3mfZgRgPNkgbpy7XECVxNSHXMDFOlk8
	aA7tTYNeb9eIfEj+Dg7ygzqwf+P1kizKUxEyHFBFC4TDgB91yqGKhnU2izu5X9iWEV6bKp
	qgT0aie0e9fmcV2ZauNMrC9fzZM2yCA=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-465-fdke8i1fMYis9AfLIMWB8Q-1; Mon, 7 Dec 2026 11:27:43 +0000
X-MC-Unique: fdke8i1fMYis9AfLIMWB8Q-1
X-Mimecast-MFC-AGG-ID: fdke8i1fMYis9AfLIMWB8Q_1796642862
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so2343330f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:27:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642862; x=1797247662;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DM4fkQzmJhVQfzK9S5ABKx2lQArFT1wlmMEd0YSJFAU=;
        b=UkEMH/tIyaVDhYA/bY68QrKh8UsccY0A8+5R+tbe0Kp9KbEXZAoFTJdBbZtsvBnI/7
         sX6HmUGISr2raCrzXqnWK2eSfFKmbyQ22DP27dB8h4dRXDH0L0bgJrEXKi3tq7efPXU/
         yBW+/K4+t9fQB67vLo+Y6Dr+I/69NphZ5yXbMT410lLQb97r5YCCyBvMA49XBIXBB2Dz
         Au19uZhMnAEHRZ2ZBmhl/NN8vS3DKCgFWAQjXuMPMrjvrQnGnXlbCees8WVybCaDWDpI
         m0AYZ6HfgSmWd1nhW2kQQXBSaae0MRv/RbH0yAzVgweGQi27Tf5hR9ospPli8hLxTr2N
         tbQw==
X-Forwarded-Encrypted: i=1; AL+hErEvynGKFgBiOTMHbKZ0wqt9JzuXUU8f6I8Z9r19jq05/dTj8Xf7p3gvy0vrDvCm/we1cBrccrpS1oip8kETIp9rljQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAzgAyMCbGZE4NdqTq1eL4QwlskWN7zfnlzbymT5xCiCebZTEl
	a2074Ft//hF+7hhkl1i4infbZMYskehVhRltDsv4JNKFLYI/KoFog096dN48qVZXhI86hT+G+BN
	sOvCwEx1qcbVxW/uIyHpFEYRjWXlB7s4gTaPJ4WiaZs6xJGynqKYUupEP3FJk5LF29U7UHTWlFQ
	==
X-Gm-Gg: AZFdTZfUs5nnwwRRrc/qZapJXzhrs/h56u3f9huSz3mghc22md0mu9DWV9urthiAwdM
	5UfM2+aqm6FYMyOngwexuDnnNCQ1fTHtdMKbmWwOiMiPtg0eZxcmh8GrudnrucpjlkZhLdkP0Pu
	qzI76sz0xz+faua9C7EIR76ctZ+QprgXnSxhiqZYhVfqe8Y72mN62OUDcl7sY1ZD9a14bw0X9pI
	17MlsY6KPkI3Q8ZxVofEmvWsiS27yNpgR9bOUh1MY9CUBHwrxce45i7TSqKuRqe+0Kel7ij0UVb
	okuTgTTrIOQCLFmJ4nHS082IrZYfmNQQYxYUFdSNnRoKty0p1wm/kbGPBGhb7n5UHnh8ffyAPFa
	yHo8zkTH4SO/OfUgGAavexrUYDIvUtaXGrkTE3SSSoXBtDDmfPk5gndn9lgTcm6T6D0BB8ex8cq
	VewQ==
X-Received: by 2002:adf:e011:0:10b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4d1e909ad1bmr14335135f8f.27.1796642862500;
        Mon, 07 Dec 2026 03:27:42 -0800 (PST)
X-Received: by 2002:adf:e011:0:10b0:4b7:6d41:f12d with SMTP id ffacd0b85a97d-4d1e909ad1bmr14335103f8f.27.1796642862096;
        Mon, 07 Dec 2026 03:27:42 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm22663298f8f.55.2026.12.07.03.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:27:41 -0800 (PST)
Message-ID: <2ba80e37f3e5c025e5c0fb61a1a8d59c2859e741.camel@redhat.com>
Subject: Re: [PATCH] rv: Normalize opid IRQ state to a boolean
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, Karl Mehltretter
 <kmehltretter@gmail.com>,  Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 12:27:40 +0100
In-Reply-To: <87zeuixj7t.fsf@yellow.woof>
References: <20261020035158.90190-1-kmehltretter@gmail.com>
	 <87zeuixj7t.fsf@yellow.woof>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: G6YdbQnFXxpYT33eeT673Vzr0-9HGaNQ4cBewZ5W7UQ_1796642862
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2026-12-06 at 21:11 +0100, Nam Cao wrote:
> Karl Mehltretter <kmehltretter@gmail.com> writes:
> > The opid hybrid-automaton guards compare irq_off with 1. However,
> > irqs_disabled() only guarantees zero or nonzero. On 32-bit Arm,
> > arch_irqs_disabled_flags() returns the CPSR I bit, 0x80. Consequently,
> > valid events with interrupts disabled fail the guard and spuriously
> > trigger the reactor.
> >=20
> > Normalize the value before returning it. Add a KUnit regression test
> > that handles a need-resched event with local interrupts disabled.
> > Without the normalization, the test triggers a reaction on Arm.
>=20
> This patch looks fine. But I wonder if instead we should change
> irqs_disabled()'s return type to bool. Its name clearly hints a boolean
> return type.

Mmh, that would make sense, I quickly checked all users and they seem to ex=
pect
a boolean, besides a few printing the value (e.g. __cant_migrate() ).

Now however, I'm not sure if everyone would be happy about this. It's
essentially a change in behaviour.
Previous users may expect to see some extended flag (e.g. 0x80) while debug=
ging
and would simply find 1.

The opid monitor was simply the only one expecting true to be 1, so essenti=
ally
this patch isn't doing anything wrong, though it would be superfluous if
(everybody agreed that) irqs_disabled() was boolean.

I think I would still send this patch in the next pull request, probably in=
 the
next couple of days after a few public holidays.

Do you believe this should be dropped for now until there's a clear Ack/Nac=
k to
your change to bool?

Thanks,
Gabriele

>=20
> diff --git a/arch/arc/include/asm/irqflags-arcv2.h
> b/arch/arc/include/asm/irqflags-arcv2.h
> index 30aea562f8aa..74fb1069f747 100644
> --- a/arch/arc/include/asm/irqflags-arcv2.h
> +++ b/arch/arc/include/asm/irqflags-arcv2.h
> @@ -119,12 +119,12 @@ static inline long arch_local_save_flags(void)
> =C2=A0/*
> =C2=A0 * Query IRQ state
> =C2=A0 */
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & CLRI_STATUS_IE_MASK);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/arc/include/asm/irqflags-compact.h
> b/arch/arc/include/asm/irqflags-compact.h
> index 85c2f6bcde0c..72ec9ab891e2 100644
> --- a/arch/arc/include/asm/irqflags-compact.h
> +++ b/arch/arc/include/asm/irqflags-compact.h
> @@ -146,7 +146,7 @@ static inline long arch_local_save_flags(void)
> =C2=A0/*
> =C2=A0 * Query IRQ state
> =C2=A0 */
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & (STATUS_E1_MASK
> =C2=A0#ifdef CONFIG_ARC_COMPACT_IRQ_LEVELS
> @@ -155,7 +155,7 @@ static inline int arch_irqs_disabled_flags(unsigned l=
ong
> flags)
> =C2=A0=09=09));
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/arm/include/asm/irqflags.h b/arch/arm/include/asm/irqfl=
ags.h
> index aeec7f24eb75..21de8f1af50b 100644
> --- a/arch/arm/include/asm/irqflags.h
> +++ b/arch/arm/include/asm/irqflags.h
> @@ -176,7 +176,7 @@ static inline void arch_local_irq_restore(unsigned lo=
ng
> flags)
> =C2=A0}
> =C2=A0
> =C2=A0#define arch_irqs_disabled_flags arch_irqs_disabled_flags
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return flags & IRQMASK_I_BIT;
> =C2=A0}
> diff --git a/arch/csky/include/asm/irqflags.h
> b/arch/csky/include/asm/irqflags.h
> index 9e3a569a55d6..01a14ec929de 100644
> --- a/arch/csky/include/asm/irqflags.h
> +++ b/arch/csky/include/asm/irqflags.h
> @@ -38,7 +38,7 @@ static inline void arch_local_irq_restore(unsigned long
> flags)
> =C2=A0}
> =C2=A0#define arch_local_irq_restore arch_local_irq_restore
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & (1<<6));
> =C2=A0}
> diff --git a/arch/loongarch/include/asm/irqflags.h
> b/arch/loongarch/include/asm/irqflags.h
> index 620163628a7f..1da9b571d825 100644
> --- a/arch/loongarch/include/asm/irqflags.h
> +++ b/arch/loongarch/include/asm/irqflags.h
> @@ -70,12 +70,12 @@ static inline unsigned long arch_local_save_flags(voi=
d)
> =C2=A0=09return flags;
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & CSR_CRMD_IE);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/mips/include/asm/irqflags.h
> b/arch/mips/include/asm/irqflags.h
> index 70e5b05fd88b..4586aa0a4ad1 100644
> --- a/arch/mips/include/asm/irqflags.h
> +++ b/arch/mips/include/asm/irqflags.h
> @@ -132,12 +132,12 @@ static inline unsigned long arch_local_save_flags(v=
oid)
> =C2=A0}
> =C2=A0
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & 1);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/nios2/include/asm/irqflags.h
> b/arch/nios2/include/asm/irqflags.h
> index 25acf27862f9..bdfa2a32457d 100644
> --- a/arch/nios2/include/asm/irqflags.h
> +++ b/arch/nios2/include/asm/irqflags.h
> @@ -37,12 +37,12 @@ static inline void arch_local_irq_enable(void)
> =C2=A0=09arch_local_irq_restore(flags | STATUS_PIE);
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return (flags & STATUS_PIE) =3D=3D 0;
> =C2=A0}
> =C2=A0
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/riscv/include/asm/irqflags.h
> b/arch/riscv/include/asm/irqflags.h
> index 6fd8cbfcfcc7..c756836032c3 100644
> --- a/arch/riscv/include/asm/irqflags.h
> +++ b/arch/riscv/include/asm/irqflags.h
> @@ -34,13 +34,13 @@ static inline unsigned long arch_local_irq_save(void)
> =C2=A0}
> =C2=A0
> =C2=A0/* test flags */
> -static inline int arch_irqs_disabled_flags(unsigned long flags)
> +static inline bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return !(flags & SR_IE);
> =C2=A0}
> =C2=A0
> =C2=A0/* test hardware interrupt enable bit */
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/sparc/include/asm/irqflags_64.h
> b/arch/sparc/include/asm/irqflags_64.h
> index 0071566c2c22..bb58287367f0 100644
> --- a/arch/sparc/include/asm/irqflags_64.h
> +++ b/arch/sparc/include/asm/irqflags_64.h
> @@ -57,12 +57,12 @@ static inline notrace void arch_local_irq_enable(void=
)
> =C2=A0=09);
> =C2=A0}
> =C2=A0
> -static inline notrace int arch_irqs_disabled_flags(unsigned long flags)
> +static inline notrace bool arch_irqs_disabled_flags(unsigned long flags)
> =C2=A0{
> =C2=A0=09return (flags > 0);
> =C2=A0}
> =C2=A0
> -static inline notrace int arch_irqs_disabled(void)
> +static inline notrace bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}
> diff --git a/arch/x86/include/asm/irqflags.h b/arch/x86/include/asm/irqfl=
ags.h
> index 6f25de05ed58..764b76d1fa4f 100644
> --- a/arch/x86/include/asm/irqflags.h
> +++ b/arch/x86/include/asm/irqflags.h
> @@ -141,12 +141,12 @@ static __always_inline unsigned long
> arch_local_irq_save(void)
> =C2=A0#endif /* CONFIG_PARAVIRT_XXL */
> =C2=A0
> =C2=A0#ifndef __ASSEMBLER__
> -static __always_inline int arch_irqs_disabled_flags(unsigned long flags)
> +static __always_inline bool arch_irqs_disabled_flags(unsigned long flags=
)
> =C2=A0{
> =C2=A0=09return !(flags & X86_EFLAGS_IF);
> =C2=A0}
> =C2=A0
> -static __always_inline int arch_irqs_disabled(void)
> +static __always_inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09unsigned long flags =3D arch_local_save_flags();
> =C2=A0
> diff --git a/include/asm-generic/irqflags.h b/include/asm-generic/irqflag=
s.h
> index 19ccbf483a24..1c25222b173c 100644
> --- a/include/asm-generic/irqflags.h
> +++ b/include/asm-generic/irqflags.h
> @@ -58,7 +58,7 @@ static inline void arch_local_irq_disable(void)
> =C2=A0
> =C2=A0/* test hardware interrupt enable bit */
> =C2=A0#ifndef arch_irqs_disabled
> -static inline int arch_irqs_disabled(void)
> +static inline bool arch_irqs_disabled(void)
> =C2=A0{
> =C2=A0=09return arch_irqs_disabled_flags(arch_local_save_flags());
> =C2=A0}

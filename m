Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052329;
	b=TCjM1WlMQIEX+spQpYN5VBhc54YKlyKZJdloDUfjpEGouvCSylkbIIKWZsaheHsqtKEN
	 uGxtWPtzJ1/k8/Zyucjt+kPhpyuWYEFSuG4xbS16/h1soEHfW+baH/b1Rc0Axu7fQuZSz
	 d5rJfK6ISBaIw+PCfE5v+pmkQBJVizyid6dRnObAnPNHye711cww+0oovjuuzweyWwhiE
	 yzZKwEZUAZgebhrrA0+PKSwq8NsC+3NMC513gTRIg6xhwa8vIuAYC4HGKwhpctRZyXe61
	 NTWyOYuMGz7qGPTLuIGMPaz1laVHz8adZ4dOpfyomJtkffIal78mRmAPWAP8YxXc3nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052329;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=OksL5O1AJAmxbyDT6+eMMwiH7Zig6hEnz7TFuGJiEaI=;
	b=oz5Y/2k5qNOHxUaRV5g0+829TkDKz4WJx7HaXPnWryhNCQIIhnf3Ua6A+Ytz8dc+gtRk
	 px6aSsJvBEfMWGoKcc+FQ+snFm3iBsdy+LuCqy0g+uIVLRUC787haPSNoSC3+sF4UFEuV
	 Pv3Fyy9isV8y320ppNObDza43NFeTyYNCJkgAoUXrtcUdpX1KSw4x+UOzXF6EVOHmIO2x
	 O8/Yf0SsPTaAsOc21UdHM1lUwRljR4wq41R4bdvYaRsAOPDZXKn2qThrkvcdBEMdLDFa6
	 x+smnXmL45IcM+hlbUIaYYoJi0qxRL93h3YYGEciCmBd1jvtWJU9VO+47OoAX5CUqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FU3nlO3C;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED52606A336
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED52606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FU3nlO3C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796052327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=OksL5O1AJAmxbyDT6+eMMwiH7Zig6hEnz7TFuGJiEaI=;
	b=FU3nlO3CUAnT6hZmjtvpmpCRlU0gx6rZwa9S5u5RLirLMhnUj5o5Z0qLmtzXsSCJ+Y44UA
	CvvQglnN8iC4RY1v+UBD+3oj2+T2QsBGOrtGi5TtaTvSqmaV3Ip08CjClupa5C1yhOH+VA
	S755V226BPZQgoYTTMaG1ZDqPnOZIWg=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-440-zBA3QRR_M7qI-xkwHdcJcw-1; Mon, 30 Nov 2026 15:25:22 +0000
X-MC-Unique: zBA3QRR_M7qI-xkwHdcJcw-1
X-Mimecast-MFC-AGG-ID: zBA3QRR_M7qI-xkwHdcJcw_1796052322
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso5994614f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:25:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052321; x=1796657121;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OksL5O1AJAmxbyDT6+eMMwiH7Zig6hEnz7TFuGJiEaI=;
        b=f9buHdlB5lTGfwbvUVGoYi2m3D135KHkgCiy5E/80XeES4Wlq/qPrte1OgWDUqlANc
         132Nq6E69/Oj1PxBtq1e0o+BORzi+9shyyOKtDNyLpl20JCGW68Tsoqzh6RCYjG6/45a
         sM6T8kgXtrF/7/Tg+mM/xzk1St4CxYr+WbF21rzV1hCbJo6Vyp+MviK69kmnXG6vCPnT
         AxnE6QjnXefjbCd3WbI4wkCAN0Xf7JHsTD7KcTsRzK+BAKDWWR35KwtL9M43BiXIibi4
         gwPCJm3Trddb8/pbPRxw8tZxbOiyUDw2xTqRJYZgpPPkmYwnB7Dcp5+qlMs5iLs4YgGf
         DILw==
X-Forwarded-Encrypted: i=1; AL+hErEJNt09Roz/3NJNKf09oipsM0BXT2Je9UmbnnaiGkmC3Nt5LjdDDk+iPQqZrw6cRWgIQcNcZxATalEY4WP8T/dQKHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vecNhPVMh6Z5pYzM36b+u4NktHl0pCvjDINKhF6Uex2s6ZCRR
	4tP011cuo0wZMcQTx1Mn1hdkSytKhGC1s8PZFmD/qwsX2pbd+54Q3eFhn0VWwVIiv1WEWvwOFdQ
	LzINE+NlsQb6pIRO405S0am4ecqH1pj/+E2ZiM7Qz04tgnQyz/ThblEQYAboGypzkHuyUq6kiVg
	==
X-Gm-Gg: AZFdTZeqwJ0rfiJrNLuYh2ep+lr4nvdj4vMKEGzfkGWHxyXSCAj6paaJNzIv9tJailA
	CdAygGoDNpAGO6ecLu1IsV7bw//cjHoAQHDPrKsq7UMEfDIMZUMXrxD1ph8pRvyXKlGyc3DAZUI
	CamHEphVfgjwSgHeQViufM8ONNjAmJA/LIUPAgAji/Z+AyVDxgzMRd3UA9A3Ge1EVglsz0B32nb
	hA+hvj6vko1zDS9rD/ZIO1e+rhBOsy+k8wvv8/02/pw0ebJH23uPViBkBsNqyHRTvzFfYLpNK0y
	iykfJwm/2jQFSLXpWmO0xQ6OqQKG4ZNdng7+QmSPGPlthLn6AIE4IPoqmb0gLOS3+djSLWMXtpH
	SyxyABChVuR/bQ/4dDmmfLZtPNXiKutttbDPTZJjECZUrji/UD2K/m5amtj8BjpZitr+6i1hmyI
	iqsQ==
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr49255097f8f.18.1796052321668;
        Mon, 30 Nov 2026 07:25:21 -0800 (PST)
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr49255060f8f.18.1796052321232;
        Mon, 30 Nov 2026 07:25:21 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm64603890f8f.4.2026.11.30.07.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:20 -0800 (PST)
Message-ID: <02eb54b404e381c19e28f09f977e6c70a4935944.camel@redhat.com>
Subject: Re: [PATCH] rv: sts, nrp: Fix UP build with CONFIG_X86_LOCAL_APIC
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 16:25:18 +0100
In-Reply-To: <20261128200157.6496-1-kmehltretter@gmail.com>
References: <20261128200157.6496-1-kmehltretter@gmail.com>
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
X-Mimecast-MFC-PROC-ID: eLOqQ7apqOFepOWjy2mXNNOFO330BAfhSvAaR_pCeRw_1796052322
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 2026-11-28 at 21:01 +0100, Karl Mehltretter wrote:
> Building sts.c or nrp.c on x86 with CONFIG_SMP=3Dn and
> CONFIG_X86_LOCAL_APIC=3Dy fails:
>=20
> =C2=A0 include/rv/instrumentation.h:18:17: error: implicit declaration of=
 function
> 'check_trace_callback_type_reschedule_entry'
> =C2=A0 include/rv/instrumentation.h:19:27: error: implicit declaration of=
 function
> 'register_trace_reschedule_entry'
>=20
> arch/x86/include/asm/trace/irq_vectors.h only declares reschedule_entry,
> call_function_entry, and call_function_single_entry when CONFIG_SMP is
> enabled (and irq_work_entry when CONFIG_IRQ_WORK is enabled), so
> if (IS_ENABLED(...)) still references undeclared helpers when disabled.
>=20
> Guard these probes with preprocessor conditionals in attach_vector_irq()
> and detach_vector_irq() to match the header.
>=20
> Fixes: d0096c2f9cfc ("rv: Replace tss and sncid monitors with more comple=
te
> sts")
> Fixes: e8440a88e56b ("rv: Add nrp and sssw per-task monitors")
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> ---

Makes sense, thanks.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

> =C2=A0kernel/trace/rv/monitors/nrp/nrp.c | 30 ++++++++++++++++-----------=
---
> =C2=A0kernel/trace/rv/monitors/sts/sts.c | 30 ++++++++++++++++-----------=
---
> =C2=A02 files changed, 32 insertions(+), 28 deletions(-)
>=20
> diff --git a/kernel/trace/rv/monitors/nrp/nrp.c
> b/kernel/trace/rv/monitors/nrp/nrp.c
> index 4b5646a..48a268b 100644
> --- a/kernel/trace/rv/monitors/nrp/nrp.c
> +++ b/kernel/trace/rv/monitors/nrp/nrp.c
> @@ -29,25 +29,27 @@ static void handle_vector_irq_entry(void *data, int
> vector)
> =C2=A0static void attach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_attach_trace_probe("nrp", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_attach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_attach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_attach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_attach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0static void detach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_detach_trace_probe("nrp", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_detach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_detach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_detach_trace_probe("nrp", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_detach_trace_probe("nrp", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("nrp", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("nrp", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0#else
> diff --git a/kernel/trace/rv/monitors/sts/sts.c
> b/kernel/trace/rv/monitors/sts/sts.c
> index 2a044cf..b5ff582 100644
> --- a/kernel/trace/rv/monitors/sts/sts.c
> +++ b/kernel/trace/rv/monitors/sts/sts.c
> @@ -30,25 +30,27 @@ static void handle_vector_irq_entry(void *data, int
> vector)
> =C2=A0static void attach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_attach_trace_probe("sts", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_attach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_attach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_attach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_attach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_attach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_attach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0static void detach_vector_irq(void)
> =C2=A0{
> =C2=A0=09rv_detach_trace_probe("sts", local_timer_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_IRQ_WORK))
> -=09=09rv_detach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> -=09if (IS_ENABLED(CONFIG_SMP)) {
> -=09=09rv_detach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> -=09=09rv_detach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> -=09}
> +#ifdef CONFIG_IRQ_WORK
> +=09rv_detach_trace_probe("sts", irq_work_entry,
> handle_vector_irq_entry);
> +#endif
> +#ifdef CONFIG_SMP
> +=09rv_detach_trace_probe("sts", reschedule_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("sts", call_function_entry,
> handle_vector_irq_entry);
> +=09rv_detach_trace_probe("sts", call_function_single_entry,
> handle_vector_irq_entry);
> +#endif
> =C2=A0}
> =C2=A0
> =C2=A0#else

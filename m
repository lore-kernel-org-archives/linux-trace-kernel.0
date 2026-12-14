Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260602;
	b=w0eLewN07/pDdAswxEuv08/pqZDWoB3Zzky30DGTE4Jhbvp2tWmp8PkK6VzhNO27zTaR
	 4p1JdJXVnAhwU8Zdv3r0aB8eufd/q47wU8Q3eLoppYke1vwHPvTVLm8eRQwRh5GxyUXWM
	 7YfDPxMXEbFQzI35KC0je+MxqJkiIXWYQqSLOJgGvglw0qUwBwhcEc8yonKVZVqn862Ie
	 pyAqJJKG7jOhn9U2/o2NXQimLZawKxl8h77YfDwn+HXD2zpceDU+VBK8KSPB1px5c6ZGk
	 SUKsJHiBa6n+FqD9LQ2h7qjDzdiVed3ArelqIxad1YuM8UCCB8JWIt/pRHOj8FRusTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260602;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:User-Agent:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=uBqj3RuhyTLSzd0miN2U3oetLcxoxvnq2jiVlYf5lDY=;
	b=tPjo1jn5oBcMvBAI+AGRYkB+VY15QkGKfbrrpmmPtH412Pj2yMtsr2mtBpy2UYeTAiUI
	 T4cULmLzvZgNvQStwSz0tDncAWOIB/wEaQ+Rfb7tQ7s0pJ7XftSNG2Ju5Z4BQxOUVWe3P
	 1bp/k+L5ygV+0bk5kJmInhpCvKg6ODjr4LIWWBmAhf4R8iMIl6i+wUSw1NGwafIywrbhK
	 ihpNaveZZvL45K0d6MSnZVZRQKeinzdtyIDTdL3b8OoEwd6Kza6/mlptYECDgmqilgqeo
	 uFb0rNDoAoMByAzzeYfZ80wg9jFmsuo06JCwetvAl4va0hf7pPJe54yTdJVwZcHNlWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cd0DjBHp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C7A606A329
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55C7A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cd0DjBHp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797260601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uBqj3RuhyTLSzd0miN2U3oetLcxoxvnq2jiVlYf5lDY=;
	b=cd0DjBHpJdpe8CIhia6LQsPDGW2zk7rlcIBEoTXDvBSLx8qYAPm3Q7xos7SCj44aNImnHe
	T8F9PbIfFoVpHlqJn4ob64ALEz+9jnDYHVc8h/G2ZYGbSATR0rkjjjDDY2NipaBaga5lZO
	eyzqxWiLMKo2bLfx1HZ0kHhkk3Kp+nY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-GDYFJt9yPuq_nvX52_K-mw-1; Mon, 14 Dec 2026 15:03:19 +0000
X-MC-Unique: GDYFJt9yPuq_nvX52_K-mw-1
X-Mimecast-MFC-AGG-ID: GDYFJt9yPuq_nvX52_K-mw_1797260598
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso12039095e9.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:03:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260598; x=1797865398;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uBqj3RuhyTLSzd0miN2U3oetLcxoxvnq2jiVlYf5lDY=;
        b=yYeyIdeiGU+c1ktWnGqFA3x9fGo7y98O0b6QjsHZp5zdrmNyaWfz1VJ+CyOzRnPXWd
         TjlU17ngwGQVbVNRET5zi5vnfbBR3xFVFDBUE7O8Q5rKmmay7AtTdkW9/cELfUv8Vlrb
         u2M6O2zmrlZow/T2FdgxzdzMBLHLUcFEGLqCbwoW7kz90+9mdZU1+Hb1wAWnoVxLFkoY
         1c0WlBpOSWrWigd/8d22r6EDT2Pmin/gl884Ce8SvFLlr8Q2McrLDFOrSw015roOOKpG
         vvH3oroPM0hpbEq+vWr4Kwe36UDhIpDm1hSvpJfv2+gIgIPkfjvE+8A6ADncJyU1t9zJ
         bQUQ==
X-Gm-Message-State: APuU4Z8jG4d/OdbmRwAM6YaVG7Qep43wwmNXsW8kHhxp/VA05Qz5fYaa
	ppqQ1+kxPOLCZmBkthaO1mOCMtsOj47hBzvRw8ZbfNJvQ9NX5vUo3XRmd/ltEuKbkNIUz8ACRMu
	sUvNrUrnxCMIz3MAmW91kCG2SeB3oz0Vfio+8f8KnC+zw5hAIBUZqqM1roSxItITG+87QnndZXA
	==
X-Gm-Gg: AZFdTZds8P6IQFsVa7ki/KXnJfGSecrSRqDkVZTCgWnQbCVjNmOmItGhChq5GKnnBUE
	FGWUF6wUUV6YgGhJz0xsqWBP7uh9AtF/YOMjNjhFi6BOH9jhYd4KuFBVkz7og7SsFP3Qc+Nh3Yf
	njQ7fBAX09jOji+oHjOBVZdSYuF4FxA51cOpSy8x3LKbAu3BlNlKEjlHKuWdsjV6ZbU84YuiQ+k
	SL6npnFOrsufIZrj2cP0uNXdmRaWdFpZD4iXsbv0Zl+/dgG/RRIArfSTapbv97t+MM8I3eumey0
	EKwTEZZTXE/3mIwfO8FOqKFQ+FhGyOlWGbyyHyoVohebkUZgL24tzXWdExC1rg1P/RAdwvkB7D8
	aME7xjzUmzzQ2syidhwht5Jq+HRyN2EFk4Oai+iSbrlg8dkqn0D6HDTmOKStepqJJXvOZE8fuJy
	Qz
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr117201675e9.22.1797260598091;
        Mon, 14 Dec 2026 07:03:18 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bc368a4f9fmr117201245e9.22.1797260597682;
        Mon, 14 Dec 2026 07:03:17 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm5938395e9.15.2026.12.14.07.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:03:17 -0800 (PST)
Message-ID: <89bf05723f0b0f61e83523e91c3f106a9b274be9.camel@redhat.com>
Subject: Re: [PATCH v2 4/6] Documentation/rv: Document the enable and
 reactor states
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wei Li <liwei1412@hotmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Jonathan Corbet
	 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	liwei391@huawei.com
Date: Mon, 14 Dec 2026 16:03:15 +0100
In-Reply-To: <CY8PR19MB7009066D2F393B3646619C4DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB7009066D2F393B3646619C4DB7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
X-Mimecast-MFC-PROC-ID: dP8GK7r17yboN1VwH5rVvuijpCDOKCNWz-NQdOQN-oo_1797260598
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-14 at 10:49 +0800, Wei Li wrote:
>=20
> =C2=A0**monitors/MONITOR/reactors**
> =C2=A0
> =C2=A0- List available reactors, with the select reaction for the given *=
MONITOR*
> =C2=A0=C2=A0 inside "[]". The default one is the nop (no operation) react=
or.
> +- For a container, every reactor used by its nested monitors is inside "=
[]".

Looks good, but I would make it very clear by adding something like "Each n=
ested
monitor has still only one monitor selected".
Or "every reactor selected by at least one nested monitor is inside []".

Thanks,
Gabriele

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936587;
	b=3xNpJv3Vl/AerGGrFm6XMn+cEk14DTNGZvkIgqmk6oocy9/uzLzq3Ud3oJ0lzM9xe1e3
	 zEchaW5Zt1QGLJZRQf4W5TUDG7TRGSvMiV14dFbZPelyMsh6wHTSxM0qDSziipaEuFomO
	 1LBGIVlrVWyoMWqMqXnCiV/5e0commZ4OWWtPOMaUkm/pz4FAQ7kjw7VeR3bsVkRgJdgs
	 j9z04XdDBnrsYzyDslFVuM7a1H50jgA6ocggnFFbzOhArDBPUtO5qECCY8rUvzJ75+55V
	 46XUBOH2pnqFi/tm+a3XarQsxyqTlMngxZ4E/Gx6pc+MoouCfBE7dlNynDfNYA21HFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936587;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
	b=vLKCO4QJWRzTKocpffpRheerHR/MplkP5uzoJ+9ehkZ+TYXi7FTX2Q7+U77cGDEz0EyO
	 qX/wnkbOi/ux5PtWl4LHnVQyN2mEN4IbRsuem+Brl+B1yeyQV6J/HFSpMSMYBaQUFlvdn
	 c8q1khlfEyfHuSbuMkSCLf53d1hWuZ3Lt45ZBg6E7dW4WaU7KPtFWAnL69MQrHyrMjby/
	 LdRKMRUsSMywhfASZyt9UhZ4t/9L6fM4GYmoI69KlVWz4kE2bN1Shsbnkywxe6/rQL323
	 lk6NOczLR/o70KagtT9wIFdq5PFLlSzLHxRELfXhsy8z8A9MxyFNHUgukvhuvXzOnkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PusKD9Vf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C478606A337
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C478606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PusKD9Vf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797936585;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
	b=PusKD9VfnJnBrOO4s/YEHjOB8JjTeuMntOzHolAFKyyb962F0t/kzQ+bV1fFtbOpVsVZfH
	VUvjYgdge40O6+N+mSD+YMwf1tYk2YcGo3GUXGYBqSLpxkQNhQVSCmtR6/bs1q2kujITch
	LW6mwUBrB+zgaT8q2GH5IIQ6l/3/d8U=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-346-VD2fOqrwOLGcr2ifD_foig-1; Tue, 22 Dec 2026 10:49:43 +0000
X-MC-Unique: VD2fOqrwOLGcr2ifD_foig-1
X-Mimecast-MFC-AGG-ID: VD2fOqrwOLGcr2ifD_foig_1797936582
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso5185915e9.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:49:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936582; x=1798541382;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Vf/Fjy1NmEA0AFCwd9iUwcjSvG2x79uKRHc+cjsUM8=;
        b=THJZn59BWAUfe7/X2ChDnmratFuz3pilF6pg+A8df07GtulHMXYlr+lW6E7KcDhPRK
         i2ZEBlFVD9swfjnkKSDB+XQgk6gCdtgJmkZumWxRk6E29QL8rDIPiEctyfqCx/aUkANX
         Ovw9oJ8JJ0BYvmEY/hmXGmK7q8vjgOMaGmXVMLxbHIwr6rkf3hI0z3MGKIi/oAw5t2d8
         S/pEB2pAmwCHvBc5cYt1zpclKWX0aZZAR8Qk8ETP02SkipS8HeyzuG9dDqI3QwmaoRVL
         dupoVjCC0nFWs5j9IGvEE4tFJRbJ4hpfiaROdpAYAI+gYx1oKPvtPgF29YzYOn3YF/Tq
         V+2Q==
X-Forwarded-Encrypted: i=1; AL+hErFB4wddkVmKN9T12pJoBhZnEz67Ss8ZdXDiNKUsw8u2zxq0lkfcHRDiMvINR6B3XEjhUdcw9eqaX1Y2B6EI+mSmQVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeMqqHKnLTZr4MRDuRP9SYJSpTfJEXfBLujCryxw+eXjwFZmw+
	KbyS2tfzz9qlfogBmjWR/paPEXRVCITzIGSNJgdrPN1lSBjiafQrzVnqwr+8Aes/pfP92lr5CTj
	9kLrrmId5mc1pccqNqI4SOyrJDz0QfZi6k1st6XpkKuaYAT5RGao8tos48pMuTYH2OyY59DfPrQ
	==
X-Gm-Gg: AZFdTZejcEm9VQ0fFGPRmtBTBYAsre7rieGK+pgr1SkXEa90xaJ65vkCYYMg88lziKk
	zMgxo0WjQC7gtYB18bFFNXYbO5aKWuTchGLDIyC7lOeHbmgeJUBQLz1oEVb3vBnd6zmLPLXolJo
	uqIfVE18hSPvgwYqYGHjuRj29f6a7MI9ZQOeiayZwnLdmLqWPddtAUHlvhbVefO2ZzcodBn2d+1
	xo+2GnT5h6uqKAOZOtcTV36QnAIwPuHiy3MNnDH6jBnoUpWAcxCaqEX5IuazmNz91wkF+iZAmya
	YAOfAc54hIxlkugd2WpukbWjYio1whdXhasbsGvdSEaF1+U6TPhxdXyKq5hWM+4O9v69Q7ZuK7N
	Hp6ctrFHVeQvh4hR7Oecs8hCxtCbEOMLBiS8n6UMQvx60cSbIrc6Imlf1ug==
X-Received: by 2002:a05:600d:82e4:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdcf8e39a2mr28332995e9.27.1797936582431;
        Tue, 22 Dec 2026 02:49:42 -0800 (PST)
X-Received: by 2002:a05:600d:82e4:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bdcf8e39a2mr28332735e9.27.1797936582088;
        Tue, 22 Dec 2026 02:49:42 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm68268185e9.3.2026.12.22.02.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:49:41 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: kmehltretter@gmail.com
Cc: rostedt@goodmis.org, corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com, namcao@linutronix.de, peterz@infradead.org, mingo@redhat.com, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
Message-ID: <hylki-gnLLLP5DI3g6wBuLdy@redhat.com>
In-Reply-To: <ayXSX2_rWiK_St1p@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
 <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
 <ayXSX2_rWiK_St1p@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:49:40 +0000
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: N2Zu12ALumsyYRw1eiKrnDXf3AZN3HXSOZnyo9mtiKk_1797936582
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Karl,

On 19 Dec 2026 at 01:47, Karl Mehltretter wrote:

...
> So I would keep the v1 condition. The p =3D=3D current path in
> try_to_wake_up() skips pi_lock on purpose since aacedf26fb76
> ("sched/core: Optimize try_to_wake_up() for local wakeups") and only
> needs preemption disabled.
>
> If you prefer to keep the stricter check on non-RT, p =3D=3D current &&
> (in_serving_softirq() || IS_ENABLED(CONFIG_PREEMPT_RT)) also works. It
> passes KUnit on non-RT, threadirqs and PREEMPT_RT, the SCTP test and=20
> the
> timer reproducer. It describes where such wakeups happen today rather
> than what try_to_wake_up() requires, though.
>
> Would you prefer that?

Alright, thanks for the analysis. Thinking about it, the condition p =3D=3D=
=20
current
is already tight, such local wakeup means the sleeping sequence didn't
even schedule, so in fact, there was no sleep at all.

Let's not complicate things and keep it like your V1.
The in_serving_softirq() isn't even a structural requirements, things=20
might as
well change in the future and make the model obsolete with no gain.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

Thanks,
Gabriele

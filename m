Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238759;
	b=1O7/ZUHoam3XLLpFZxrva/qN4gQsCxCWV3TnC7HBDdfqT+Q6VXsUim27U5s1Mm9NU9xL
	 bB6yoCeyxsmYa0rStqC8hnCf4UYKyaygbz5rkc6g/eCEyuzHVzAp4bTzQXVPCngE7rliu
	 so9qHZDLEO0Bnn/4rBMoEpNNp0jnHkfd8B45gVpG7Xt6VrHqmZGlw8VZdcftX8eY9TJ7n
	 X/9DZbz36GVK1gKLB0/fuhpzhPWJzKVcu7VigcwWiLS7M7feL1tbCfRJQGAiwHY/URzQ2
	 Kh+kJLSnYlY7uKS43BxO6I92KT+VY1RqeMC9HzLKOYVLulzBOiAsQBWQoxdPWFf93KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238759;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
	b=R9rAvWAwVr4gK3wBzHFdrCZ7t7xj614CFF9P+drxH6n9Btcut842+MbTFieIzY+FBaV5
	 16rDmIF9mZN8/IquSrgSqgEi4ER7hmijyCXka2wxD+B8/NcwZv0b4e6EZZ6V34k3cp2Zi
	 das9UrFK3kQ480XanVJjvW7lREIZ4hPosBCvGxwUE3WNIXgVcdutqRpYOGk/M0pnEN00x
	 QFbIqRq4+H0LlyviLuFGCUSDbCnmpfe5qYchtYwCEqQMmHg4WmmhbKZGbNlFlXDt9hIrN
	 cU/CSEksJIpCXAl1W60msJIIFVrwY3SfstX7v1Z+Mn8KJqX9GUbAdvvfVsQbW+7NUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QRczD0VY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5CE606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QRczD0VY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238757;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
	b=QRczD0VYP1VTWXTyUva2wa/2esFgmTUT5vDaLRP8L+3ci4VERRVIBIdvcCsXUhElIb+VlW
	7hmy5PhFbypUznOQSG72uTDQ2igPvTmvqXtleWoWrhqWXo0RI/qxT4VJZ1cRNdjON8HuHr
	JoL6peCsuF6yxxmWjsygAB72uYoxVfk=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-56-i9HJH1HsN6aMmQl3D67n9w-1; Mon, 14 Dec 2026 08:59:13 +0000
X-MC-Unique: i9HJH1HsN6aMmQl3D67n9w-1
X-Mimecast-MFC-AGG-ID: i9HJH1HsN6aMmQl3D67n9w_1797238752
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-492b5408dedso1627279f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:59:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238752; x=1797843552;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
        b=tOfpijIzQ9mJWavwtkqNpIJcR0FRn9b9EWkEQp1Fnd1qOXiJ1q5UdF/L/Sek4E7U/u
         2l5yOPqKdj7uhBgkpDANp8olKvdwmXvBHu7NoPhgY+4p9WGL/aFTEn0/osJYpEI+nIOM
         gap1jkmkZu6/LMwikWagQZF0AgDozu/5mw6OLomXx8uGFups+iUrSo4EIIVPCBvpB/+C
         0mBbVLNw3mSoZYckuhfgtSH8xMrO7DLt8cBTP2kRq4OmKOIPFuaDyOpS7IlcHJYlGOyI
         H6cIQbr0o5MHH4tUwEmSaBba2SfD+hksuz8VTwYX9OF7o2YGSuiguUF59xoVz+fuVN9w
         AkVQ==
X-Forwarded-Encrypted: i=1; AL+hErGLjDgGNH9Tuth0zIC+z7nCGjWSRGSNSWkpC5YdbJ7dixcc1V8BSaieR6LbyxUxgOyHZI7PZP+P6THvlcFzllFy1ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa7ch0YeqZDn1N9/Rvmx2PUjR0SSv02BtsmD8F0uzVieh4riFf
	nCVGALzH81CkqiKqJM/UO+rhN/NOo/eyTR6yP7UwsPhnnCJTl4kfKfZQYzj1qNfViDbY/C/KjWB
	PehcLOo+uii6nZ74eDpLgxlRTjl2lArYEukTG60Jl+YtKVbFTCtz+1q3XTt8PTsAv8dKDQ7vKGA
	==
X-Gm-Gg: AZFdTZc5Y/F6wkHPsvqX/h+v2XkkJ8B/43iNhZnUwEHXA9JUM/8Z0ODsuGtBZQGT7fM
	rar4CQJ9B74VWsy+J4UFJ2Ox9vxvEF67whpPl1NSN2VP0qhbKEvpS8rb6cAlLbdp6MfEN7cL/vi
	n2XikNWOMSR/qWIJmYnEmeurs70YTNG66bg1lgNDLj3IOyt5g8lls6Pb+ceonnrQEB8GO1BDDYG
	yleZvS4GGmcgK4eey4DlXJDm0+zw6zirqe1N2Otskriz8vU4clV9bBaL4HewevJrobqzH6D8OmE
	szQCUei3y3mJDue64z5CauMmqi+bdmlPEWh7onhr/BTrEoObjUux1QO3SrW1yb1uN2kYWw/F3W8
	5pHT+6IHYSASrHj10Tr+JVQCWR8sUpJOTOPWyEBg97aCxPa1lhh0oP1Z7+42fRppY8WYAZnp/rd
	Ue
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr8516510f8f.29.1797238751551;
        Mon, 14 Dec 2026 00:59:11 -0800 (PST)
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr8516458f8f.29.1797238751014;
        Mon, 14 Dec 2026 00:59:11 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm9433783f8f.24.2026.12.14.00.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:59:10 -0800 (PST)
Message-ID: <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>
Subject: Re: [RFC PATCH v2 0/9] rv: Verify generic IRQ context transitions
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>,  Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Sebastian Andrzej Siewior	
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Ingo Molnar
	 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Andy Lutomirski
	 <luto@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot	
 <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin
 Schneider <vschneid@redhat.com>,  K Prateek Nayak <kprateek.nayak@amd.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Wen Yang <wen.yang@linux.dev>,
 linux-trace-kernel@vger.kernel.org, 	linux-rt-devel@lists.linux.dev,
 linux-doc@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 09:59:07 +0100
In-Reply-To: <awq_lh1x7P6NQrx8@gmail.com>
References: <20261107171252.25090-1-kmehltretter@gmail.com>
	 <9419fa94de8acc8f1ae445004b77d20d0be3e98e.camel@redhat.com>
	 <awq_lh1x7P6NQrx8@gmail.com>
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
X-Mimecast-MFC-PROC-ID: XvZzmLcSUbGd7Gsk5KPGLsJ2WWxZ1-ywD8X9qvxtutM_1797238752
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Took so long to come back to this, but here I am.

On Sat, 2026-11-28 at 12:54 +0100, Karl Mehltretter wrote:
> Good point. With the BUG_ON() in preempt_schedule_irq(), every irqexit
> check is already enforced elsewhere.
>=20
> It seems dropping irqexit and its scheduler tracepoints is best.

Agree, it doesn't add much value at this point.

> For irqstate, I injected faults on arm64 and x86_64, with and without
> lockdep, and went through past IRQ context fixes:

How do you inject faults? Do you change the code to allow some unexpected e=
vent
ordering? Or simply simulate events in the model?

> - Its only unique catch was an injected traced entry paired with a raw
> =C2=A0 exit.

So if we see something like this on a real run, do you see a potential kern=
el
bug tied to it? Or only wrong tracepoint reporting?

In other words, if the tracepoints you receive give the exact representatio=
n of
the system (no missing events) and the model is correct, what may be causin=
g
this?

I cannot think of anything else but a bad state corruption, not something w=
e
quite expect. But I may be missing something.

Validating existing tracepoints are consistent is also a use-case, by the w=
ay.
But actual bugs are obviously more catchy.

> - A leaked PREEMPT_RT serving-softirq bit was reported first by RCU or
> =C2=A0 lockdep, even with lockdep compiled out.

Do you mean even without lockdep, RCU would eventually report it?

> - It would not have caught any of the past bugs I looked at. Most were
> =C2=A0 preempt_count disagreeing with lockdep, irqtime or nohz.

What bugs are you referring to? Can you think of what is the rule that is
essentially violated? Would that fit an RV model (e.g. DA/HA or LTL)?

> - On a Raspberry Pi 500+, it added about 73 ns to each
> =C2=A0 irq_enter_rcu()/irq_exit_rcu() pair and had no measurable effect o=
n
> =C2=A0 hackbench or locktorture. PROVE_LOCKING added only 12 ns to the pa=
ir
> =C2=A0 but made hackbench eight times slower.

That's reasonable, lockdep adds a significant overhead, if this model can c=
atch
even a subset of bugs you'd need lockdep for. Having it on production kerne=
ls is
definitely a use case.

> How do you see it? The results above only measure detection beyond the
> existing checks. Is irqstate worth a v3 for other reasons, such as
> running a model of the IRQ context rules on production kernels, or is
> there something you would like me to investigate first?

As I said, it isn't clear to me if you could get this monitor report violat=
ions
that only (built-in) lockdep would report. If you could, that's certainly a=
dding
value.

Otherwise, since you're adding most of the tracepoints and then roughly onl=
y
validate them, we'd need to see if irq folks think they are at least useful=
 for
observability purpose.

Thanks,
Gabriele

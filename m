Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905994;
	b=aW/H0FTBjE1UnLEqdHEuxgjz3Q6V0IFoBoPk9bQlc5IJg2jT0uiEhn8fV7BXAGBJpVuy
	 Sg1nZVh/Py/R982ZNRYvth9uZzJ1Dec8b9cYwV7YnopGi1oa8h0P9nZZjrTJX3GaeyFy3
	 2mgfiFFE1WHvcAIZpJVkJavtNrgeZGXe4mv8vLWxRUgLCWNRusMBsUuRZBeIlqwio0Mqt
	 Pmts6+F0w051Amm/FFcU5nUUXbxiucJPbELHW4mlyYkRSxZjxUQ863X0sscfIVxEz8Hgt
	 UJ2oRUBUZmk5f+Ycl6E53nFzzLQwp8w9lSCF/9BUs+pAg2f+iw/4MV7GBk3pe8aL4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905994;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=uTZXIntl6De3Lp5qVTmxRVw/BTrYemA7B1LjoUdNQrw=;
	b=zaQbHf8uKAj5Nn5W7dZcviDeI/xqGAanO4vJr6cQe89K9WgKHLMKns5iVqM8bTGl4zK5
	 39i8NfrHzqIPlcrTHYtJn1mN/BL4X8jtiPpR25cGlbH+kA5+M2Ana4LfNOvBEGnxLLyda
	 pvx+x7YE3o5+hm7SAIi+/fW45JjsBM0BH11NApCQXSNq+cP2jf7LUk44HQLQI2MxLvzAg
	 dE4chYFxGHbWfBbzpUlUdgVU9qO5aw6qyNCDJ9TzjMphgcFX0zH9PtPEMcjtqpaeMQTpu
	 JKmXsFYFu1d3EjmahxTB4iSpeCzOp4pu+CUwUXV8Nc4LuJm6OTZKvPgbepx5apkOVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=irUJwp2E;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0D0606A327
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=irUJwp2E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796905992;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uTZXIntl6De3Lp5qVTmxRVw/BTrYemA7B1LjoUdNQrw=;
	b=irUJwp2EKemOVxNcmL/q8BMx04SD0vPZbHejI+JXc9aecT6mIFzKBVZYym2sLUqDkvOsiB
	hDVUpER/NNE0yx4DXWFeADhpn/Dzy2KF0Bzf5kgGjbVXLCm+8hK4KHzVRf+KXdcmWFQVMU
	8kbHnUaDczGKRl6nttug1S1m+NfPZnA=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-386-dyeWMnlCOti5F0HAaHunJw-1; Thu, 10 Dec 2026 12:33:10 +0000
X-MC-Unique: dyeWMnlCOti5F0HAaHunJw-1
X-Mimecast-MFC-AGG-ID: dyeWMnlCOti5F0HAaHunJw_1796905989
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso5922855e9.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905989; x=1797510789;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uTZXIntl6De3Lp5qVTmxRVw/BTrYemA7B1LjoUdNQrw=;
        b=ORQLpM5WZg1HYYsynys4YiwRrwKg4W9NAiNRP3Wpi1QFLO+5BDXHmcnJdfrgknEZlk
         sVkr5g1PewzrxXsMaHyWmFNDaxAtbOZKnOlP6hUYPjfwZ+XA6jINFYKgNRAqufFjugLA
         EWw0GPG+DsrI62vVIRYo7adgRv1NODy0Nui4dcrci4w1cntpVYNeHRE3dhVsOcc7EhUZ
         3+y28HKCVi2dqOAEw/ESWsuSsyMmQM/ku4O1eV5BXkwLftCa5vFH5qARbodFRCZZhgJ3
         mdvTL1fG+RQjMLaxaWUjE5uRV2AN8v1/+aN2H3mTv4C/3SMQb5WAGFlCc/AVUUs0jCKY
         ziMQ==
X-Forwarded-Encrypted: i=1; AL+hErFvLN6TCWdClpC/z2G1uUcnKqLmSsvLwSbcLtbn1cZNcY/tlBd3DzOMt8D5xoFUkSzjhz93z7/6Spg8mlf1r/B/7nA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Al2UvkPxO+l8QboveP6ktE6cjb68FEmI+GckEuj8j5oGmkwbF
	aAoBwexQIbEBoGdUec/041Scs/wYIfCn7yIcA6ds7dTOJgnzVX5si1z+OEPclPQrDV1QYDKJURr
	mhKp1vBnuEybngPR4PcU0lElyg5hUnLwtt/3AMqVfkjZhDxrVqs1sd661M7RDI3tz1/gpkIpRsg
	==
X-Gm-Gg: AZFdTZcpY7o9U0/xBnduW2SwWVr5NeIu0FVNKbTxdavt71+ecO/bNQ7ph0b6z1U1D9q
	zrTATzI44Wf5mMZSEIecQMGHUN+QnocKPSOE2JJBRWD92bwKjurQaFrQWJuqxuU5oCbtqh2XTOP
	WEeKWXPMeUZ/zryoUs/ltInAuFdF+5B4iLNikLkx0gIuoFx8b+zPMteeLqe1+XG7w+/KwLL4jWL
	K3Vz/h7Z/WPFr5ZCoG3vjFZsJJPjWTXBq/86zqsRD/MvziORar8C32wqIuAODCdQNL8rCnzr+v3
	Im8QS2wuXC/nNvqgvT/LKZvleM7kpyO3KrwEDEhFWyAjAx0P4CU/eo9fPohZcSNBladkqaQWjSr
	gcKnizMGcxEfLVE6f7l5p4JrvhylOcgLPnDizPnVXq8KT+I3BFvedILvKdhyhOPdN5KtS6G8NBl
	FvBzM=
X-Received: by 2002:a05:600c:e549:20b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bc0ed27e40mr73987645e9.5.1796905988969;
        Thu, 10 Dec 2026 04:33:08 -0800 (PST)
X-Received: by 2002:a05:600c:e549:20b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bc0ed27e40mr73987385e9.5.1796905988609;
        Thu, 10 Dec 2026 04:33:08 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([178.243.218.115])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f40bsm49107485e9.5.2026.12.10.04.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:08 -0800 (PST)
Message-ID: <d07a32d8cb0b90f459ed1364b63837a03519fafe.camel@redhat.com>
Subject: Re: [PATCH] rv: Normalize opid IRQ state to a boolean
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, Karl Mehltretter
 <kmehltretter@gmail.com>,  Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 13:32:36 +0100
In-Reply-To: <87y0a1s35m.fsf@yellow.woof>
References: <20261020035158.90190-1-kmehltretter@gmail.com>
	 <87zeuixj7t.fsf@yellow.woof>
	 <2ba80e37f3e5c025e5c0fb61a1a8d59c2859e741.camel@redhat.com>
	 <87y0a1s35m.fsf@yellow.woof>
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
X-Mimecast-MFC-PROC-ID: fL2pld74fV85R0f9kjaLIgO-aJqNYIHlViJly0p5di0_1796905989
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-07 at 13:09 +0100, Nam Cao wrote:
> Gabriele Monaco <gmonaco@redhat.com> writes:
> > I think I would still send this patch in the next pull request, probabl=
y in
> > the
> > next couple of days after a few public holidays.
> >=20
> > Do you believe this should be dropped for now until there's a clear Ack=
/Nack
> > to
> > your change to bool?
>=20
> No, go for this one. Waiting for that will probably take a while.
>=20
> Although thinking about this again, I think perhaps we should do the
> "usual" bool evaluation and not compare to 1, see the diff below. But
> I'm okay with taking this patch for now, I will think about this later.
>=20

Yeah good idea. The grammar in the theory probably doesn't mention this but=
 it
isn't a big stretch anyway.

We can think about integrating it later.

Thanks,
Gabriele

> diff --git a/Documentation/trace/rv/monitor_sched.rst
> b/Documentation/trace/rv/monitor_sched.rst
> index d3ba7edc202f..27b5784d9613 100644
> --- a/Documentation/trace/rv/monitor_sched.rst
> +++ b/Documentation/trace/rv/monitor_sched.rst
> @@ -355,8 +355,8 @@ constraints when processing the events::
> =C2=A0=C2=A0=C2=A0 |
> =C2=A0=C2=A0=C2=A0 |
> =C2=A0=C2=A0=C2=A0 v
> - #=3D=3D=3D=3D=3D=3D=3D=3D=3D#=C2=A0=C2=A0 sched_need_resched;irq_off =
=3D=3D 1
> - H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H=C2=A0=C2=A0 sched_w=
aking;irq_off =3D=3D 1 && preempt_off =3D=3D 1
> + #=3D=3D=3D=3D=3D=3D=3D=3D=3D#=C2=A0=C2=A0 sched_need_resched;irq_off
> + H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H=C2=A0=C2=A0 sched_w=
aking;irq_off && preempt_off
> =C2=A0 H=C2=A0=C2=A0 any=C2=A0=C2=A0 H ----------------------------------=
--------------+
> =C2=A0 H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |
> =C2=A0 H=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 H <-------------=
----------------------------------+
> diff --git a/tools/verification/models/sched/opid.dot
> b/tools/verification/models/sched/opid.dot
> index 511051fce430..04192f709403 100644
> --- a/tools/verification/models/sched/opid.dot
> +++ b/tools/verification/models/sched/opid.dot
> @@ -5,7 +5,7 @@ digraph state_automaton {
> =C2=A0=09{node [shape =3D doublecircle] "any"};
> =C2=A0=09"__init_any" -> "any";
> =C2=A0=09"any" [label =3D "any", color =3D green3];
> -=09"any" -> "any" [ label =3D "sched_need_resched;irq_off =3D=3D
> 1\nsched_waking;irq_off =3D=3D 1 && preempt_off =3D=3D 1" ];
> +=09"any" -> "any" [ label =3D
> "sched_need_resched;irq_off\nsched_waking;irq_off && preempt_off" ];
> =C2=A0=09{ rank =3D min ;
> =C2=A0=09=09"__init_any";
> =C2=A0=09=09"any";
> diff --git a/tools/verification/rvgen/rvgen/automata.py
> b/tools/verification/rvgen/rvgen/automata.py
> index fd37ce304276..7d7a42329ba4 100644
> --- a/tools/verification/rvgen/rvgen/automata.py
> +++ b/tools/verification/rvgen/rvgen/automata.py
> @@ -215,7 +215,7 @@ class ConstraintRule:
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 OP: "&&" | "||"
> =C2=A0
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 condition: ENV CMP_OP VAL UNI=
T?
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 condition: ENV (CMP_OP VAL UN=
IT?)?
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ENV: CNAME
> =C2=A0

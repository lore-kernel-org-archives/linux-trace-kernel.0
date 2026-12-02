Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229680;
	b=iaSAibWot/RlSbKFMRxRznZ/8wDU2E4N1fkpi2q7SUNluoWQ9jOnWSAYw6945QOY8Fux
	 I67i/8xsRHhx7wpOFCjH9Fd28oAcTwVQ95b6sqUczj+ORJte8e4uFXwhQEuK+3n9Pbglm
	 GNbjZQm31upKwJQxehKVSBPPI4j+LvbUafI/6F6DhE9QMGFPS8md+fiq+Vzrb/H5zkRO4
	 7Jp5jNIVFUjNrpT5sqlOlmlHX7s1f96Se6PD7FSKSBSDekZovOv2HSziRwOEDTuVothQ3
	 u0L/M8HCAosXvseISIzbzEuUpWiR3GRRhvPlRFMiJBbKMme9VrHr3FvVRgHmk/0ZlUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229680;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
	b=eJpqV/6c53Vz7osfmPcOSn+o3btx/YH3WJp3JPXe/LmT0K3hOw9Y3UHLab8HI8JiE7EG
	 z4tUg4spld4JgNqVayNGGphvHlt+81rsghrcGHvq8QQLrbDN5fntTKDUEuy0elHBBstkg
	 8IWtx10WP+majExOFeRw38NpaGlOCQIE5NqGOW8iQeK87dYZwaSs4mr6L4IpWXH8tgsp3
	 7ebDDZ1YfaSswWQlblw3hmTvnQyzWP7KCB74hvlYdz5QUfDhwdbVkOI75ffYW0QTuVG+3
	 K99shzptxQAeBJ+fQnvgbYDFoVWPDc0xPCmTsQYmFyJHFqp5ybX2cSWUJ5eC2XQN59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=exHFgTCT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CF2606A323
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CF2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=exHFgTCT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796229678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
	b=exHFgTCTGIE3+7BkYE8imEXp7rZDdHJOhaXGDc/sfgFxdqHxdT3NRWPXSRPsoO3XeoB79Y
	KZUk7oOX5hwD6dl0MEe3DxFbeXTs2Uc04CgcPeItEV/cS4twdiEZFRkNqHSkyCiffjJboB
	S/YqFOdBqoNSomTjeWWsEheBlEr/UbU=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-sGApUbHUN1-Sod31mIFlwA-1; Wed, 2 Dec 2026 16:41:16 +0000
X-MC-Unique: sGApUbHUN1-Sod31mIFlwA-1
X-Mimecast-MFC-AGG-ID: sGApUbHUN1-Sod31mIFlwA_1796229675
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so55665e9.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:41:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229675; x=1796834475;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
        b=Lsjxo9zKRUWfza+iO5bS84NbcplBssu9KMn1LoYvo5GzzL2NAEETou4p3T7jyY/v1S
         tL8qK1sthK50mdDU6ycwLQMPleT6l8hSH0Wal6mjVsruYzhzmKki7YzW1OVIJhxkUIfq
         t2BY+QSDVzZS0R08eIfWngHSyzpnmPnw0mgN9FBG8Kiz8/tEAPiEwOrOrM73Kek3q4lB
         4Lqp2LMJ2CmKyeP8//c/K4MllrKNT09o8D7retrBx+vY+PIlJVO7staNyBlNYZFSqzCe
         VY2TpBed9xo3sgfK9GI0xjjKdvmNlMYb4wfM4E0YbBT4xlnb6Mt+edgdxqQFXwI1+1Vq
         LXsg==
X-Forwarded-Encrypted: i=1; AL+hErHAyF8xKG9RXpeC8Xptd4owvWlVYwAwmpGocMuIsuS0Fm4x80jmJQzGrcQOmJJ5+rOdapbHk5XTBCXMNgvcSkiF/k8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9A0OXjo3da3PuPy3Qowts0YBY5Q4bHGqbLbbSXdkr2jy7jW2KH
	x8HPaf1hQ0fpJCBDEsoe0Ur53aVwokkDNMfUs4BjtNyk70PlcNZLtGBlRYZOQ0GwBrFILKIP7li
	p0P14R25wV0+OP20rX771c6ZKUQ70Y9xN52BvPZWQnpGKljuZR+l9c9QNw15DVRqLI8A1UfHVVw
	==
X-Gm-Gg: AZFdTZe7w/QQ5/LhzKcnnR6QpLFcnOhm+G0HVmhYoecu/427bQ/bydk6qJM+NTrR7z1
	hNSQ/GxLHJxd5YR9OiwhJSrvmk9T+B/KrV6dId9SUM85ZUBGkzv85rqgaxUzo1C/VAMdHVzsP+D
	BYKs+Jncxs/lZ+6s832k1+Rr9HR4G1tFxAtABu3RpR+iHkBg2kepS8CflO0OHNa/k9z7ODjBYjQ
	NNECb6mFovFrOBQ6DpN7KH9YNbrWVPMOjeCfQ+GYkHUnoi0rORAqt3uksvIiU8GrQ7QnBhrlKi6
	JYU8UJUyFSK4w0pOthcTQ8s1AeTmVdviUeT3CKEVSCwr1/Xvlrl0vX4lHJSq618s986Z4t3YAA5
	s0aals3FaQZ1RI+VNZ9CHbdlT0xIX99jx8GBdQFvS3ri/orXdMxE93Hq402Xc6GhXwfhMAGM7mG
	tY9g==
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr29617075e9.14.1796229674818;
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr29616565e9.14.1796229674457;
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1747955055e9.14.2026.12.02.08.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
Message-ID: <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: Gabriele Monaco <gmonaco@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
	 <mhiramat@kernel.org>
Cc: Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, Tobias
 Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>,
 Peter Zijlstra	 <peterz@infradead.org>, John Ogness
 <john.ogness@linutronix.de>
Date: Wed, 02 Dec 2026 17:41:12 +0100
In-Reply-To: <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
		 <20261126130004.127155-6-gmonaco@redhat.com>
		 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
		 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
		 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
		 <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
		 <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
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
X-Mimecast-MFC-PROC-ID: jZyjOGnHRboaPcTraexuBp9YBg-9W73jEWrbu4pv9fA_1796229675
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2026-12-01 at 21:25 +0000, Alexei Starovoitov wrote:
> Porbably no need for copies.
> If your names are in rodata than __str suffix on kfunc args will do. Like=
:
>=20
> =C2=A0 void bpf_rv_da_event(const char *mon__str, const int *id__nullable=
,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *st=
ate__str, const char *event__str,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *ne=
xt_state__str);

I tried that but since the exact rodata string isn't known (I do something =
like
states[id] with variable id) the verifier didn't quite like it.

I'm not too familiar with the verifier so I should play more. Or I can prob=
ably
think of some other alternative. (e.g. let the kernel know about the list o=
f
string in some RO variable/map and pass only the id). Or again, memcpys.

> > If you don't have anything against using kfuncs themselves and passing =
a
> > bunch of (structured) strings, I can start drafting that and see how it
> > behaves.
>=20
> No objections. I still feel you're too attached to printk-like output.
> You could have used existing ringbuf and passed binary data to user daemo=
n.
> With event_monitor(state, event, next) you kinda doing one step in that
> direction.

Alright, fair.
I'm going to try that way.

Thanks,
Gabriele

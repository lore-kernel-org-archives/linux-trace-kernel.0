Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646635;
	b=gwa5/g+0UPkw1vBbWMccq8J6j3HChbODZIcqY9q8yRMnHINCilzKzQYGtPjJKpxMnwc2
	 qKfNj9an90yzwFIwE1mxEyxl5pqznej4dVyCeYybfFntz21H6n/t6KD5yT1s13imed4kY
	 DCfVlZlR7hlBmGdSBWJQ86vs1jMcyehl8epQGFWaWz9/GE8Oh+XJbEPAQ9pa+zruWYETp
	 YHacg9q+q7MvwEAbHSLujBKc4QO/YAPAbSLefhi28D2kuIVGZDy98XhVOjutzynbLgR1j
	 BkuLQgDXrlhg1n+1j+hAk5LtnMGsFWocgPEAUEAYkLg1BllDDourcmCrxOchf26DXaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646635;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=p5DMER7n/2h6I6/5zINYqsq3iLw/15HT1lmTMajNZJc=;
	b=fj+l/PWyBpf9JTrueRDpJ3UK/a5AkTxbIJIZgYvQgtaEJcgDxESPN/uIsQwDH5Hcq4Dd
	 ZOfrndizQugAnnAkdFPklPiEn9jGw+ca8VMCcz3w2L0mKlq+XBSasu9b/gyS2f1biUdbW
	 yJUzTvMcNDUtkJcLLW0ZcglObJz0XgEivfo3tPNeDP7MCxZuRMC0U8IoobPwivC1ZvzRP
	 8X7xlmHLswxZIwnqsr0k2TvOgaJ4DefKQ6TGZDeadR0XqwVlg+AaovimXtA+YXEDS/eHc
	 ErPxJUk4HyhGd78560JjavEPOzeMMlUk64L6NyZZHcFi6jLGpn2MzcDpRQStnrNgrDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P0FhAQuv;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C739606A321
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C739606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P0FhAQuv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796646634;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=p5DMER7n/2h6I6/5zINYqsq3iLw/15HT1lmTMajNZJc=;
	b=P0FhAQuvVXCXzZT8C0r49CMlKxqkN8rua1q1JdcmCmpBGta7SZZN9ytRrboD6LUgzZossj
	TJ62vXDryu5Is7b3KGE1eSpaDTIAukCdFFjCz6/SpoRRg/lxUpvWbHLnyU5XndHpyl/inU
	lFKPv9+0uve5boO6Cjb8VI01q5rbbsM=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-536-AYOVElCkMuSIG-Dl6p-fNQ-1; Mon, 7 Dec 2026 12:30:32 +0000
X-MC-Unique: AYOVElCkMuSIG-Dl6p-fNQ-1
X-Mimecast-MFC-AGG-ID: AYOVElCkMuSIG-Dl6p-fNQ_1796646631
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso18250155e9.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:30:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646631; x=1797251431;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p5DMER7n/2h6I6/5zINYqsq3iLw/15HT1lmTMajNZJc=;
        b=Jbq2TdXwi9AXDASDzRGIoOGwiqT23xUjd+kjod5bV0tQ1NMrY0Zsg7cCsvlN15D5hA
         rcbhRxDvxbOcF9pslbVzxU8xMr7LGwnkSwMb4+tuv/QvFX3s+rKhCaI+2Lu+zLiD+hGp
         WiVmvdpdWCv82Og76DHJF3Wu0XllznOK/2d102R7bQNb2Q0Z/1fDtAhPY3zCRQZae7RT
         StUhUWqFiI2x010ayoWkOJ6ihdo94wn96KH4NWX7b6Q+nOV2yIMFECSlI4SfsZbESo2B
         0AwiJtUbhHp97bmyZZrwDAXIdlo0gfmFOad565z95d5JLx2sVvhHGkz9oRg2e8yZWY2h
         IPUA==
X-Forwarded-Encrypted: i=1; AL+hErGrNk7Gtnih9MSWePuJBiMTR3/r6zrl1B9LN6vilb9p9V5ocElGgrvByiaEZ/qpXEP4sEN8QyNLFT0wXpC6omR45qg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IKNjyX1ZluffzooEXzYDLbYOmPI4fdMz9CdifMQQQtFKKcEKF
	F1LlnaEZp9oF8FEOJ+onDEZ32yj23M3XXBoQ+Zk2CY56aZ+JR5eVBDBwIRy2e3aYkL4FIUdUlQN
	qPnJv2vKzXbHx97KRde9iIxyotu6DvJ7KcsntiPVVTKHPnK7X173/6lyDcmOvZW0xn+9XMx2UjA
	==
X-Gm-Gg: AZFdTZfU01+IQ4J2lmpASq3L/LtraHM5X5SZd4DiZeW1QgyDP7jq7Sc30GSiX6c9JeK
	sEBnxtZ00tXn4a71KnyhRfCXOoATHd4b9IUE+UilsZ9j2BComvJo+stipFxDfCEpCDYQDE4OCh9
	eL+VVbtAaYHVtMj8eAIW9io/owGKmZM2qz4Vl2b3qzes+oOF1uSkmyTtW9JBkhi2JsSbsnpqSnD
	OM+muJWJSy6NwqwTlJNW/RtQ81fKI1kt76i38PbFGLrdvPv0E5VtEDmgathRVlzNnq/cyIx1oZu
	RmrL08PzYfDU6U5LaHUX8Gh4EpOTz3YH8QK1ZODSQ35ppD3MVU9RVaS97pLR03NjTDCgvJRaGA/
	ptIb2XfLA5jLRiqD1YClunY+XC6blMfKEL/RHXJ6tUFGCV9LxdrtSTuD6KJQofMWdttUiOpL3et
	ABtw==
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr196619535e9.11.1796646631016;
        Mon, 07 Dec 2026 04:30:31 -0800 (PST)
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr196618755e9.11.1796646630492;
        Mon, 07 Dec 2026 04:30:30 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf168fc52sm87066535e9.0.2026.12.07.04.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:30:30 -0800 (PST)
Message-ID: <6c37d10c13281d6d2bee7480500ebb54d7e14389.camel@redhat.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, Alexei Starovoitov
	 <alexei.starovoitov@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, Steven Rostedt
	 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>, Tobias Schaffner
	 <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>, Peter
 Zijlstra <peterz@infradead.org>, John Ogness <john.ogness@linutronix.de>
Date: Mon, 07 Dec 2026 13:30:27 +0100
In-Reply-To: <875wx6yyz2.fsf@yellow.woof>
References: <20261126130004.127155-1-gmonaco@redhat.com>
	 <20261126130004.127155-6-gmonaco@redhat.com>
	 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
	 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
	 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
	 <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
	 <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
	 <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
	 <875wx6yyz2.fsf@yellow.woof>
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
X-Mimecast-MFC-PROC-ID: 0S_3nTTwTlV7qrVDof5UvWrDUy-Ai_FikYLzqBg8KSY_1796646631
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2026-12-06 at 20:45 +0100, Nam Cao wrote:
> Gabriele Monaco <gmonaco@redhat.com> writes:
> > On Tue, 2026-12-01 at 21:25 +0000, Alexei Starovoitov wrote:
> > > Porbably no need for copies.
> > > If your names are in rodata than __str suffix on kfunc args will do. =
Like:
> > >=20
> > > =C2=A0 void bpf_rv_da_event(const char *mon__str, const int *id__null=
able,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char =
*state__str, const char *event__str,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char =
*next_state__str);
>=20
> This function signature works fine for DA monitor, and somewhat fits the
> LTL monitors. But I fear it will be inadequate for future monitor types.

That's right, and it actually doesn't fit LTL completely, since it assumes
state__str to be a constant string (the verifier would scream otherwise), w=
hile
LTL builds up the state based on the states bitmap.

I need to experiment a bit the various possibilities, what you suggest late=
r
(using a struct to embed relevant data) is still on the table.

Though I'm starting to think trying to fit all monitor types in the same kf=
unc
is adding unnecessary complexity.
If all monitors can have a tracepoint printed out as "from x event -> to" (=
or
whatever more general for "event"), we can use the same generic tracepoint =
but
the kfunc calling it can be different (e.g. using const where possible).

What other types of model not fitting this pattern do you have in mind?
Sticking to a generic printk-like stuff just to share the same kfuncs/trace=
point
keeping in mind, one day, some monitor may be different enough to need this
generality isn't convincing me much.

I'd rather really have per-class generic tracepoints and let them do what's=
 best
for their class. Tools can easily adapt to that.

>=20
> I am not sure how to write a kfunc, but perhaps something along the
> lines of
>=20
> void bpf_rv_da_event(const char *mon_type__str, const char *mon__str,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const int *id__nullable, u=
nion rv_data *data)
>=20
> mon_type__str determines the data format in *data, and for DA monitors
> *data has (state, event, next_state).

The verifier is going to need to know about the size of data (one more
argument), then on the kernel side we'd probably need to copy away from dat=
a to
avoid concurrent changes.

That's another option that probably would fit better LTL, though we'd need =
to
define a struct type and stick to it.

I also thought about passing the string definitions as a RO map and have th=
e
kernel do all the formatting. So we'd pass the bitmaps (or states ids for D=
A)
and string arrays and let the kernel handle it.

This would have different kfuncs per class but could share the tracepoints.

The error tracepoints are still fundamentally different though, so we may n=
eed
to have separate tracepoints per class anyway.

What do you think?
Thanks,
Gabriele

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307595;
	b=vYY6ro3MKraalsou5T8/p8MitzJemxO4MYBUEETr02kdhsyBWfdsUJAyd1iWijyEkrOV
	 uwL6W9SNOeovHHEW/ZEwyXGyKVWn3BmKwPvrazvLshSAfTC8xGAF+aj6+GoSLzcVx/TL7
	 WmvDx4DdoIKl85hqss/gQ14l5xoxD8gm2v0wjI2rz5gPtCPbcXsb9b//g+4pz91qQC9p/
	 werKmMZqcKqWBgBbsc+6Ft07cmsXiTzty3+GkJxIvprTkeX6nbdPigGoXVslAD7mgakCk
	 KWSCxiMrqoMwaEIdsyAZypDjWYu3jJ3zFJlEJW8XAT+XQpfY0u9KcV3dHV4cU4Kw4FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307595;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=W4Iq8qF6M9TnHyfoMOX7iDsUg5/iQWzbxKqjt5UR6Hs=;
	b=aErA+pLKL4k7+jfhgkVg6r5ZSfbbFTMETt9VdUXsemfulM1B8rMauhoK18ItZBe0F2u9
	 +7X6JoiNgisPVKWn8sFTpLij1r1C1tDs44xyvpnWM6SgW+/u0FCFvx1RekRGfq+8/M01r
	 jskbwBLZG+/B3ny7kE0BSlv4nbaWKf6Qc4Qc3O54dGZJk4f9VoChDAyemmMhhOon+vGr7
	 0IKUFkMzmflkITkmC/Z+UGE4e83mCzp3hVoweNJgRxsGCAvwEiWnwl0vwGXrMDcTSl7an
	 lZ+Ts+SMLDwaW/qsFm5Luwoha8bz8oeKXw8z/b3vQPXgKVcV9p5pvr7bhJL1sQ6M1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xc3kA6QN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BD9606A33A
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BD9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Xc3kA6QN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796307594;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=W4Iq8qF6M9TnHyfoMOX7iDsUg5/iQWzbxKqjt5UR6Hs=;
	b=Xc3kA6QNCCsTFQITHzarGHUdUbkMtPeMladRCx6Hz5Z+vQeuFDewbRbqH6S+02g3E4wlKg
	ftvvd/InEzOLjYDJKienL8Wxatsg1BKVxQLkZf924NACxsbeoiJnAUUtz578yt3Ur3ITIv
	mpkXFZFaDwxwEhINJfQxUfi3KGrAMZ4=
X-MC-Rep: binary re single
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-39jmgXqcMZWIJIkLhrzHXw-1; Thu, 3 Dec 2026 14:19:52 +0000
X-MC-Unique: 39jmgXqcMZWIJIkLhrzHXw-1
X-Mimecast-MFC-AGG-ID: 39jmgXqcMZWIJIkLhrzHXw_1796307591
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5256631238so5318066b.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:19:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307591; x=1796912391;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W4Iq8qF6M9TnHyfoMOX7iDsUg5/iQWzbxKqjt5UR6Hs=;
        b=xBz/XyPzxaXnd1NinEtwJzBZQeGoIVqtnL9cR5WtaX9jy+1OxCfTnY8EPYpxCwhP81
         539Vyof637i2LYz/3Oql5wb3p4vsVDkFyFJJ++o5ZGhF3zm/MeBL2rChVriTTxe/PvJY
         2ac14D1pric8pu+wByISK8gEPnAZrkFvgoOH4MgcmT8uBfw9BrtBZ0sW2n2l2Eba8eod
         XD5K2b3+q9fyGT5OelRnvb+mQ7eaqsU1dQT0W7ltnNXodvZ+WsEk4Z6X9pqizOzKIXGR
         8GdstQFiSz0m8SJIWAKBrl22qdWJqxfoQsji/+Iks9us/2leNgRHWQWEJ1SkovmNeC4K
         Ed9w==
X-Forwarded-Encrypted: i=1; AL+hErFvxA11UuFba4p0C2ysy1PwFAihEJfqeVUShN6nfzK0UrrmPEqMiTEPdxcGNfGWsIZOxgoux+48ejCq9uZjSrgGPPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oeDVR20NqBznuMjhtBCn1wtva00Cn4rXyoChg0uamcu4a8NWT
	/XLSShIa+HsOFPqwx4m/8SMhpr/RRLd8JQUDXebrfy5abqLSMi5UsNN31YvgNPC9tsTwuMwLtnz
	46rlTaxpgwUWguqs0bYBhxAmiwU0mosiihhyG1SKVLoPkg/DjBLTwV/cGVYDv3+LBCtUfNUPlDw
	==
X-Gm-Gg: AZFdTZfFpZp5HuBmv1JIcMENC7hrb7TmQrUbFtrF7wnk5kFo+7wj/8vqHdrr9VVW8DG
	lj1dUBJx21oZN9UQLeBrtxRa4/VumeGhKZHMW0mpd+HcdPlXUzaut2tqeKDyiFXpnpyJCUjQCUJ
	kJ/o83z+jFWRUpVuDZnheWN8DOkeSO3sInHme8B2fPdIZdZvrj6w8EcPCLf3C9j2acym9FcZkR5
	cvX1NnL3od02Fb3yMW+krxsvETVF9X2p3ZAyEQ1Ds2mys8XHX22FkcyKzpzOAkCHwXT0ecwL1gv
	TXFW9si0zcw2UAjwWwORdR4xAuVqh/r466+n2WffTqA6YSKC87AzhrEdMUaUFlLihdsH/czaIBM
	Xqs4XXBtK7ln7ptU3JvhSps9mFGxzABPKi/V8jtWVTVHy9tQ7vWU2YIqa581dF4YiZb7TpP1jaW
	LeYQ==
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr3367616866b.3.1796307591251;
        Thu, 03 Dec 2026 06:19:51 -0800 (PST)
X-Received: by 2002:a17:907:934c:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c513a4aea3bmr3367614966b.3.1796307590873;
        Thu, 03 Dec 2026 06:19:50 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1472484866b.19.2026.12.03.06.19.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:19:50 -0800 (PST)
Message-ID: <8c22154d094f05c36e2907d16b3ef9931e406ecc.camel@redhat.com>
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: Wen Yang <wen.yang@linux.dev>, linux-kernel@vger.kernel.org, Steven
 Rostedt	 <rostedt@goodmis.org>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Date: Thu, 03 Dec 2026 15:19:49 +0100
In-Reply-To: <085b03b4-ec33-4032-a50c-9774d4205d6e@linux.dev>
References: <20261201073453.56226-2-gmonaco@redhat.com>
	 <085b03b4-ec33-4032-a50c-9774d4205d6e@linux.dev>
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
X-Mimecast-MFC-PROC-ID: m_C2ZJOkteWnq3gi1_dm_cijmlLou64gIyFI-orXJQQ_1796307591
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2026-12-03 at 02:15 +0800, Wen Yang wrote:
> Hi Gabriele,
>=20
> Thanks, this is exactly what we need.
> We v9 series will rebase on top of it.
>=20
> One question: started now guards the timer instead of monitoring, which
> was published with release/acquire. Should it follow the same pattern?
>=20
> =09...
> =09smp_store_release(&da_mon->started, true);
> =09return smp_load_acquire(&da_mon->started);
>=20
> Reviewed-by: Wen Yang <wen.yang@linux.dev>
>=20

Hi Wen,

thanks for the review.

I'm still ruminating on this solution.
Certainly we need release/acquire semantics here too.

I'm a bit in doubt with the other reader of started: ha_monitor_init_env()

Here I'm trying to fix another potential race that runs double initialisati=
on by
using the same started flag.
I got paranoid about it, but I now believe that if there cannot be concurre=
nt
start events for the same monitors, this patch should solve that too.

That's already an assumption we have, though I probably need to make it mor=
e
explicit in a comment.

Thoughts?

Gabriele

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949231;
	b=vZHfCnqyDKdgLvY6Hr7k/K1EG20uS+lun2/nyCQii5D/n9h9qtL33fkoOOVjQNKS1Zsp
	 xbMES65lVgf/Xlsqkoo7nnLrrcMsKLCDIgvdBUy0Q8+Aoc+luWigkF6qcfws3cCo6ieo8
	 J4NHqpPWnAV0V9N6ZNw59ym930cn0tcaf+gkWKP2g9RNwNVcdJXd5NHrG65PtAbmOCEKO
	 IXBr2eL6Go+nhmsOmElBm45EayYdunig2oQv+CgiazI1oPqt717OE2UKcd9UmJg6m2VoD
	 i/LihDZasdXKV1DSwQCa4tqBroYulHMXKm0n953cyKJlzCyZ9UkU0x+l2PAJmW7BG6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949231;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=yNdWn5Uzbq1Ooteq9jcSH60MG/GUqVp0KzOMTdLG3dI=;
	b=trIjyA9jJzFc5kBHXxqe5WXdiAlkZgJF79SJq4SE6j1tsXX94hgEsHVPMf4zHqXq2wdt
	 5xBVVEucjHVF+Y6dClqXKqtVjjd7fobVLO0J7w7OM+XJdC2rK9CX4uyxiZSdesxW844cG
	 o8XYyW0UG5aq1EAAN++ZOSNPMoiKb/rtP+PcYNY1a2VHbbtyvX4FRW46Bq03fvsMTi3d0
	 J8Ijyw2DTAO4LxkjRH6ztQWX2Am70tJyk/46Yh9NKbkcC3OFqPKcGSG1nsneojO2qifVP
	 LM52ZZ8HokLYyMyjno/YilBhWNvcXXTaFqk3zcmUdBz2TdoXXNCkYfHaMAqE87LYbPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TLtCqLlR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34909606A333
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34909606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TLtCqLlR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797949230;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yNdWn5Uzbq1Ooteq9jcSH60MG/GUqVp0KzOMTdLG3dI=;
	b=TLtCqLlRzHyOEPu7jr7YQD4nS1YF6neInDua9AH3AUfQrKY/JQc2gnLZ4kSVsjQ+MrW98J
	g/FDkVan/L1pcdI83r9aLmFjyjTiCwEZ32enryth8iGnGZS/VeL3TtthKeL9I0w9OsVVN8
	p/qFRSwDCZc5vm+1f0wwOzpY7T8h3jA=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-164-ZjmndR83Mve5QyPcS4NjSA-1; Tue, 22 Dec 2026 14:20:27 +0000
X-MC-Unique: ZjmndR83Mve5QyPcS4NjSA-1
X-Mimecast-MFC-AGG-ID: ZjmndR83Mve5QyPcS4NjSA_1797949226
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bdca524a5fso10228995e9.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:20:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949226; x=1798554026;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNdWn5Uzbq1Ooteq9jcSH60MG/GUqVp0KzOMTdLG3dI=;
        b=yq8v54a/0hzQrnDnkMMKJRH2q6DCWwTJpytDsvQV+WbGJamzXoI88mF8gOfdjtbDaF
         HlpiavggVCaEvS7yEDn8OgzPvKea/kC7ajlbVp8lU/O800t6xFSWrOEpyIhKH8+oBz7y
         omsqLtvFDChmj0Lh6ym90hrRYQuzIo4nSecaBFDI1wL9qoQvRG5D1OC3oNDdoZzY5cM+
         r0146EDeF5qsQLwKByqqHvbUkQqNmN/cTvE+IBnLAumiee5cwxXmjuZy/6khIpPSCRML
         +4vbCo21Ml3GVQJckrSi9eSViDEOlVecLi/f5MQfIWzQtHFJeYyP/ajOq6rwvs17zE4T
         GR8w==
X-Forwarded-Encrypted: i=1; AL+hErF6rcxN4g4+v04eMf3UMN3U3LMz9+30r0wtBmsushlDDmaLTVEXRZfSEotXbhfs3kBpBBvYXrPLCPIJEWJOx26hdgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uELiN+BsN+4kfEzOqSBwMxZPv/h8rLM7Oh2O4WSjuN/ow3aQ+CJ
	JWq5LdPfKMQMij6N1lPn0tvLU/VJE3Xvgebjk+gQBnUY73udpOnbAS0GRTFg23MK75iypCrRX2O
	giON61EjVS519FEqRXqHeDFLwO6NrLzmSzKsT7+qg8mxRx4H8U1orZMyM3+QOjNX1QGnr/rz3mQ
	==
X-Gm-Gg: AZFdTZf/lxjJS74JgNqXpsTg3xqxhqCWynJi1d4PwqmSmqdfSVVI6xoHgUsCztBjtoE
	qPeRywPzIwVg9CO/ttqjNZ3D0QozYXP7U1MFLp45TENBqJt7YTxtkleTTmSUUdNBC5QYDHw2Gf3
	1oFmXijLNjw+XCEAJjNi2uNqtm4h5+CXCP77cmF4HJVrZbiyijSYh3VUMzc4sXla5QfHtH1FTPi
	Rb/o06OpOAvXd8V+jAVp91J5fnrRnox2XrIUNn5r/gxB4cnmB4UgbDvofmQp88cvP5a5fpYipPR
	7jQdZcff309AG1/apXi6BtBSfOgpdLAM5dygzEHDTTVUf7mEb69fTHvOp8vtxCDwRwly1zHFmVx
	FlEgqIAYcc6TdRhxBIgXcyYwEuMl2Oe/WnpgjT+bwHzjqm2hVck51rPzpcw==
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr41296405e9.0.1797949226409;
        Tue, 22 Dec 2026 06:20:26 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr41295945e9.0.1797949225934;
        Tue, 22 Dec 2026 06:20:25 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm306261175e9.13.2026.12.22.06.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:20:25 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: xyangxi5@gmail.com
Cc: "Steven Rostedt" <rostedt@goodmis.org>, "Nam Cao" <namcao@linutronix.de>, "Wen
 Yang" <wen.yang@linux.dev>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: cancel HA timer after RCU grace period in
 da_destroy_storage()
Message-ID: <hylki-4-6pAVnLt1mjzzctmv@redhat.com>
In-Reply-To: <20261222120258.2507193-1-xyangxi5@gmail.com>
References: <20261222102227.2480342-1-xyangxi5@gmail.com>
 <20261222120258.2507193-1-xyangxi5@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:20:24 +0000
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KsEG81PONXpE3ZqikQJAi6YE6qN_LeRWPNEW3N-T0Xg_1797949226
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Yangxi,
On 22 Dec 2026 at 13:02, Yangxi Xiang wrote:

> Thanks for the pointer to [1]. Yes, this is the same issue; I missed
> the in-flight v9 series when checking linux-next. Please drop my=20
> patch.

No worries, it didn't land there yet. It's just getting increasingly=20
complicated to manage disjoint contribution fixing roughly the same=20
things.

> I chained call_rcu() into kfree_rcu() only to avoid calling
> timer_delete_sync() from RCU callback context. FWIW, the comment in=20
> [1]
> also notes that timer_delete_sync() must not be called there, though
> ha_monitor_free_env() still calls ha_cancel_timer_sync().

Yeah that's fair, we need to find a better way. The destruction path is=20
currently a bit sloppy also considering other monitor types.

I now had a closer look at your solution and I understand what you're=20
trying to do. Though it's fairly convoluted, assuming it works without=20
opening new race windows.
Also mind that hooks are not populated for deterministic automata (DA)=20
which share the header, so it isn't ideal to add delays to these too.

The main issue here is how concurrent events can rearm a timer after we=20
thought we cancelled it, so you're repeating the cancellation.
The current reliance on the monitoring flag is also brittle in this=20
context.
There's already an attempt to make this more robust [1], which is=20
adding other extra complexity though (new flags).

I'm pretty much still thinking about how this is going to look like on=20
the long run, but I appreciate suggestions.

Thanks,
Gabriele

[1] -=20
https://lore.kernel.org/lkml/20261201073453.56226-2-gmonaco@redhat.com

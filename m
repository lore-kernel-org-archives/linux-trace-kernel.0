Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139378;
	b=Ki/eV5NdpbbkVsZFliHwxNuocMJFEKyUK8xE1XqqbqQdYyQNp9esAzGCPgP2zuf5RJO3
	 V5ulYvqPozDDoLm6qdpcmPGcm9ruJzPJ5O8nQIAvPCR4xlkv+m44Wz0LxWEoZXUHDsjg6
	 LRfTdAyVSROc8bJnL8bTxdqU5+SQwWHSNgBScIEgtrzBE7zFIkXUHyl2IVNqXJDnAaa2u
	 ZyG+Lkbqffuh3G1eONSGRTn1NbxeDtBPJH2jaQo+34mGjl9Sb4wljQnzNzIYAy1k+eQn3
	 h34gGVUJUDKbO7O6LKcCqbA9p8JZjhVJkCTHNSXF0fo6RjiS1qJaPKkDN/F1lJzUYZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139378;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=5VP0Ry3ofNXC7pM0a94j6S1aBdJlaPYMfe6sVc85mh0=;
	b=cjWVCrUodg17rcD5hxvdum8Fw41LiOyomLpB3Lk8dvUARP3a9wLNMcfl5qE/VNqH3BXq
	 08dceQTsy4vncPYS9mSQb8o5C96tiuMXFyj7BM90FkDeWcj5UZpAco7kSTHJYF06BSZ6D
	 ijs00hhNfLYzWUYAJp59I5SHfFaRsmUAXnnb0ygGy+cj5BuegyJ0M9slZsRUzBawFzpC9
	 mY9Pwu2VCcj9VNqh+1+chusybhFZNAuxhj7ADqYwD3NWfNaJ95JZ1eBY40MWuC146bXpe
	 UUYXWzWr5cfIcEiVMkOh1IWSVTM/dGQAsVnyeBW91YXf8cZyIV1qaTKDvLNytfAIAIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hnq4UDRr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784EA606A325
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hnq4UDRr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796139376;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=5VP0Ry3ofNXC7pM0a94j6S1aBdJlaPYMfe6sVc85mh0=;
	b=Hnq4UDRrykScOYvtfbCV3Ye1Q9Ba96h/FjwjUx0yIdsURmhCFzuHV2lYB1SnwYM7D7dfl/
	/v3Cmi25RYZjnnAxDlYU0f8QRkAmDniJPUnLAhzyCBVikxnI5QVVwrfuF2T5XoRWNtWVS1
	7BCemyXDwmKqTCX+LUNTzbxHgjwcnDs=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-660-G4W-X5hXNXqA7hC9tM92YA-1; Tue, 1 Dec 2026 15:36:14 +0000
X-MC-Unique: G4W-X5hXNXqA7hC9tM92YA-1
X-Mimecast-MFC-AGG-ID: G4W-X5hXNXqA7hC9tM92YA_1796139373
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba01393800so37556765e9.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:36:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139373; x=1796744173;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5VP0Ry3ofNXC7pM0a94j6S1aBdJlaPYMfe6sVc85mh0=;
        b=2LFIA2ULbCkpGBZmhk41Xncfb7IW1781wbbaFOM39/r2RvR1pybOuwqrwjAOCOI2oS
         F5XUBt8wrEELU4+FncKTBxJtMNCYYhVzksUaY0hXXnNeqSzOwJ9P5DzGPPlPbNw7WeP+
         CKYAd0kxEmbEdJnDIq63ZHaRs3Ct3i+wunV+db/qflWL3O/TRruaiyjHWZeMiJ9hr/dv
         yCv2G7Nv/Puggb3WC4NfGNI+3pP2sAD+8TKTsSWLY3/ifrdcs5Q/U4AYjtnviMffyCrx
         Fe5+MVE/+5xUmyp/tF9MaU9EoPdbLMx51nYBy/yp+gTZfAFEc99h5X7Qv7E2VMHO/oJK
         uLuA==
X-Forwarded-Encrypted: i=1; AL+hErGi1UHUJiGGQPZBGdkkK2TwF/HUNTK38AcnocTbNYCzRgQmHtCvFJL9mxbw1mwbU6GWqTpPcXPIG5qdnDB1xoPgUH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v2K3L4V3c7I4a+A/8jkYvHDA+vqrpuQ7sypcI9ZhnSE3xbMS0
	Oo3RYathKh+8u6+oPQBAP/1EVQfrVGB9Z5HWQQaGEeRW31AusPdQ0hiORRQb5ahWGUDAImhDKsM
	vHA3Yifmy6TL8jmGvQDkS1q8dq552wHGDXJ0sn2U19I0D/WJgcqI6eT2ELYySn8/yidgyPNxoBg
	==
X-Gm-Gg: AZFdTZeluWPMRgqSvLUqybJcUONb9LJmD+t3YlQXhs4ehvVFGLbEfu0GgZ1L7UxWU2e
	SIgtIrCnbkUiNAJnY+OrALuQuz8O1Yysx2ZNolBLRAlgBhBuDhX0G6EPsx064FTxlGl3RbjjGnW
	ZeRpEuxBshudJ9JHlZ8KGLlqEep5WnQNNtZrPMvTR8LpuZGXEzAQoCsyb/6B5XpHko7mRFUHziN
	vesWJHAaliRqSeL2lUCEKDqz8cFmkZCBrUTcY28GO6vb45+ATJv/p83B5MeOUhZaSw/DZ9luiDV
	GrjsJMxMqxL3hH1P1fZ9iHZMe2/wu3RB1ZHzQcWMx8/VPDPtUEI0D31cYmlxb5AAeJ1sniIZecC
	wWr+P/Dgcew4NKshdh9k0JGNKR4VT9MdrbwzWgiIZp/s7bhlFxsk1FkocH/8I8RbmWG0DYhwuiR
	4BJw==
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id 5b1f17b1804b1-4bbc483eda4mr145807795e9.1.1796139372954;
        Tue, 01 Dec 2026 07:36:12 -0800 (PST)
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id 5b1f17b1804b1-4bbc483eda4mr145807275e9.1.1796139372428;
        Tue, 01 Dec 2026 07:36:12 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1134909665e9.3.2026.12.01.07.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:36:12 -0800 (PST)
Message-ID: <d8ea35200c3b007b01f9e54f21d771652e4b6325.camel@redhat.com>
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, Nam
 Cao	 <namcao@linutronix.de>, linux-trace-kernel@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Wen Yang <wen.yang@linux.dev>
Date: Tue, 01 Dec 2026 16:36:10 +0100
In-Reply-To: <20261201073453.56226-2-gmonaco@redhat.com>
References: <20261201073453.56226-2-gmonaco@redhat.com>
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
X-Mimecast-MFC-PROC-ID: kte55L6BwZ0qr9VWKnmIIN9L5fi2jNh1xvzTyqc9hJ4_1796139373
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2026-12-01 at 08:34 +0100, Gabriele Monaco wrote:
> DA monitors overload the monitoring field to represent states that don't
> belong to it. For example, it is used to understand whether a timer (HA)
> was set up and hence needs cancelling.
> Racing events may cause a monitor to reset it's monitoring flag while
> concurrently a timer is started, so the monitoring flag loses meaning.
>=20
> Add 2 new flags in the struct da_monitor without increasing it's size:
> * started: the monitor was started at least once
> * dead: the destruction of the monitor was started
>=20
> These flags keep their status on reset and allow to understand when a
> monitor needs a timer to be set-up, can cancel an already initialised
> timer, or should stop starting/handling events to avoid races.
>=20
> These flags don't avoid use after free issues by themselves, but coupled
> with an RCU grace period before freeing monitors (where applicable), can
> guarantee no resources are used after free.
>=20
> Fixes: 700782ec8f65 ("rv: Add automatic cleanup handlers for per-task HA
> monitors")
> Fixes: f5587d1b6ec9 ("rv: Add Hybrid Automata monitor type")
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
> ---

This approach is yet again opening a can of worms..

In the end of the day what Karl proposed (initialise timers once at the
beginning) is probably the best and simplest solution.

I'm going to try and draft something like that, adding a path for per-task
monitors too.

Gabriele

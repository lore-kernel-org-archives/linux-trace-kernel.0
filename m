Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195585;
	b=5iCBbepxFZi6iiWOTCDa9QjsQYVGKqYdDX9dHdnLXJTruDHOT1K/A3ngh27UYzOxo9e+
	 ypJxUPuQCZEFZYoSnzcNjiy4/vXfUOuVlpWT9RFcGkbz4S/RpwKNDUldbYtPofJYzI9De
	 +GXYBRbJI6hoNGKA9MrAhMaOJjRHOPLOE/V0RbcQ9pjnCyjZ0mv6xzL5aYdku32kj2/tT
	 NDtVtmXQW4rdVeCG10sxrMZW8Vp5FgWhxdS9QWEF0SZO/U3PjUiYgJ7xgg2EMUkmQ2e9h
	 YCDJWj34/QyptcZvju09v6pP2yMpVvzMMBebkRPNihr7FBKUIVMSXzAXbxK+GVnZoRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195585;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=4LrlHBWmDT41oTK6VbQWqEyJy6CDYEG7W17PZTch+Sg=;
	b=nItTHiBMTq4BnYsMTXW8TYkkrau9Zlc6Y2YpwrD3TCIPtdLK9Cf/h+y6qnvWmH7HdHHq
	 t8/7v3mFJ2IHH78JwZ5TLoj+D8+GnhWTUyOSXd5Usgv3QTFlsJdQ6wdlFl02kYHU8b3/d
	 pisXKHLPBSTC4Pc2id6oP8Fh9eE517gxd8oWvfdYqnr+MM6DFgWe+/4zUKQSBnxzVLxZi
	 r805wpu/kI7Hegk6JGbu+b1ux5tjwI25PAG560Ierw/oyOYfoeppXbRsvw0JsxDCfuUV0
	 MOC7XNV5mD19C6Wwk7CsQWAn8H5AiEC2Pj5XpEEClztOjnIjFzA1rL61qrhF8jnN3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GNF4BgS2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193E7606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 193E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GNF4BgS2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796195583;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=4LrlHBWmDT41oTK6VbQWqEyJy6CDYEG7W17PZTch+Sg=;
	b=GNF4BgS20FKCApduBF9sGoi+itCKCmJ5i9TPJA1kdg9trGw+fb179lcxJPGlcEIzecJV7N
	sjccWxVVyDHu7zIn5ayXXlttOxYYrgbk/ia32V5aTrx+X9e7zg/ruBRfJzV9wDjaScGphV
	cFNwQNuDSSJOS8Kz/IzDmVO04AObkn8=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-346-Nyj6MNlwM6ix-_EYuOqfow-1; Wed, 2 Dec 2026 07:12:51 +0000
X-MC-Unique: Nyj6MNlwM6ix-_EYuOqfow-1
X-Mimecast-MFC-AGG-ID: Nyj6MNlwM6ix-_EYuOqfow_1796195570
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so102355665e9.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:12:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195570; x=1796800370;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4LrlHBWmDT41oTK6VbQWqEyJy6CDYEG7W17PZTch+Sg=;
        b=R2Bnh4b3T8q3b06TEbeocgeP9WO9VmJNTQ1YsRPuBuQDrIumSbFvwoLPjSvOkXx/yx
         cHfXG4SngsguA612U+TQgxqQ9gS8pTJjFI2F/zlmjgz5b5mWxJ7g7DRnUacj7kvFKHTt
         ceoLVdoZs/5s0fzX1AJ1jcqzgAjxOTs4h6LbYmy/t2ULvVECH0CkA6MxhigzvboogOM0
         bhkgTKIU3+JXYLV7UcwOluEIYvMjAzTIJOat/wX5MFoklLUqp0Qj3aLgSlDDxFr9Q4ZI
         /NLcOU05aM0xReXxL7EDh/ZNrRjE9+qEv9YOkoh/4w0GO/3FhFyMZgm8MegsAjII2M4s
         IjNg==
X-Forwarded-Encrypted: i=1; AL+hErHsqYOHlnNG5YXQXZbWRJu+IiDXxiAkksBitqzLeJ2TBmUCVz9z1QZPYvr12xj9TYNTWsTduMFDwMupiRu3GuL42as=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZBGVtFQ5wvPZeYud9CbU4xIbMfPRikY+5xWmTr97iNuVzN7e8
	XlUSL2kq0YiNa+KdyMFQhUt855xbBA1bawXEEltO41Tst/6rSCJFWLIO5/X57lQ9WlKhyxKVVHe
	VrOoLpGYjPFOObJGAeVWuzE76ZTEku8IHnWXK3oFserDNH3OkPPjETus116QHQ+rax7+HJSAhXe
	NVLP6zXAY6
X-Gm-Gg: AZFdTZelz31DtOXXrtJgQKvQfPgFtloz2KbYCTD6/29e5zaeVzomn+ACqRzlFdwUFND
	d7WdrrfKp43UVq40jhXw5BYPoreKEJARocE4Pk9ZPbHNGUbP8hrtzrccBQl1/4BZkmYf0aNq5bK
	SGHw/IFIB/C0bk7hCxdzZnBBQtbEOibo5cvhiadlq3Pyn/Qe5j+dqjjh8s4dqz9nMDcZDtibxVR
	MyqiABvwWj7kSPHBHIjDpPUjqjxpCYJ2X7KrqEzUWxQDSPo9kIWhn4vBiIk4FOWbaxxwfBBHBM1
	2qZcMUaTQBUk0pxOoYwSWMl+OB9hvfTc1pfz/+yNV78woowKon4vqCNbLqLmW0mfl+uRzLwHEm2
	I2jsHZ5BQajdEF9Gs+XWE3AbjHgY6v/JgQBGEkT9jsGCDuv8n0b003X1jqpfdM3/yBpvebE7vUT
	+utg==
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bb88822346mr801216315e9.23.1796195569791;
        Tue, 01 Dec 2026 23:12:49 -0800 (PST)
X-Received: by 2002:a05:600c:8b11:b0:4bb:6871:8f21 with SMTP id 5b1f17b1804b1-4bb88822346mr801216085e9.23.1796195569486;
        Tue, 01 Dec 2026 23:12:49 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm731236725e9.2.2026.12.01.23.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:12:48 -0800 (PST)
Message-ID: <e97749565d129d218335531bd7fd928f11c9a774.camel@redhat.com>
Subject: Re: [PATCH v8 04/14] rv: Disarm HA timers on the storage free path
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Wen Yang <wen.yang@linux.dev>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 02 Dec 2026 08:12:47 +0100
In-Reply-To: <aw9wgJEnSZE9U6eT@gmail.com>
References: <cover.1793900349.git.wen.yang@linux.dev>
	 <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
	 <20261130044335.31832-1-kmehltretter@gmail.com>
	 <a2ae62be718eb7401d19a4fd3b70a8e54198ec54.camel@redhat.com>
	 <aw9wgJEnSZE9U6eT@gmail.com>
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
X-Mimecast-MFC-PROC-ID: Vd5kcry89wL3Fa6hpUvBw7eP5PS33NDpZuI0buLKQkI_1796195570
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-02 at 02:14 +0100, Karl Mehltretter wrote:
> I was thinking about disable followed by re-enable.
>=20
> Storages already unlinked by da_destroy_storage() are no longer in
> da_monitor_ht, and synchronize_rcu() does not wait for their da_kfree_cb(=
)
> callbacks to run.=20
>=20
> If a timer is still armed on one of those storages, re-enabling clears
> ha_mon_destroying before da_kfree_cb() cancels it, so the old timer can f=
ire
> and report a violation in the new session.
>=20
> I reproduced this with nomiss using rcu_nocbs=3Dall and delays in
> da_destroy_storage() and da_kfree_cb().
>=20
> A timer from before disable fired after re-enable, and rcu_barrier() in
> da_monitor_destroy() stopped it.
>=20
> Your dead flag would have prevented that. But with init-once timers and
> unconditional cancel on free, da_monitor_destroy() still needs rcu_barrie=
r().

Oh I see, thanks for the analysis.

So what you're proposing is to have this patch (4/14) add also an rcu_barri=
er:

da_monitor_destroy() {

+  rcu_barrier();
}

And the next 7/14 not touch the barrier, which is already there, and only
conditionally mempool_exit().

Right?

It might prolong a bit the monitor disable in some configuration but it's b=
etter
safe than sorry, we can go down that path.

Thanks,
Gabriele

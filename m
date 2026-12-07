Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643051;
	b=fdx0DRn1KqeLWlRN3VmfnyeIane75sk6MIlKYT6x9tLBwfWGiybaub3LeDJA5EYw/d75
	 xrnDg/H8GuCW7KlY6o6NYg9p/9kh/x4M0hoFc61U4RW5CdVAhX5iU1jtIRqQ+TzTX1teC
	 ueKFrGiaGlTgWW/1kairZ+bKX6/3ogttyJW3S4MqobmiJAlvGgDiTbin2ocZbDUT0BOSA
	 uAtgWF6+C3SUPDM9PiNt9SgJooHWaTm6q40s4e4HHT8lUa7yNQ+yUNY7XJVQLRqO8OqQb
	 XyfAhdvWB22VRADCXUdoecvn1BXhkSh751ZbVIkRvKjz1TcgyHl2M3EvfvZVQLlbmNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643051;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=33aRYA28kzVE2I9UeoseQuuxFsb4ik3R9cq6P8UfRQc=;
	b=iIE52ERGx5E/myBkg2mtTc1rpWNeqTEHBs43CGFU984NE4E/DQtpIADa+OvonTms8zdg
	 +ZzknNJHa7aolI6QjWQV1/Q4JNmuTVPY359yG7imz7LyqgyNyF7oH0Zu8IVk27H7szjsq
	 H6amONDMxXEgiM8aKIzkrh9DtFPSI8hLqZ6mKblNEWZ0t1PV3joijlnbp5N5b9B6BZHGp
	 g0OSyMgZGRP68/IWxSwG/+VU1qfnhoP6V02ZcIT0P/6WVGErqlRrUTDemBsgvAOHIczRA
	 S+J+NDuO0A/xk4Fujj48AazNjykWdhz+nzu2f5bTMyLYwrNJ38MgLfMhFQW7S8XgzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aFMvmUxu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EA0606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46EA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aFMvmUxu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796643050;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=33aRYA28kzVE2I9UeoseQuuxFsb4ik3R9cq6P8UfRQc=;
	b=aFMvmUxuxsojhL2a8VOjXvfbIPgCbZbY3lMq/QfZA1hWKDGfsmcAH73UZoIAwuZbM9NZnv
	wsjA4Xk7BUpwf6CR8LunNntUdfaf5merGDx15KtqxQfgjqdqpxbfzN+rK7zpzxMfqzbol/
	WMjqnkeNpF5xBUfq6CeND5Kjsiw/hWw=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-633-rk6rGVHRNrGMFkvSTJTesw-1; Mon, 7 Dec 2026 11:30:48 +0000
X-MC-Unique: rk6rGVHRNrGMFkvSTJTesw-1
X-Mimecast-MFC-AGG-ID: rk6rGVHRNrGMFkvSTJTesw_1796643047
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso23408135e9.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:30:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643047; x=1797247847;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=33aRYA28kzVE2I9UeoseQuuxFsb4ik3R9cq6P8UfRQc=;
        b=eFA00Kl/nmGFaEAAmWDF5vyCmq9Mw8iqhLdzrxQDjrQXF33HWnACpryJfPRJUSBhO4
         ncAQIVdEwhgiRRG3l36N9CU3MJUVVMGJzCPuBl1mAQRsldPiBeZLtjee3Whvyk86rJ1C
         hxxNdyL3gjMU1gdS1/KkHLwxeQbuVJBKz4A6dI6vu1qE6dlH4WlH6sVLagrmGTD1r9zh
         ZxmzaIsJXluHehLJWD2g4CnkYjLk3Fv4e30LZBCCsNendo7mVZIT1gNVCMRr/2srC4Ys
         ddLvEha3XPZJ1DktxYL1PH1WhkFjs/Y+mFdZQtvBr0D2I7kZ8KLZbCDYjyh65a0N/FTT
         f0EQ==
X-Forwarded-Encrypted: i=1; AL+hErGOCcGnQD3cdt36i9xK0/XusTuxLUERWrg4ic/xlBQNiiDeM/ezLgFqDXEZ0vuOMKblnorthZRFKj/X8J7BAG+/LKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UfjOAI2M89CHr6DemSR/zt2gVYpuD6b8pHqsm4geacf638Ird
	6OoUtZQdcWdIEvCPa0jZ+Z1mJeXYzOaIjLZKA/Mtt8Zo1S3FuL5CHA2dws//ByUurU+ajnxEF+C
	QVzv0X+kdNwVQCToT2h6tkc4PVZBXK8fO/ObsIHytZvsms8xzZl6Ain6enU0hvG+PNmxMY8d9bA
	==
X-Gm-Gg: AZFdTZdu2afEwOd7Sxkdtl/zziYdlh976T2xRn8FkJ5z8TIJ/DqdXiHCJwpU1qbQONU
	lji1wffnZD5RqHbMaDYktMc5UThKeRI9Sv4BLrJt+VNyTJdlpVB/TaErQP0KmXQ5tO2vSSMgOHu
	724C4lkkTkijKVS+aR+V7uN0q98C4+u3ZxoyPsgSjCKNeSb+ylNIBAQkSVC73L5QgdETwWUkiDO
	DTgA7P5zoMjNgg8VC8ppsokPYma1gyt9Y6OOkysF6ljCFlr3UdEQjyjVJsa+IYu9BGQFA00FvAF
	FgIjKDNUTNpE8rG3iSRLRhp68oMENt4g9fydbDEa4o/6Z7cwplmVokO2G2rNDEdfdq1/5wCLCWz
	E+z+o0Bps9NDSRigr9YpGrCgmYcMVWjDOALGp28oTaZ1x1I/hiIFfRtPNwDoA2OjXacRGgiY4Oy
	3ZVw==
X-Received: by 2002:a05:600c:3d9a:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bbeb6eede6mr208516395e9.3.1796643047409;
        Mon, 07 Dec 2026 03:30:47 -0800 (PST)
X-Received: by 2002:a05:600c:3d9a:b0:4a2:5267:3cd4 with SMTP id 5b1f17b1804b1-4bbeb6eede6mr208515835e9.3.1796643047081;
        Mon, 07 Dec 2026 03:30:47 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm316646515e9.14.2026.12.07.03.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:30:46 -0800 (PST)
Message-ID: <d564bd3195c5199cce78144001a211c9f8513862.camel@redhat.com>
Subject: Re: [PATCH] rv: Fix BTF confusion in rv.h
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, linux-kernel@vger.kernel.org, Steven
 Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-trace-kernel@vger.kernel.org
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>
Date: Mon, 07 Dec 2026 12:30:44 +0100
In-Reply-To: <8733sayyrh.fsf@yellow.woof>
References: <20261123083709.62502-1-gmonaco@redhat.com>
	 <8733sayyrh.fsf@yellow.woof>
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
X-Mimecast-MFC-PROC-ID: cMbl9-Yve49Jcv3QxfpIFeH_nWB8SRgTg3w0msUMQGw_1796643047
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2026-12-06 at 20:50 +0100, Nam Cao wrote:
> Gabriele Monaco <gmonaco@redhat.com> writes:
> > The private rv.h header includes directly the private ../trace.h header=
,
> > this brings a series of unneeded dependencies and, if included with
> > da_monitor.h, may cause failures for duplicated symbols in BTF (namely,
> > the events symbol).
>=20
> I presume this is only an issue with the BPF series applied? Should we
> stick this patch into that series then?

My bad, I should have dropped a link, this fixes a build failure in [1].
I'm going to send both during this merge window (you can see it on my for-s=
teve
branch).

Apologies for the confusion,
Gabriele

[1] -
https://lore.kernel.org/lkml/20261127113609.650286-1-tobias.schaffner@sieme=
ns.com

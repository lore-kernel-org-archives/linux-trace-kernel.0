Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240936;
	b=AnCyu4q8XxiJb93k2D/+Od4fC2HG8Z+NvuG3L/81gD5wJFNZ/AYwr2wglNm2p45ymMKP
	 9Sy8SUUaETW9qJLKC1tKwSXe0vVUfqZ/Hgfr/EBGgzwpCrKZTVyfPbMtIJthSjxpRR0C+
	 swfMpoxaYOW8TBNzvmvf/1AvmGbHiD8HK0zI7x4uF6wvXiOzgexClSTwgDnqeRc6xRkK6
	 NlaF0VRNUfeJgweNEswqTVd20a6VVSG5DLCfp5RzQelSfE3jbMyIKyt48ei4oOVZZBKFh
	 fRkS5HsSl1fk9JB8s7WFKS6ao6KrOLCu8bhzxATjJFeI5bYihLJYdw+TMJx0NQXv22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240936;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
	b=Va+fpYwJ6sBv2spPfJw6Xj2PB2OPkFQI6AbrBLtDkWPX9QK7g9xi97nBwUcM4oR89eNj
	 fvSkQ63xlijwFGAd3iRp5Nhj0m5tyJiIz061ND1GGhPdapwe61kmeqh0StIzyWSMjUKir
	 emFRokJCp4cD2SeW7bgiCQBdWcuz+s62TRa0JUCKeHtK1+7WNyMvR4HwV7exbaw6/O2Zu
	 LZPRisROa5gxSiIyT+CKKwk4PZLLqE4S9iGXfbWRJI5cEwRxt63w5VyeLaiVeZb6RY5YN
	 nvdcGTRZZrSLmCZYTrOi9RCPrGAaGfpp0ifhN6wLdCOPLc92zwF2g2qzkuO3TljgpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e66Psb5L;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803F0606A329
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803F0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e66Psb5L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797240934;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
	b=e66Psb5LFXUKaxVbXBXajn9GH7A5gYLwTQ+4963a8L4b9UZvKx/YWSEDlwam5fDPk2dNWr
	QQ/dAf8xxiljUWMeLPaxD/5PX/E08LcvrBX8dsWohrO5M/e87wLGnRVJAn+HHmCOF3QWQ/
	nwIq1ZPmpeEch6v+jL/VKQ3Zb0pFXIc=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-116-xBXqr05cM-69gRagqjYzbA-1; Mon, 14 Dec 2026 09:35:32 +0000
X-MC-Unique: xBXqr05cM-69gRagqjYzbA-1
X-Mimecast-MFC-AGG-ID: xBXqr05cM-69gRagqjYzbA_1797240931
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4915ba023d4so1825012f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:35:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240931; x=1797845731;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TOOc4ViI1qowgZ82+i6npolBMiqMyA/876dXEXMOJqk=;
        b=Xj6KX3KPQ7P6axGkuo5YHveLWBhM9GswWAgKDPS8I3npwHMtpOR76FqkcuRTDg97nc
         X/eaiOxGpZxU2uxS8BnrUEjjCZSXE3xOVhFu/v3zghJzscju7+u7T0t9rkr+pD4IVMi3
         BimUQFzuMQTCImPOVpyXnMAfZVyUeK4OXvO0elJiwbxX9NhdfUrzUZBd3tnR5mnF1ADr
         h+vgwpEw0U0wiocb/L45gMk/+cl++G9ShB8Or/o3Csd6jMtzlRwDdGOcs/qhKerRy/5l
         q5eBnInze5aOr6oJUd2GzbysmWS19hOC/tp5Mu7RJwIaag4FA2JEmSF14UTcRBd9Cz5b
         sA7g==
X-Forwarded-Encrypted: i=1; AL+hErHTNoYJNIgal/Ft5FjTQTrHZDI5VNZo1eK0WHClrbPvtZArPqFBoo+xg8lGPbisvWAyIXSFfCU1M648fAXhh1NHiR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyL2Sno76KRA8plHwBIiygmsSPPYW66S5K2/vkTaZQxAyUtRtd
	+TfqkXgM+mLAgnreaCHOoV/tDq5zfYEIlHrYxrJSz2kgSjtx3KA324S4QBfzzXmW50nD5YxvmPq
	ds3PAIE8wt7IGPS10rq9pDi7gKxRLzbvYjUb9ueXObAxBXMNBWeA8/qqkCnBY5cmwbcuIB8/dPQ
	==
X-Gm-Gg: AZFdTZcTCagb1FMuaYmy1evVBeh+9jm/Jd68kAfMn5dyLQBhBgshPmIawB+HEdXgmmP
	Dyyap9Ab5SS2JxYi/eCxHpLSr2Sf9+4TCfbWxwd34UFnwKNBXgNWkoS6LsWwytVN7L8gHYseMjj
	qDgjAKSZNqjF1ZbYiV2npdP9yM7QhX0WOvJhpfih/MlJjWulK7YSNXJZ2cdTgiGlZtGS5SdPkhE
	01lTIgwyVJsDb+unKwwhnkOn4MVWnHjPjV1iOdCidGuAL/f5ssdrw7WdnNL2SP7TrdVtCgG3qN8
	X59g0NU79Vleqj01bLIgzm4YPMcvF/X9h9HuezQfmiBpdKVOBswUkBitz3PCvEYA65Xac/JlodN
	6Pojcmh0FHaMAzBuj5Dv/pDLi9ny5xLgdvGI2PhutmRoIR79Erd0KUQRIvBxiYe8z9wRXt7IPrY
	Rc
X-Received: by 2002:a5d:64c8:0:b0:4a9:cbb5:803f with SMTP id ffacd0b85a97d-4e4e78f33e0mr11562433f8f.37.1797240931384;
        Mon, 14 Dec 2026 01:35:31 -0800 (PST)
X-Received: by 2002:a5d:64c8:0:b0:4a9:cbb5:803f with SMTP id ffacd0b85a97d-4e4e78f33e0mr11562403f8f.37.1797240930918;
        Mon, 14 Dec 2026 01:35:30 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2fdf75sm9359518f8f.15.2026.12.14.01.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:35:30 -0800 (PST)
Message-ID: <c44a417bf01b89ad13819d2b4d5cd08c43f03a41.camel@redhat.com>
Subject: Re: [PATCH] rv: opid: Allow self-wakeups with interrupts enabled
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>, Masami
 Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers	
 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 linux-trace-kernel@vger.kernel.org, 	linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 10:35:28 +0100
In-Reply-To: <20261202021108.32564-1-kmehltretter@gmail.com>
References: <20261202021108.32564-1-kmehltretter@gmail.com>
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
X-Mimecast-MFC-PROC-ID: JnxX6XAoEu1BP7Uy4Umf_FgvTvFXplbtHp0Ilk3OS3M_1797240931
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-02 at 03:11 +0100, Karl Mehltretter wrote:
> On non-PREEMPT_RT kernels without threadirqs, the opid monitor reports
> a false positive when a task wakes itself from an inline softirq:
>=20
> =C2=A0 rv: monitor opid does not allow event sched_waking on state any wi=
th env
> irq_off=3D0,preempt_off=3D1
>=20

...
> =C2=A0static void handle_sched_waking(void *data, struct task_struct *p)
> =C2=A0{
> -=09da_handle_start_run_event(sched_waking_opid);
> +=09/*
> +=09 * try_to_wake_up() wakes current without taking pi_lock, so
> interrupts
> +=09 * can be enabled, e.g. when a timer expires in a softirq on irq
> exit.
> +=09 */
> +=09if (p =3D=3D current)
> +=09=09da_handle_start_run_event(sched_waking_current_opid);
> +=09else
> +=09=09da_handle_start_run_event(sched_waking_opid);

Mmh, so essentially with threaded irqs, your new sched_waking_current event=
 is
the same as a regular sched_waking, but you're allowing a new state that
shouldn't be expected (irq_off=3D0,preempt_off=3D1), right?

After a quick check it doesn't seem you can get if a non-PREEMPT_RT kernel =
has
threaded irq active (force_irqthreads_key isn't accessible), but at least y=
ou
could do something like:

=09if (p =3D=3D current && !IS_ENABLED(CONFIG_PREEMPT_RT))
=09=09da_handle_start_run_event(sched_waking_current_opid);

Or even, since that happens in softirq context, couldn't you check the soft=
irq
status instead? (only on that event, softirq on PREEMPT_RT is pretty much t=
hread
context). Something like:

  sched_waking_current;softirq_off =3D=3D 1 && preempt_off =3D=3D 1

or

  sched_waking_current;in_softirq =3D=3D 1 && preempt_off =3D=3D 1

Thanks,
Gabriele

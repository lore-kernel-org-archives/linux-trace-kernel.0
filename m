Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932920;
	b=yd69ebK0usffri7RwxPgNkLVHld34Z+Ltpp1cFmMs7HS1aWgmcXmVkARxTtS8WiiMYzq
	 wkh5rN7595/Y1Dphe2SJhFK/2/mf9V2V6SiHLArkUdMGK2jUExk+RZ5xziNcRrQ9SblH1
	 Xzbl72K6VjselnGVbIQbfWKSQX15M2S2zMe4WK5PxVHVZUzEDN9g5JSMM2D6+dQ382IdI
	 Fb4BiyqK3qLm7yxoajwtm+DJdIVSSb8fMwqBIY8Yu3X+kU6l/o1PsVnbaVGmHNSf/vtPT
	 Np5W8nqkfQ5k0LcSIoXJXFL1mlKtv8gySHQx3K7tppSVcujkwDlVLxCyIc64tCY0Xyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932920;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To:X-Mailer:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=b3dxxKsbyt7WVs9Ctsw8h3hzcafe5dXezTL86DJbrkI=;
	b=DCgkC8+omNGOrxC5Q11zoWbqd9GGoNVxSRn4FG1nQrdmE3hrR5ugy32gbIZ3g5FN9uN0
	 17thBT7MYSvUsEdAB6vyMvBsh4q0nBpHUxVgNbkLiUudGcmVewgyMlRGLeWzMryCvFkQk
	 mTgRi998MhugXEyDW0WVSQFWctGcvjNGuNS4fVRfQLlgkBm2A2fkPBb5bt9CFdPU00m3W
	 ba5wkwjd/16h5+puWgAF/CRRzA60Xcsad9RO5rbqTE4VOKg97FGduqnuVukEc6vdkwTXO
	 Fw4xu2m6dyEbhoVvC8kw/hRD2gDo8fNQswOvcty+diY0KZXPtK0Uf9/XdFXlK+0ar+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D32gwT8z;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D212C606A6A8
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D212C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D32gwT8z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796932918;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b3dxxKsbyt7WVs9Ctsw8h3hzcafe5dXezTL86DJbrkI=;
	b=D32gwT8z2W4h/xE9XL4wZAfW3xC5TVJIiAbQ93uglHOdCbGMxeolYWgYWsJc8jB82g6AFP
	ZGax0V+rlBHLIEqV0uQZiYoGDbr2sl2fVQb1ukiUdvuCD0WTKntjQZ4Sd0I0S0KYT+QdsE
	jooJWMAsfoVPCzHztgMBycd7WiWnD/E=
X-MC-Rep: binary re single
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-61-wefWY4eFN6ieHgfBlwBqvw-1; Thu, 10 Dec 2026 20:01:56 +0000
X-MC-Unique: wefWY4eFN6ieHgfBlwBqvw-1
X-Mimecast-MFC-AGG-ID: wefWY4eFN6ieHgfBlwBqvw_1796932915
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so131676eec.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:01:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932915; x=1797537715;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hy2xXJPBcz8OK+OWlf7pkhuU0N2ppqi9PFiWIMFq3xA=;
        b=oEy/AUUaI/kVLwWdDnRsVUoVfmiI4YeIQeTMsba+CbsPZ6Sv5i/kUDR3etXvnZSuKB
         ACa9pgNBrHsgmUuSAFALGgBP7HNWNdFeaJK0GW5vvFuRFubHsr1EauHQy6UQeMrHWFxr
         sZpyZmOjlXMHdFGmkTrwJGiHOWMvNUK/wR+jTRS6lOOIS06U6ZQh+6V4WIVMSvJPO1g5
         oSyoj9IMnxsPyNakBnKgRRRgBH82qx3YpG2CPr8f8arlUcphAeUcfGTTytTduEB8rxb6
         8YRWWFrAnkxPgl2VMQEWxIOJhQYr5lbDynChZygTrohM1IdBGs88ksXV1x65AxkNirwg
         MJZQ==
X-Forwarded-Encrypted: i=1; AL+hErF4k6t2/nGoapsroHuXeWykm7D8V8qFK1IYyhc+gY7Ph0ySI20h4cBMTlh9h9c7mFn7gMRRNCM0fDUC3ifDWXRl5UA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHInHhHNd5LDOk6Arwri6+ebH3QRNuhMPyYUv7nBXzo78P5BJTE
	NOoTMO/8tot8On/rtcGz/RoiBZkAf8q1OqLmzQsIJOIFPFKVM5MSkxRgVQfG7vZSzWKpFHA58wr
	Uya+GsVGV0COMeV3Au61/7qUjcURSP7VfJw4RElyL7xbEjTKSmawcbXbmK2ua8osCSEdfoTb04A
	==
X-Gm-Gg: AZFdTZcEzpgcH7IKNhhC2IG/lyWLJho+uApb5EO4q03JUe8X0y5DWVnR8HK/Z9GH7Nc
	GMUjU1lWgsq95JgeK3JUgmPTEJIeiBUTW09FsDwhJZMV6LheQdRIbbRxZtW7PY/NADsshWEXNz8
	DG00s+yAaCfFiAwzrlzf+PFM5tv6NgFVYaxBRov0ujA1QxBA8sxHlOXTF7xpCtRDHKRas2X41Xl
	PR0BKFlmvwEn6hQmC85fCFwhMGlXeI/Z0f4pF6oVQiSLVlYCLyTpKXU213w71IO2D2wylpxwomV
	MnPgfrMu1OZL715wFabfHB8Ly5HvuPBHjjDB1/65d5DiNhyF7NfOr4cG6XMjTOdjqIqlgDt/9/j
	ICsrSbpdMWr5wT28t2mGWkwnugwoChhKAVtnflu/fB//J0ZlXZM2bvJZj2QjAYXjVc/yM
X-Received: by 2002:a05:693c:880f:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389e39d633emr93356eec.4.1796932915093;
        Thu, 10 Dec 2026 12:01:55 -0800 (PST)
X-Received: by 2002:a05:693c:880f:10b0:386:d466:51f1 with SMTP id 5a478bee46e88-389e39d633emr93322eec.4.1796932914402;
        Thu, 10 Dec 2026 12:01:54 -0800 (PST)
Received: from smtpclient.apple ([24.5.221.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e3558c7dsm444075eec.11.2026.12.10.12.01.52
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 12:01:53 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
From: Derek Parker <deparker@redhat.com>
In-Reply-To: <3fd65f55-2656-4c9e-83bd-d0036ab57e13@intel.com>
Date: Thu, 10 Dec 2026 12:01:42 -0800
Cc: bpf@vger.kernel.org,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 eddyz87@gmail.com,
 memxor@gmail.com,
 tglx@kernel.org,
 mingo@redhat.com,
 bp@alien8.de,
 dave.hansen@linux.intel.com,
 x86@kernel.org,
 mhiramat@kernel.org,
 oleg@redhat.com,
 peterz@infradead.org,
 rostedt@goodmis.org,
 linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Message-Id: <D84DC964-B60D-451F-B9B0-F60D2441632B@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
 <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
 <0C0F079D-5C75-4817-930C-FFB061A35426@redhat.com>
 <3fd65f55-2656-4c9e-83bd-d0036ab57e13@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
X-Mailer: Apple Mail (2.3901.100.1.1.12)
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ztzsA3gRkPKgQQ9EvNXWUR0ze3JBM_TYzCGtpVrpUKA_1796932915
X-Mimecast-Originator: redhat.com
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable


>=20
> On Dec 10, 2026, at 10:04=E2=80=AFAM, Dave Hansen <dave.hansen@intel.com>=
 wrote:
>=20
> On 12/8/26 17:59, Derek Parker wrote:
>> Sorry for the mistake, and huge thanks for the quick review, which let
>> me catch and correct this.
>=20
> I'm curious, though. How did this mistake happen?
>=20
> For you, this might have been a one-off. But maintainers right now are
> seeing a collectively large number of these kinds of "mistakes".
>=20
> I'm wondering how we might help contributors so fewer of these occur
> since each of them takes valuable maintainer and reviewer time.
>=20

I had this original patch series around from utilizing an agent to
quickly develop a proof of concept on the idea of reading floating
point registers from an eBPF probe for tracing. At that point, I had
a script which would send the series for a quick internal review and
sanity check of the eBPF side direction. Once I eventually continued
to develop past original POC, removing the obviously wrong FPU /
other low-level code in favor of simply using existing higher level
functionality already utilized by PTRACE_GETREGSET, for example,
doing more refactoring and cleanup, I intended to send the newer
series out for a more formal yet still internal review.

I am a new kernel contributor so I was wary of formatting things
correctly, signing off correctly, and essentially trying not to make
any faux pas which I clearly ended up doing anyways. Due to an error
running my script to send a newer patch series for private review,
the wrong series was sent out for real. This is my first contribution,
and as such I am building the muscle memory of sending out patches for
review correctly, whereas typically any repo I am working in would
have the flow of pushing to my own fork, deliberately opening a PR,
etc... Not making any excuses, but I will be sure not to make such
a mistake in the future.

I appreciate that it takes time to review patches, and with more than
ever coming in lately, there is more noise, and I'm sorry to have
contributed to that. I should have caught this earlier and sent a
reply to disregard as to try and prevent the wasted time in reviewing,
as I would similarly have closed out an erroneously created PR/MR/CL
to indicate it was abandoned.

I have sent in the correct patch to the correct set of maintainers:

https://lore.kernel.org/bpf/20261209182601.2492487-1-deparker@redhat.com/

I'm wary of filling people's inboxes with even more noise and replies to
this thread, so I will end again with yet another apology for the noise.

Derek


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217176;
	b=UWwk4oHoRLmi0SLAytwrR7LtiHHEtCJzGiudDyYTPuNt3j7OJ5qXDwbetFHNkqOYbJvS
	 Z4DPw17b9K+YzhDnkmZ8Cjnx1tFe0QO2l6qDqX7qMxDNbPdOGkMjP84WLW1iORz5WomJq
	 888C6sekDXkb5tvtmPFJD01FWBmfFeZT5rE39psOxt1833pOEwjVyKNoDsn2yb9yttJz9
	 TWnElRkeJSG4WdLLn7lkvpky8/ic9phzvuaVXm6qAC6NGCgOidGf79fjwBrXb2ovmOgHT
	 gG4bvMtep3lEidcolMEwJl6+qAwIrLw+RD2ySPzxoyREyaD92Dn+WHOhJYmoiBeowTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
	b=3sb9On49LfZ4f/Bk+wg/nOUloE0G2HSa6pPea6WKm9/Ouuw7bVUnFbbUFI4sfllG+aki
	 8DV9e2QplYwlZTYG2XC5nBL/PhSTYxDO7JaQfFxbrCKvXopUw65Plp0tYAJScdHMVVY+A
	 mIWPjB8fR6Yd6ONC935cZaY7h1G4HLCs4yjAvrYUlT3uBZ2wYkZp9rIVDnN9MonMoccMr
	 LkHSy9gKurWc0Ra09ztkjdpONkH7Hjvl3hZyvabGb8AlvZTnS4+pI27FVvqy8Uij4neQC
	 yKYasNSX0UQHvwQBHMy7F8Sh54G1icdY3OTboJD6AUhCljOMXVB6rsZ2XG6pliM7NBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Je8fFDTV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3385606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3385606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Je8fFDTV
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5e346b658so5748187b3.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796217175; cv=none;
        d=google.com; s=arc-20260327;
        b=fgD/2vW3ItD/XKYmEl50WJfpWSYqNIAmtJ0XkU2BqosxmymAzBaV3DyBq/ZblOEils
         7H3RnMdil0qdm7zmyxVHtN3+RV8/gdEQY7g95Z4aPgS+L1MSFLPs6L7AeFy0yPcstuiG
         0LqAo9GhzmSvH/AUJD9vxGAYd21S4us5KoksKPl6XacdH7uApD6t1rqjwwQupFMZBYz5
         S1VJNlHj5WXSV/V2DHl70/91R2wLXJM0n0Xv70Lmgux9Wb/Smv6G/0JPOFR2NpuR7HL7
         N7etQPOXqRzwpUGBK9ToDrrMCeOwP7QY6lOAuX7L27wYQhVB92hKUNO/GdXvtSeaP0D0
         4Ksg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
        fh=v7esF3yG4wAs/XBDQl2HFIkGRyuv+r7hA9idqbjt3EU=;
        b=DAUELFKujafdaG2KRCZ3fvIJK/LZHHo1gfzv46ZNPAzNi884PXq330A1/NusTkdNlq
         F6nmYUDQBIvXF9Q83EDgyEwZYPyjytxT/bVY+PeLoxzvvXTZzP+R8gmcrCSKsmPMo18L
         z/JZwLJKyesD4kI2JNv5PkHSyL5IIo+dQom04FtFc8CRRGw0J624BsjLZZpx6Kn/oGAv
         hme/Rs8cU+Tc7n4pxlM/hPa4kDrISTDv5Lr4p0aeWuPtj8as7BHvHI4K1lw2VRiG/3Nx
         F9ZwRi4deQ/NCeQC7yvcNQOWdBC4Y/f2GJXiWS4oiFGB1MpLKMpAsIya69rvGt9Ja4u8
         UqlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217175; x=1796821975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
        b=Je8fFDTVaQ4zVRmzeP7O3jgXs1sZ3Cuj8kyo3b4cRHzNZABjiVGkfEbk85Y0jwvJFR
         2Dhj1ODdHoDFTYlTHYXpXbyrdYxLEc5N46l4DAqSs4g20n22pSdSW7rTqOTmUdSYoHAq
         9zUbqt3Dnn9ywkQwY6uiWVtagF4shp3DDA4nrv/pzYRF2vbfwdGxR1xsOIim4O5/K31J
         6p6RRKLOp8SR6jUvD9mILFWoiCAIBQbovpHXwyR2K+O4R4FLDuez6i4hwVxmLelSHuh8
         6d48Z0LTE5do/2QFEbgu67xQBK5rVX5DSEItz+v/O1aGWP/yGS06Wea1K7HSjsJ6ePqo
         r5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217175; x=1796821975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dw83R2HLUzipvrSnB7NOSRT1cVwVxkld5v+YfQiPCBU=;
        b=qW7xp6M/Ebv0f6jj2/kRTpceuLvLkAHVIA+k5mgIASQDbJxsFtIFNjLL1TFyLA+UNj
         KdAg8faKWbWxRwGectCdMhW9G1cfviYBHNZmKzEBGnEtFLygavzq8fMDICuovBhSdtCW
         HgMCncmKQCWD3akTgzgAKgZKYFL3/J9AmXWL/1GeNYTrw+9HuJAXtmh52Q6KDEXVGPbI
         cli9rHm4JwIZTEhJmCPB28gdIjz7OdxKdM8EHDnEnKjjZH984ezIyayib7eFbYdqNqFK
         ZAvBBc0Qlo9FDZUyHhnhAwgXAyWRdeB8+m0548bK/0kpKD7raezlqk0NDy9EiH2NCE25
         6nVA==
X-Forwarded-Encrypted: i=1; AL+hErG/hLuPA2plIUdC02x+jBpp5exD2+/Yp3McPnozU7CygSJjDd7bMQfB1KLSAE5WqO1woY2sgeka1Jwt9svx0EAg5XM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UCfurZ2YSgid5qp84d8yFTyfXr3kIAOUq8pTCt3kEdts/ksex
	aDRXBF/8s/01aKepijlsbAg0KE9c27U9SZPmw5EaL7//c39q7GMyVzd7qK/By498TDzT1B2Nozg
	E8cxMSgXAXn9y/AtzWohPPYgfW5rZ6Jg=
X-Gm-Gg: AZFdTZdCvls5pKik2KxiZV/gT0IV6P+aD4L8+TrJjakoIQ0v6OmCVIZeatnXsACfHQw
	8SUYfliZAH5erQ0sofmpYuKWxrY6cYU5u7f4LAUAvGVTiDPPUV5f77bd6QSpbX1302wo39e8KL/
	PonJPTWsjuIWtLabzq9gasCw4FG5As69Nsuzub0UYiED3lNfcxoRtvrj5qAD4rJOOkD4vCS7kpY
	wstC8L9gg4CDqTDuR0EMbRQU0xbVWY2GTFY4DV+XQNv5RxL6DYji2aWnCo4zEG/Xj5w6tf2K04J
	km9nqybqZciuyAo/mBA5ON6OMk3qMZk7T8MifrtlVADfflbWdNe5xjU+/wlGHp7S4a0nZMS5SIL
	rJv2Gh5O41htQntHl2GGBqgpjArhf+xjq65GjJE1AsrXwjh0rcGK2u+6z7lTt408iaN1WK++inw
	zmeMiyH8V3ezKpsoWaM+YjyZKIQzPQlI456MM6pOQyzzeP1KZEQzrlOhYGG9Np2zhU2iSg
X-Received: by 2002:a05:690c:e246:10b0:8b4:f24d:b6f1 with SMTP id
 00721157ae682-8b52043cdf7mr137152267b3.16.1796217174733; Wed, 02 Dec 2026
 05:12:54 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128124922.3900189-1-hanguidong02@gmail.com> <a576ab33-c2c6-4cf8-b5ad-fd99b2b9abff@bytedance.com>
In-Reply-To: <a576ab33-c2c6-4cf8-b5ad-fd99b2b9abff@bytedance.com>
From: Gui-Dong Han <hanguidong02@gmail.com>
Date: Wed, 2 Dec 2026 21:12:41 +0800
X-Gm-Features: Aa3M54ojw2IY37vMdKL7bZ0vcWxTrZk2-WhNA3Vu9QycKbtWeuLyTa6O7SehrIA
Message-ID: <CALbr=LaOMuba+oQ6W7A93VBJB+wSaV7knhL2Axvgi-ao9n6QJw@mail.gmail.com>
Subject: Re: [PATCH] objpool: fix missing acquire when reading slot->last
To: "wuqiang.matt" <wuqiang.matt@bytedance.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 6:28=E2=80=AFPM wuqiang.matt <wuqiang.matt@bytedance=
.com> wrote:
>
> Indeed, 'obj =3D READ_ONCE()' could be re-ordered before the if-branch. A=
nd
> smp_load_acquire() can make sure the correct order.
>
> Has this issue been reproduced on real hardware? If you don=E2=80=99t min=
d sharing,
> what CPU/architecture is it?

Yes, I reproduced it on ARM64 (Apple M5 Pro via QEMU HVF with -cpu
host, running Ubuntu 26.04.1 LTS, kernel 7.0.0-43-generic).

Using a 2-CPU ping-pong test module (2 pre-allocated objects cycled
between CPU 0 push and CPU 1 pop, checking whether the popped pointer
matches the expected object for each round), the unpatched code
returned a stale object (2/5 runs failed within 200M iterations, 3/3
within 1B). With smp_load_acquire(), 1x200M + 2x1B runs all passed.

Thanks.

>
> Masami, please help review and include this patch into your patch set if
> it's appropriate to you. Thanks.
>
> Reviewed-by: Matt Wu <wuqiang.matt@bytedance.com>
>
> On 2026/11/28 20:49, Gui-Dong Han wrote:
> > __objpool_try_add_slot() writes slot->entries[idx] and publishes it wit=
h
> > smp_store_release(&slot->last, tail + 1). __objpool_try_get_slot()
> > checks slot->last with plain READ_ONCE() before loading
> > slot->entries[idx].
> >
> > Because idx is derived from head rather than slot->last, there is no
> > address dependency to order the entry load after the slot->last checks.
> > On weakly ordered architectures, the entry load can be reordered after
> > smp_load_acquire(&slot->head) but before the slot->last checks, reading
> > a stale entry from the previous ring cycle:
> >
> >    // Initially: head =3D=3D last =3D=3D k, entries[idx] holds old_obj
> >
> >    CPU 0                         CPU 1
> >    -----                         -----
> >    // __objpool_try_add_slot()   // __objpool_try_get_slot()
> >                                  head =3D smp_load_acquire(&slot->head)=
;
> >                                  // reordered before slot->last checks:
> >                                  obj =3D READ_ONCE(slot->entries[idx]);
> >                                    // reads old_obj
> >    WRITE_ONCE(slot->entries[idx], new_obj);
> >    smp_store_release(&slot->last, k + 1);
> >                                  while (head !=3D READ_ONCE(slot->last)=
)
> >                                    // sees k + 1
> >                                  if (READ_ONCE(slot->last) - head - 1
> >                                      >=3D pool->nr_objs)
> >                                    // sees k + 1
> >                                  try_cmpxchg_release(&slot->head,
> >                                                      &head, k + 1);
> >                                  return obj;
> >
> > CPU 1 then returns old_obj while new_obj is lost.
> >
> > Use smp_load_acquire(&slot->last) in the range check to pair with
> > smp_store_release(&slot->last, ...). The initial loop condition can
> > remain READ_ONCE().
> >
> > Fixes: b4edb8d2d464 ("lib: objpool added: ring-array based lockless MPM=
C")
> > Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
> > ---
> >   include/linux/objpool.h | 3 ++-
> >   1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/include/linux/objpool.h b/include/linux/objpool.h
> > index b713a1fe7521..8350302d6e15 100644
> > --- a/include/linux/objpool.h
> > +++ b/include/linux/objpool.h
> > @@ -144,7 +144,8 @@ static inline void *__objpool_try_get_slot(struct o=
bjpool_head *pool, int cpu)
> >                * that is equivalent to 'last - head - 1 < nr_objs' as
> >                * 'last' and 'head' are both unsigned int32
> >                */
> > -             if (READ_ONCE(slot->last) - head - 1 >=3D pool->nr_objs) =
{
> > +             /* pair with smp_store_release() in __objpool_try_add_slo=
t() */
> > +             if (smp_load_acquire(&slot->last) - head - 1 >=3D pool->n=
r_objs) {
> >                       head =3D READ_ONCE(slot->head);
> >                       continue;
> >               }
> >
> > base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc

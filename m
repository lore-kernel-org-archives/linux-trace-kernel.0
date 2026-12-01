Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110211;
	b=TIbyAARbUgH7DLIFeyo4EwPEDaRis7J8Y4gL4ul7+suURKC3nQbU5E1te83gGTWVrp5V
	 cf7E1Rq8H/KnSLonZyo5SwCA2P6uX+/rzfnXPE9mKtm6Nc67foBVDmxy76y233KzfYtmO
	 xlD1t7MZ3DymfWzJEYR4Kn/4iY+grogCCd/NMDm6jyIlUOAkdrCFDlLKAoK0L2g2qnyXH
	 VFowGK3eC/5EU4wN2gl7/QAFmokk2MYsYqviPR7BWo0Efoo+rI+AZhvGN0pvERhuapeEb
	 ImXac5R82D2ig4qm/Fbz0zwUXAbKK//ES0omsvmW8/JXCCskAlymHnsDWNLqgi6bt4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110211;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=dxFUS2e/jkilpvSyewvetZeuVvDrBWsa/vMQBwEpDVc=;
	b=GksZslxmBJmE+zk2JvFeZHjdnP2r9uPbniVZDkd+tP0xD74lQzKMPxslnU9QZ8M3ZZHE
	 g+JJwDsk04MUUEIxoxjGO4vRlBp2qFul947+kchrbaSoAMsPnZVGUjdkTFHVS7jBZ0rXj
	 1sM0olc6GIaDW8rBQLCbTGpp7My8Fd0MqreCZSkzmcKyegbHlJfYq0gGYBV8BGo11NlcI
	 wW1rlP/Msa6fL67GW07heJ7QsdUknjNgofdNcHbmXDJB3CkMKuRTB7ci9rTKQWyRkcjcH
	 RBl1t/6PslBvlOhsloDnjQLJ8k54ieT1rsAVJtg/73pFaSB/BIqPigLIG3+tAPcQs2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AZ1+RU1I;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FC8606A33B
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FC8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AZ1+RU1I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796110208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=dxFUS2e/jkilpvSyewvetZeuVvDrBWsa/vMQBwEpDVc=;
	b=AZ1+RU1IknjTsJV4s7UoCctnFLE0dvlLWE9GlClZPHyXOhu4pYD/QS/xW9k7YOiRDGR7K/
	2s80oaveLRWJoMC+2Ne9T5AN+hv/wDkLK1Dx2abx6NemnEMpbZPagSlJhXxdDtAVbFD65k
	bbIufvSreNkEcG4KrpWoubNZgDxoq8k=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-H7BvZXa4O9-nP8_gawgOmg-1; Tue, 1 Dec 2026 07:30:07 +0000
X-MC-Unique: H7BvZXa4O9-nP8_gawgOmg-1
X-Mimecast-MFC-AGG-ID: H7BvZXa4O9-nP8_gawgOmg_1796110206
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-49953abe51fso81788605e9.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:30:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110206; x=1796715006;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dxFUS2e/jkilpvSyewvetZeuVvDrBWsa/vMQBwEpDVc=;
        b=NWu7yZujm88ZqQVaY6TwKbDJzLKj86BmTM2XW7C2+PLuujeTjgcjXcJ5KwDElwLwot
         N/+MCirAGP8UO70HpmOyTCTdB+LAzqzQrPkb2LGne8/IVJfIAaoA6dr32q6+kW8cMCap
         XBYBH6ETK9MFFG8PUr9r9IXVLjKThLCHUcA+ItsFkBjgxVpi/ih/lLF6r7DmfbUKiaTx
         L4Le529mv1Quy1f2RhyMmoJ3FlT/1E+3TfmNi+hh37YUKNARetBpI2gVdJPpXoX6mXE+
         i6/sOOXw4n9ViUQt3xX3WZ+vRuP3P9fxfh4DiINx2T0PBdhlGCIYAPwB5SNRsa68MwqW
         YbDQ==
X-Forwarded-Encrypted: i=1; AL+hErHrS2wtApGUeUYuvIvnL0qdc1sAmjajSaZs67YmRliZ+ZxSUek6l5aSQ0VRYqAHNssBBDaGSqS/0J/e0XFjEA86RuA=@vger.kernel.org
X-Gm-Message-State: APuU4Z87lRu+suxecezJlK+eFsXJeRNfVsvAy0PKPM8qint1iWhGJ/uo
	jverbkuHTMX1wsexFk3HDBzk0sJA8IT7HixBE7GBCOC9PzlzWdmkRr102DBPm0b0VmEo+6OG6SN
	3si3/Nb2KP9DUmnVPkVty2ltjtatC0xJpPk6KnA6O3Z7mlMnrc+X3+ePaOdTC8224dOL4yEvpFw
	==
X-Gm-Gg: AZFdTZcXDAOlAm6DwUnvGZqBLE1wYrv8eNm+iCgAQ80GkH36McA/1pSrpHoDPMcUVzg
	7TdjdycEbyYGIoiKVzkDEuoasxqm/9fT2EdrtxN9J24WSEsYZdyB7yWnN5rkMUdweWGg3VqM61w
	pNnzUwzAa7WYc064qcypwrgGG+jDr4UN2sMvvy8ev6TORqpbdJtbbgEQNloRV0bwnP6CZog92eU
	w6sY3NtmSks3pr70znkIK7clEFolDkrk88XlGuQrsNz/3uI4Pd58IFsirkMApI8vzxbpyyiQSLX
	NsZm1hEJWpOo1TZ5m+AxyIYTd7FNNOI8msBLL2bGqBgGLMZp7nBSfFoJUqapS0CBE6YYN4M+qBc
	MZmFizKVPBiMK7RIImT8BBACOpWLTnzAQ2ganlaj1xpA8J7SykZX3nZtPaD5kof2JfqK5d7IY9a
	XXlw==
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr695053405e9.24.1796110205869;
        Mon, 30 Nov 2026 23:30:05 -0800 (PST)
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr695052745e9.24.1796110205347;
        Mon, 30 Nov 2026 23:30:05 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90660cb4sm984228845e9.2.2026.11.30.23.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:30:04 -0800 (PST)
Message-ID: <a2ae62be718eb7401d19a4fd3b70a8e54198ec54.camel@redhat.com>
Subject: Re: [PATCH v8 04/14] rv: Disarm HA timers on the storage free path
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Wen Yang <wen.yang@linux.dev>
Cc: Nam Cao <namcao@linutronix.de>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 08:30:03 +0100
In-Reply-To: <20261130044335.31832-1-kmehltretter@gmail.com>
References: <cover.1793900349.git.wen.yang@linux.dev>
		 <0ab3632933008e028855e158b4b978881a2715dc.1793900349.git.wen.yang@linux.dev>
		 <20261130044335.31832-1-kmehltretter@gmail.com>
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
X-Mimecast-MFC-PROC-ID: QPEKrYYb2GCXAJxB-msu6wq1S0_hsshA8bI9defwx5g_1796110206
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-11-30 at 05:43 +0100, Karl Mehltretter wrote:
> On Fri, 6 Nov 2026 01:49:04 +0800, Wen Yang wrote:
> > @@ -607,6 +631,7 @@ static inline void da_monitor_destroy(void)
> > =C2=A0=09 * pending, we can safely assume no concurrent user.
> > =C2=A0=09 */
> > =C2=A0=09hash_for_each_safe(da_monitor_ht, bkt, tmp, mon_storage, node)=
 {
> > +=09=09da_monitor_free_hook(&mon_storage->rv.da_mon);
> > =C2=A0=09=09hash_del_rcu(&mon_storage->node);
> > =C2=A0=09=09kfree(mon_storage);
> > =C2=A0=09}
>=20
> da_monitor_destroy() also needs rcu_barrier() after this loop so
> in-flight da_kfree_cb() callbacks finish before teardown returns.

In theory, yes, but I believe that's only relevant for RV monitors as kerne=
l
modules, since after return they can be removed at any time.

Currently, we do not support that.
It doesn't hurt to rcu_barrier() unconditionally here, but I'd say we can h=
ave
some cleaner and common solution once we support monitors built as modules.

Or am I missing something else here?

>=20
> > @@ -551,6 +553,12 @@ static inline bool ha_cancel_timer(struct ha_monit=
or
> > *ha_mon)
> > =C2=A0static inline void ha_cancel_timer_sync(struct ha_monitor *ha_mon=
) { }
> > =C2=A0#endif
> >=20
> > +static inline void ha_monitor_free_env(struct da_monitor *da_mon)
> > +{
> > +=09if (da_monitoring(da_mon))
> > +=09=09ha_cancel_timer_sync(to_ha_monitor(da_mon));
> > +}
>=20
> A handler that already passed da_monitoring() can rearm the timer after
> da_destroy_storage() clears monitoring and cancels it. The RCU callback
> then sees monitoring disabled, skips the final cancel, and frees the
> storage with the timer still pending.
>=20
> A local stress test with 800 deadline tasks hit "ODEBUG: free active"
> three times in each of two runs with a 300 us delay around reset and
> once without it. I tested v8 patches 1, 2 and 4 on 7.4-rc5 with KASAN
> and DEBUG_OBJECTS_TIMERS (up to five debugobjects reports per run).
>=20
> Could we initialize the timer at storage creation and cancel it
> unconditionally before freeing storage?

Storage creation only exists for PER_OBJ monitors and is trickier with PER_=
TASK
(the storage is shared with the next monitor).

The issue isn't trivial though, since there is no way to distinguish an act=
ive
monitor (where it's ok to start a timer) and a monitor that was active once
(where it's ok to destroy a timer).

I'm thinking of another solution to track both separately that would
keep all monitor types happy, it isn't exactly trivial.

A simple thing would be to store some more bools in da_monitor (there's
a hole in the struct anyway) and track whether the monitor was
initialised and/or is being destroyed.
I'm going to send a new patch doing this, I'll make it an independent patch=
, so
you're just going to need to use the right function in place of da_monitori=
ng()
after rebasing on it.

Thanks,
Gabriele

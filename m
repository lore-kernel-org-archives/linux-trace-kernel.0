Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786273;
	b=4R0C/4Wrhh0H3Gur1Eotvgh1/bh3u1ZwNdHDBq09wY5dysxfZ9X6J41x+9OO5/xlrtLV
	 kPPc/r28mloSbuZmA5vDqLJ8Zg47BN0hTKMGkNNy5wJsElUYhTSn7Huy0AB9zuexv817A
	 +eJS48/VNMXNBQq+A0Zs6x01tP885FtElAwUsfcoxbqaun1bAJb7BeRFpbs3wCatO6rF/
	 jwKF2v2xOeU6hc00kCGJ3FCF7UaSPdDFWwNMnFvX3opIdkia0wYDa0mpmjc/isEWg5pZv
	 kKZpxOOgB//a4LZRIrX1eqjHVdShJXV/Jva32a5BKxZuRUOuYXV2bNwJJAzjl05hS0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786273;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Uhg/hs7gTq1YExRXGnJV/uFXg8UXjTs8Yt42y6bPE9w=;
	b=puONsrDPBKt7BbEbKErFTHMCu6Z+akxtNMPc8HnfQ06PculJzPlpp1/jVdUIn1bgw/oz
	 0CnOB5khAC6bjOT+hXIi82kdyln9xrt5euqgpanvEoozAONrMFfFJf+fmxYvxpkbw5Mtu
	 vJDV+dvo9/Im9IssCUtvk8MDYaJQl7QmhKjCCRePAkYhdEDKMdcAaahFsEUYdT3TNcwaG
	 77cMFy+Ruj/d4P2YtbjKh3KGLziBvP3Ln3Ub12Odg1RXyGqgEmYMvgLcrex4GKxpq3cXN
	 QiW8U66AalUx1PBQZ7lf1KL0fA6OEGtcewCm6t7uiu7HUvW5THCWcNGVfyXDRh5Chww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33021606A683
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 06:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33021606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=xkifyj5u3jaurkndlicech67hm.protonmail2; t=1798786260;
	x=1799045460; bh=Uhg/hs7gTq1YExRXGnJV/uFXg8UXjTs8Yt42y6bPE9w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=V+gZuszH58OJS4MgPhYUyLtZ4TRw38/pT3zbjOMEXGR3hSpBm9Uc6O8A1j86xqRxX
	 8zQgkjWM7q3umBFt2UVKJNVuu2ReLvnDdT6bqI3Q4pdPhIOE2q5Hsy5U38OIQDo9n8
	 Kqw2P5L5q4AbHEIT8Z97+WfKrAKuktym6j0R6hGu7/dll0jQODJfQI45jdgKKzv0PI
	 D8ZsQBKuBP8JWXTCjAacGDJuznvQOnOMUpnbr07GDp6ow/PnQn7Pdf20y9A7ik6cMV
	 y/P24AoynnWq6vKidmMsVkbV86z1QTA+G/B5xD4/33vY1yI881H+1Jh0QiIpAIl3yG
	 SMiiTgZff06Aw==
Date: Fri, 01 Jan 2027 06:50:54 +0000
To: Torra Sowmya <sowmyatorra@gmail.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] mac802154: Declare scan event template as an event class
Message-ID: <Vv_nKB8UhOsi8l5TiGrig_HZmxS5Kqb10Q7fwIHwfu1wq47C8aZCexWKUcEdMQswZtgoT0tCfGNijdhfL0KsuQXdiHT7PFw4cDiFs9VFDbc=@proton.me>
In-Reply-To: <2dZsgAEv1hiz-iesAQkpLXNRvIQyMwjvKMr-iD4ObgSnRgTveZtpkUMZ-iVFxbAhk6gUU1ZF3feRJDBag3d3ZO5ty8AreQwLjrq-VjFIiXg=@proton.me>
References: <20261231124716.5633-1-sowmyatorra@gmail.com> <2dZsgAEv1hiz-iesAQkpLXNRvIQyMwjvKMr-iD4ObgSnRgTveZtpkUMZ-iVFxbAhk6gUU1ZF3feRJDBag3d3ZO5ty8AreQwLjrq-VjFIiXg=@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 3208fe8da7829778a77dd1cb6c0c377d2215759b
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, January 1st, 2027 at 07:38, Lee Keon-Hyeong <leegun25@proton.me>=
 wrote:

> On Thursday, December 31st, 2026 at 21:48, Torra Sowmya <sowmyatorra@gmai=
l.com> wrote:
>=20
> > Commit e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> > added 802154_new_scan_event as a trace event and used it as a
> > template for 802154_scan_event. No caller uses the template event
> > directly. Declare it as an event class to avoid generating an unused
> > tracepoint while retaining 802154_scan_event.
> >
> > With the tested x86-64 configuration, size reports a reduction of
> > 588 bytes in mac802154.o: 292 bytes in text and 296 bytes in data.
> >
> > Fixes: e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> > Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
>=20
> Reviewed-by: Lee Keon-Hyeong <leegun25@proton.me>

The change itself looks good to me.

It would be good to specify the target tree in the subject prefix.
This looks more like a cleanup, so I'd lean towards wpan-next
without the Fixes tag.

Thanks,
Lee

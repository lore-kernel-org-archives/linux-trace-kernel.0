Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756735;
	b=j8xrClnn5MsEHKyYMTTcrs6Lj3vdnBLygXCBIXGOnUzVXo3rIc8bIT7o8GM4W/3oq7uG
	 d7IxFbuek1Iaknz2YvszEBoUn7zByMtNnr2P45y4gLo610yCkjSUSOjyo26kqqzaLOk13
	 OT5m1pVcq/QZgFZzsU8PoQri3yuzbL5p6IdL2O+ZQbi5asDjHvzi/I6aBJI2/TmxN+Opt
	 QuPipQ1/dGzYJAxkJaEv966ZsSIYWWIDWmqs4sMuLgV+QCoDmYsJKg+wRrausesDSf/06
	 spXJmCpB2TQ9pMvNlBFd8C6SgH8VYCrFzofEJZBL1bIWnxsGQI8adIcBd+bnGj72Wow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756735;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WpSwd22mIXUpdKEDXjk0ElKIV9kVSTrKcw4vs3JyvzU=;
	b=Y4hnOGjyxJVHJQhZc01QHjNo+Gj/f8zHAJZ4SPV33WWQ2E+n4ztHIfD8NSberOAi2s0H
	 UpRl9hS1XY9NXcLlWgsmj8aSuSBq6TtQ49pBJp1feD4kuxofIoXIpkCI7jq2XT0d8Wn9H
	 ZwvUyTCflCCeLZAOlWjxJWX/jAovdlhVkhtjbnX7btntBQJShiXO1KxcMSh/CSXh9UhYM
	 euhxqJYYOk6wkiyFQXEAuBNfO8Acxy3u3PpoqNMzW9ts5AgGSSBJ0C6moxrC7YbFLGzJN
	 QD7j16fBk7+MdD231MtNdvzYcB/GAs+erinEVvr12naeadU8PIOnxvWy5UeRkwkPxlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="UwxKDj/Z";
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC67606A683;
	Thu, 31 Dec 2026 22:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC67606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UwxKDj/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798756732; x=1799015932;
	bh=WpSwd22mIXUpdKEDXjk0ElKIV9kVSTrKcw4vs3JyvzU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UwxKDj/ZgD9FrEYNXstKzQO/YqnAL6uSDVlVH06c4vNxlqmwcz9Et1uJkoCdo5qNj
	 HNy7oeQXAHAkf8H5bIrJO5DUcqqj1rtYzLm+oJLOjpW9QZYls5Hp0bQIGt5dOepDaV
	 VrqttDsN5xjEBIUUWd82tyxpQp0YjQj/heu2EnTQ2BoXIUGsKAN51//H80I6d8P8Up
	 tMPcvIy1urYe0SH4OcuiZdaRRg5k+i8zFlko9l0RdxELuS8OKA5N893r5bAIOgkiAR
	 w5tdY4BtxkoHgeiGRBi9tSOI8Q87NepsoJYQNrGWiFcwRcCO8zjqI4ViSDosvlv4sp
	 QQrURK/X3uPgw==
Date: Thu, 31 Dec 2026 22:38:46 +0000
To: Torra Sowmya <sowmyatorra@gmail.com>
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: alex.aring@gmail.com, stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] mac802154: Declare scan event template as an event class
Message-ID: <2dZsgAEv1hiz-iesAQkpLXNRvIQyMwjvKMr-iD4ObgSnRgTveZtpkUMZ-iVFxbAhk6gUU1ZF3feRJDBag3d3ZO5ty8AreQwLjrq-VjFIiXg=@proton.me>
In-Reply-To: <20261231124716.5633-1-sowmyatorra@gmail.com>
References: <20261231124716.5633-1-sowmyatorra@gmail.com>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: 79f0de198aa8398be627755164a797103d161dea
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

On Thursday, December 31st, 2026 at 21:48, Torra Sowmya <sowmyatorra@gmail.=
com> wrote:

> Commit e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> added 802154_new_scan_event as a trace event and used it as a
> template for 802154_scan_event. No caller uses the template event
> directly. Declare it as an event class to avoid generating an unused
> tracepoint while retaining 802154_scan_event.
>=20
> With the tested x86-64 configuration, size reports a reduction of
> 588 bytes in mac802154.o: 292 bytes in text and 296 bytes in data.
>=20
> Fixes: e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Reviewed-by: Lee Keon-Hyeong <leegun25@proton.me>

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495453;
	b=fWFJg/1z6nBiKLh088RYIyiFiB7Udx5MMHR+TKr4oSBibvQifUHoc7jJIhIJaFe7N0wj
	 zOtynBsr4kt9SYk7qoLoDjIHxSsygxMXzlWA7UdV+uRnXBJFdrBq9HKOgIidPQF95NySD
	 axvkp7AHbsWL6Fvz8eRYnwvO2l05JeeVwxsP+04fkjhPP1aSUkTBMq9ERu3uNjRCKlfiZ
	 9lpLt1NABSKRsKSmMa0Uoi4bv2ldCJyv9N2opNAvTyI0Z3x2tZQlIlQWEv+pDTFHChIl5
	 pjQA11KIcYyTz0LLOok4drgVCZvN46/07xd6c4SGaiHbRXD9THLgHkUfz6qLdHpHtLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iRSzlUmRXhzNPJiwSs4jvUDhBKbJdSpDduKAGJ8gIlo=;
	b=GdcgTIBh1dtpzWlkgE/SZbT9B/KwytED1vZ3y+I6eI2etD752DEBXA2tjfthzaRrf1hb
	 M45wuDpaubD0bCjNsluSmINF3F4VtQGSxsbcYsg3qMXmcLng2Aad2D0LaOYCjM5L//sb3
	 Pit/oWfn9w2+/BB7nbxhhziTnkDpUYjorv9c7G4cyDutUOI3xfiILMvFfOS+B9osQIcIS
	 bPe27pwm/dw04LfauMsBz3CcO9zoYwrgUqnwxJnVGx9BYnDW35eDxKWHFdKSn3WZ3TAnc
	 2gyIlTjpW/4ZLb202mIG6GIacHze2NDfRAkQNOmR+dKyRGwd415eoVaHlDJe6oJIp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fDDbBta;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54265606A329
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54265606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fDDbBta
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso204750b3a.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495452; x=1798100252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRSzlUmRXhzNPJiwSs4jvUDhBKbJdSpDduKAGJ8gIlo=;
        b=0fDDbBta/RP8kFegQJ1aFqdtKsE6gqLvDlOCwuU0CTSDZaePOfwSC1A7N4kQTSgyIK
         TE9gc981oTGharlV1V/voRbwSEMwxJ8kYKCC1yyopwrgD5K4EqQOys+hZjAncHkv8V2N
         45JsIru6c4tpyjbYdpKifg7Vpsa4ebXOMbA4vxFLioTYKZ1jRj8GMQ0O5a/xlclWkuBm
         BFn2juyr2rYapOi1Zneb3hpNB5JKinlGU1vP/I9ZxLpRNdVg10BIh1hgabQtS89A8hdY
         d9HZVmyyAhU3pvHJLYByPdAEeePa0CHi7cxOpEwjfdbdCIHE2kPb4bldYurlV9smyywQ
         eY+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495452; x=1798100252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iRSzlUmRXhzNPJiwSs4jvUDhBKbJdSpDduKAGJ8gIlo=;
        b=SaX24rfzyUaes+Gt/plL1tLMjdqHc4KZS/h6Btb4JwgA8jB9YvBwHKybj3UzoLRqja
         9+Wu5W65ZGkVuEYcDkwcEXj5ZH+M/iLRfDg7qMPx44pDEMyAshTKnjvXlPBX4CmgNHpQ
         Oj6hAPCzr0wUQd9cBzo3snZFh744JRyr9ICzW2RZmGcnoESiWzHJ6gt5Gum/4TwNIZbS
         TT+vpq0inBBOQ7Zv5+Mit10qEsj1LvMw0nXDr4BFIAS0GAeUFLpnCfMm0ep3bebttbhK
         ulSa6kbwIQgd62c+mJX2HAh0QsD7/Iw6FCsMoIkYqRVVS6f4MZVQAM4S9WNNvMFILtTi
         I+9g==
X-Forwarded-Encrypted: i=1; AL+hErHU8yfPZzGN/N7JL526V8MysgrijmfVBP46uwlWACQXeG2QoZ48b1dYmxmqFbUo11mwD2AIGzaAN0Ds1J0C36T88rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr+rQkhqalg7ZCpvsdU8QeoaXPHipNn/QnGIZr2cZ5hr72hbES
	d4aGZtBaWdaoEXTNCFeNiax3PajK02k49jw73QBHge2ILT4WShhVd47Z
X-Gm-Gg: AZFdTZdcLtT0iUln5vXVxi5U3SZH/VaCpMatI8Ip9DaXHHcjZ8/UmM7lvp2wHMPkUrc
	Fi7n9MK2/7t7BghoX8fM2hVtANHLmNEVTk0F6UKvoDlFZ/QMsNNo7WsMSrAg/f8ZL+TsQhjFZMo
	BJDnRAx0ZvILcVQNl0jAAHMBB4cMMTiHM4nktoWXYAaQWy7Yu8CiUoxtJdIqx+ENzWw0XU5hU5t
	VKOw+svN1bhV6SgSpjn/vX/GcwEKQ2BWOosTR16ATMVyMIQ0ohjZ5v1Vv6OY1CVi1UXBfx+yWLv
	T+5N41Mo24dgRxgYOh3kRy7anB/SjtPaOB6UbFTuXSNygNKf7Fm5vL8ttEvRCr0e8qZ5gu6b3Zp
	jYNSYZSbIhZr4qawjOEmhlATSpby4prhpoRzTpVpP8RueRDaao2uiltNpHGgN3nmPG8AMMzAswl
	XwlQNq5Gyunj5zWWWG6UWGBVpkdyiJFG4wlU9hYARbxG7+NvQtF7u8pJOiepl7ErTKCGkTMqY6X
	x/GdSDeI9On+ONsmkSlQ7Jkfbm2dWlJ0D5tC3TB21i5BKg73jXAjXUYXxObT9qSU8XZF3dRIDPH
	OhUxU0lHpmTBpXJpWByXHDKl2Q/tyN+77EmgVd+3HGQQrTjrZxjFwRkbHHdlOkNf0a+hty5k7yR
	4yks=
X-Received: by 2002:a05:6a00:1c98:b0:8e2:384f:3144 with SMTP id d2e1a72fcca58-8f21091ab16mr787293b3a.15.1797495452450;
        Thu, 17 Dec 2026 00:17:32 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm7575907b3a.10.2026.12.17.00.17.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:17:31 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Liu Zhenlong <dragonliu2018@gmail.com>
Subject: Re: [PATCH] tracing/filter: avoid redundant strlen() in pointer string filters
Date: Thu, 17 Dec 2026 16:17:14 +0800
Message-ID: <20261217081714.46833-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216164435.37bfaad9@gandalf.local.home>
References: <20261216164435.37bfaad9@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks, Steven. v2 is posted with all three changes:

  https://lore.kernel.org/all/20261217080054.7239-1-dragonliu2018@gmail.com/

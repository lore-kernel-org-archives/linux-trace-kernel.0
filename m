Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721282;
	b=qcxU+MAYpYB8WAh8DklfmTCy1WM5oE5EYDrbb+KwAlvUPOT/UmqxpOuT9ltVH62JhhAb
	 p8rav8zZw2xahGmLv4wT4wxAuR4uZQCtUII6TSkQk5Tzq4DDc/5ATOZc7SzUjdrQZeInN
	 gktr5bO/x8sYdrKSGOTYRQraiVobDrWt89K3t9PVtaV1E1KHLohwOB+NuioZNv9Q74I9l
	 PWaJQzRrmhIz7fFNaDNooWMz/22JH7XsmBS6P6ChgvIeBslGfhKAKYCngsqTjOnL9PYoE
	 cLMY6QFjTI6PPUmg/iCXwFutxxp1yao/vUg9bFM5iqteRrE2n6+kXJg3RrwU8aZVBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
	b=uVbjwX4iD6qH7OZQmpIhZOCKAlydP0qQfXUzCxbN+7cqwCq68Z+Q4ZWUkJCQKlH3Rvpd
	 tI44rP8aJs2qYsg3/7kHWisrx2LqxMbk3q1jnT1A2r2g/xqEoVaKvdaS7wcC310mWYa7h
	 nCfVq0BzdbnzuVCXKRPj+HaJvAgt5uZ/wVGmep0a90EnKWBxl8vCQ2tDyjjllq2B5SSNh
	 YYkJoohiO7tuTvuELCHK3NXAidbW+UO5C5O7n9YbXyIFAq4V4LYPDjSyfG32WhRskBt1+
	 PikOaHUbhCKmTMSQm4xx44GMze35Iqcx6xQ0kPMWX9Lyo9AIzzM6ZL8gPjcnTzPgUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu5sUE7C;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C02606A684
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C02606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu5sUE7C
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3681901a91.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721281; x=1799326081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
        b=bu5sUE7CmRpmA2hrqGi647RTGEqch+eaVob/i08HxozGMHSOSmG29faUYuK2RGmgck
         T2YgqF4rWBOXmBsdBYvHxt0tuUEX28/SYSb8ZNMFRHxG9USidr1g7XNUKNK+HuI3yF3g
         8ZQc9wOmrdzQj6VHbhPukzWueqdHNitk9eQ229VkZcPwAED6asHeBCiyxLeKlAnZEtts
         +EiN2ppMQNQeRuv+D/YicB/GE/IrqEQWxNjFM7r+tsWEWfpcR3Kq5rJ04Ntf00TP6WS+
         OmFMkKDXZvaJjUbReXhPF/RxfRPIAhrn2SkJUQR+RGCoq1oxlGOkytkp0de/t0wTFkCl
         iVMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721281; x=1799326081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
        b=Q23cT57158rcUXmb9MRGgZaUMNG5pbks8mmgcOwMHco6+7Bv68y1OsZXZrEbbvmqc9
         yw7JuC5tixLDNQETkXJx5br1RaqN6UYjGxh9wvbIbp6N9HrRAU8LU+3qaf1ylmGFcuqt
         9kyWKgzusACu2wsCWJHRPv2TLuqq4gVPsARzSwx1ELpRd1JfV470AmHyPQA/nuXiRF/t
         SBy1qWfsQCvUNgA37XZcZ2ou7mA3BQwSt4GDxgOnHNvwnax1f2nOxS2YQLPJqrVPlY+u
         yRcCHZiARhqi3KTJg27IXsUIVZ5/lnPJgsMM9FiuxfiJleNwBd8Q/XnpLyppAQR94VZG
         kwJg==
X-Gm-Message-State: AB4q+uH4bYLFwLUoaXfsoORu/M0tIrnr3gT2p6Rwq+LcHrfn+S1CQ7Lv
	iMejixhwUOGJXCGPEbL8dyc9l26Ycg8jPjYUO6s1hTbqhlZ0s8XKUfiB28bRqwcJ
X-Gm-Gg: AZFdTZfIoOapgAaD7+jxUURkJhpFIYM8MyS3id8ndvK99pWzXKkZGYnMhJm16kCWkYc
	2vxjZPxCO0uZysv+/1HH6fIiWiHd/m1FIviRxWURiJFEp3dVsjZy1MEDPS0+yCLfAYPhelQirIv
	HFcJwqcfA0tqxN4GXYQ335KOms597g58XlVjpPBgsMj1sDXOJ3ECuMua6jlsHcwyBiILlsY836w
	KTT1vME5Wd93SZVK1jz6cNqtWCUZaRTVtFqp7oGZJH3OBg/YEf31pNmu0XLiKBYaBePeL+du47I
	PZ19jBi5uuF3pNJy/EVY47Ikx2d3U/yNYRqSDzdyRf52grP7ZWGsp8yMxJ5UpeK0xuI9IAjKGb5
	NfNVZKtSV/GIVzmAr6s2KvM49YGJaI7JANkgFvGuaoZs9sYOc9+HSHmcA5hmbPAEt3PMp8iqT3g
	csmM0nTdBLx3nV50YgBngY6kQSuBWZZ1vAOjm2KxjkruaXi5Ps6KmjNa4Nkm/E665T+HKmoXa+L
	JNfmvdmLojJKLwXBdTpGKKnHAx8GEWVLLcpExQ38TQfNZDolyqj1r3E1Wp+CeAjezKb3mftdxuq
	85VOlHYtDwPGyhPDpPVgmc95enzLAM3kPe5aLabD3CYtN4Dx/vpw7pZteMn15Tbbt1vZiAO2AiZ
	RRai5QkzM0naLg3FbSReO2EG21RYOAS3bmzyAeXeF5DZJ/ziofPk2RPRhe7/kAQae3lSAqEl04n
	906vKF9lI=
X-Received: by 2002:a17:90b:3c41:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3bbbb8de62amr22557959a91.53.1798721280572;
        Thu, 31 Dec 2026 04:48:00 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:d4:2b7e:9f2f:3af6:c822:3a9a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm33135590a91.2.2026.12.31.04.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:48:00 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: alex.aring@gmail.com,
	stefan@datenfreihafen.org,
	miquel.raynal@bootlin.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: [PATCH] mac802154: Declare scan event template as an event class
Date: Thu, 31 Dec 2026 18:17:16 +0530
Message-ID: <20261231124716.5633-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
added 802154_new_scan_event as a trace event and used it as a
template for 802154_scan_event. No caller uses the template event
directly. Declare it as an event class to avoid generating an unused
tracepoint while retaining 802154_scan_event.

With the tested x86-64 configuration, size reports a reduction of
588 bytes in mac802154.o: 292 bytes in text and 296 bytes in data.

Fixes: e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 net/mac802154/trace.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac802154/trace.h b/net/mac802154/trace.h
index 1574ecc48075..37bca3383427 100644
--- a/net/mac802154/trace.h
+++ b/net/mac802154/trace.h
@@ -264,7 +264,7 @@ TRACE_EVENT(802154_drv_set_promiscuous_mode,
 		  BOOL_TO_STR(__entry->on))
 );
 
-TRACE_EVENT(802154_new_scan_event,
+DECLARE_EVENT_CLASS(802154_new_scan_event,
 	TP_PROTO(struct ieee802154_coord_desc *desc),
 	TP_ARGS(desc),
 	TP_STRUCT__entry(
-- 
2.47.3


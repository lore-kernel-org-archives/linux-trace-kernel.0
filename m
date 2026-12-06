Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598979;
	b=vlTF58hQYQRqA3hDieIC1OaEjZuk89hhznx86zOZxT1dYFmSzxI0UlUBMC0Hqxzk1GdL
	 Rq5hjVAPW8c72h2TLhZrFN+TN/JAe7L5huD6idwIWROJaHNYVn5ztFtf6wN/tdi5YkpqV
	 oRrFc+DUtkXjXniX779XMoFZF1EANROWZEiGhxNsvloPh8ISXBn+B9E4Xndu0fNtIMSAL
	 QBd5cYWVbFe1ZP0P+n3zB3WYI/r6b7I6c2qxOgb11Rxk9JsN5OYxKvVIkBRgf3ClBkczH
	 FhYmlRy09SYYwYUQgWkhjKF4KPj3KaV1e5mHtGLHu2R7hV8NctnTQ449n7caUnIxULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8R/BhcqvbRV/jOY/ccIN9eL0G28QU74+JInswhVHA4Q=;
	b=GajiN1abbFxHjh/RX2EirMOygdIwrxykTJGYVw37hQLjuf6xpXtkoRuv87gUGDaUdf1t
	 p/ItzhgNJhtzelfhLLiZbVLbvjddW3oDzcCY4BYUAQvA+WjH3ZonYqMDAA7OvRQTSiUcb
	 m69k5T5Vy00gsPij3kvbvt9kwjbFnf90ik+QMYMMNUgRzSj1DCanxj2Qpmk7GJu81Baxh
	 70MlVIhcTDu/ekSsbJXyI1I6IMlcXZB5n5hxnBupnnjueomCCC33I6lJzSJ4s6/ICnp/f
	 sDzsC2E3nIIkQPe7cUEgjBmBbO2PA6BxpzUdnp0Tvm635SMPae9bO46BRffWZsvAKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVbn2Qf+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D794606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D794606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVbn2Qf+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso32520455e9.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598977; x=1797203777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8R/BhcqvbRV/jOY/ccIN9eL0G28QU74+JInswhVHA4Q=;
        b=SVbn2Qf+kTBkq67WdaKVZ4k45BO2H7sOfTSfVmiAw4Oyq1Yub+x0sOzbiOJw5CBG70
         vzhxwP/QLycJ1/qO0m6iabkc68gFyROCDzPJjbiJqXIjmbdkmY+gN4f0vIaRlQvM74gL
         Q0DjoTDxOjnt0qeTEpgJhXXdOXNv/m7AbgBYWtyKBxyY+Hm9KlmfupAHc3RSU9bRprf4
         M33NU8G/pt1nnZV+XrFsVbPTwCAWQl3qR32Tp54yWneBRL9mvZDbh2b9jaLpGO/mZ50F
         kHTfE+Thel024ayJ2xVjkuinKReC0Ueqxn5qSsfkhdy1OESlpt4BhTemjRAgG957NyIw
         P0bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598977; x=1797203777;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8R/BhcqvbRV/jOY/ccIN9eL0G28QU74+JInswhVHA4Q=;
        b=2HccwHMW9Q/m845xBzGjkYo3+xXjJWcL/bPzmUtnK3ZEO7IexOAvynlRceHTidzOgg
         rOwNWAjNs4H6bStMB+R9zylOU47a4oqw3qrGhS5yhdze1QHKREPGMI49T5xx5znI2PCv
         EeY6VQW5zUxkHjef8mPX3G8EaqKEDK7JrRhn+fx4DUGyErpEZHxwZRNvi8WZcDKiJMmX
         kih23OaN29F8piZ3vXdDS0fNV7gJtFFRb9fNuRWNlNvOIU5C2MhJr4qZiHbt0/ZmUEt/
         s+Hy8LvJ6EeBF8/CkPyYV6VUc23ao0slbpzMl/UV7Nb8pUeIvkdxAqokoxr/QF9IXD2c
         VCbg==
X-Forwarded-Encrypted: i=1; AL+hErGgzPwIrPrMeGVY849C4FOIvqB6eoWZp6bMJ8g44fRPY7KHljT4+qjiVDuH+2ZI92XB8kbc0cycn0R4l1Ndt4pyiQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NdcPIw1Or5fHPp5yer4iYmwoTCfImdgJET4QusSCJwGdHToYI
	HcqA+S5o8eGS1UsLc/tWYth4siZNXFkgDbs5Qtf75Ty7DQ+5VlaEznJo
X-Gm-Gg: AZFdTZfm7XvXyjq6eQoZj1iPwE1pnsmpUl/89VQoxVkw+xkO+qyL/6RvMEPZa0AK408
	mRO8wPmeZKc6FyfuihFM2Vy/5TFEV73VdA3S7TqCr/riAzdVCSCFvLPtuUwog8PfrZSBiWHdQDy
	SPOp2kndwex996YHxK8h66ww4vHMN7t1BkDC1ZKmzW5RfkPQVtN7EsiaaovmqcICRtRIXBjI3b0
	ivz5EzSbeXtMgKHrp3l/iNvZkaCaSV9LWdasBMWg2By94ERzjt/extVJ5a4m9iRWblC9n2lXeTa
	1853xkMPmo+5hycW9orVwXL2hHQvQUGy1QOXwFkkHyI3z4kzuF6wPvxGRFBxHevcWJzJslmFfog
	aeG1H+TrP6LIUOSWFNxWyfaiZaw+qon/XSJcqbtkG/RQbGmPG65z8j5G8CUY0TL7psk67/oiavn
	IcBDWspVj3x5BxkARkocIhYbDmskovLt2FPlT7JU6iHaA0WhqAZm09EDSFFa8nr6f+vLEHYahbY
	mlYTqqZsG/HOrH2adqTjEg+RWwVGAdYm5zr0U6hxc7Ko6chNTsd0bJLOQpLPwLy4W7E9f3x2ZlE
	Ds6Cq31IdAzqX0PDpu/YUzzPGvz4oCvMjtKFbSnQB+Tp+h0S9NTkdi8bpyprUSq0ohvQN/Hm3fo
	e6rkfJcPrHhvZa2qS2H20ATiG332bbD53gkgP2pp/PHeEKtfX1J51AztX386mREiiZ1+/VoxBv7
	hNZHsvglA2KWgUO5D+dpQyu/5cFexS5+84XHstiRzIfHLMu8xQ/kVKuU5ZTrS4Y5ly1a2VCQdMm
	F4GgTktUIC85zsl5+A=
X-Received: by 2002:a05:600d:82d1:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bbeb8c45a9mr220723055e9.17.1796598977479;
        Sun, 06 Dec 2026 15:16:17 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm242630585e9.11.2026.12.06.15.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:16:17 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] tools/bootconfig: Fix tracing settings replay
Date: Mon,  7 Dec 2026 00:16:04 +0100
Message-ID: <cover.1796598966.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Masami,

Thanks for picking up the export fixes. I found two more issues while
replaying bootconfigs with bconf2ftrace.sh.

The first is in the helper that reads values. When the caller asks for a
single value, xargs can return the whole array and warn about conflicting
options. The second is that replay rejects buffer sizes such as 64K even
though the kernel accepts that spelling.

I reproduced both on real tracefs in a private instance on my Ubuntu
machine (7.0.0-44-generic). With the fixes, replay selected the first
trace clock value and accepted the 64K buffer size. I also ran both
patches on top of bootconfig/core with Dash and Bash in POSIX mode.

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (2):
  tools/bootconfig: Honor the value limit in tracing script lookups
  tools/bootconfig: Accept K and M buffer sizes in replay

 tools/bootconfig/scripts/bconf2ftrace.sh | 14 +++++++-------
 tools/bootconfig/scripts/xbc.sh          | 18 +++++++++++++-----
 2 files changed, 20 insertions(+), 12 deletions(-)


base-commit: 91865e81e5b79643549160e529078aed181b2ddd
-- 
2.53.0


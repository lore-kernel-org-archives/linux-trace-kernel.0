Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599036;
	b=hdE15w1nbL9FaJS+YWfRKN8nnXpK9XFGjMu+6FgCWgGb0Dh6m/J1YgkQHu2D+VJkRUgZ
	 cGxGX/VwIvlFj1cW4zkRnLWw+VUe1DUlMGEYQn/1CXOuElqcagilrMT1pUcAPAdr2kJJi
	 0dAYNpVCQT2vnDgJIBWt4zgYbGR45dvW3eAjczyfNMBfoW+Gnt6fBw2jUrnnedx3wJ6kO
	 fdMTjvYsR4NHytbgYTy5UIz8iNr6BLX9e5rj4Zg65++S3/J7BYuk1pu+GKZ0OYvPrNCpO
	 QSdTArZYBgd3yP9koueaObOB/QNPRtp26R7kn9iAJ9QmDYZmUQt6MJMteNeMjsziQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D7wDMRBAmpK6nxaJW+8xrcJZF0nFxBP8+9beNhM2k/A=;
	b=icEr3/gZg5ZSFP3rONxlNbcRQMtBFSmzun8cR1QLNZcvbxlC2DMmuFOLKlqgqVu1U6d7
	 E/dLxOcqavLwQArmCkM05LV5pYSMe+6VDpPGFcxxW0oBqo6K0e0ZCvbWDjhDmuYBKP+Ey
	 9whmHr3KC+ovWpHpmYADGdGPTiuXBh/aLQ6Odm2i/JVvAJJ1M5zEa7UQsxql6ulxVeKMn
	 2AiNJuO32ydeODre945Fg7uumkxWGN6NYr0i1qeINZMZ12AYw2p2fREiCx4upPIWpizGU
	 i6jv1RzJYWY2W2e7vdQLBBfR25jugoSeSNZ/N5qCGuyWROdJJy3WP8t9jCwk9I0aCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iQZHfl/0";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E189606A321
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E189606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQZHfl/0
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so24625575e9.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599035; x=1797203835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7wDMRBAmpK6nxaJW+8xrcJZF0nFxBP8+9beNhM2k/A=;
        b=iQZHfl/0ZPK6avaAKb7qPaxr2St6GvLsW5TjUTb0SwXzyrhQQFZMftKFhSYUYZ3eHV
         ib9n2ktWV0/RDoT4lP66R2ywpGOkF4RBfbxqZNA1/9Tu5kKhpRPILYeQw78ECAByyHRO
         n/4LeXH61iY8bL3c1pahnzTG7WgZ1TZoFgclqBbS30y2d+uxkdJqbWHI1KOwVSP7/sjP
         bpJZiSMn9dhdrBc32+GtsUNcUSA2GKvb7gvrBpPHUr9NBAcQwo47EynM2k2N8obc6MJE
         3Ome3fe+eKiy6ZKicsg4BBZYVjozIikIaiG7oB5Q5LQoajGlXsCfWW0BBSNw+QzfzmZG
         /MOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599035; x=1797203835;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7wDMRBAmpK6nxaJW+8xrcJZF0nFxBP8+9beNhM2k/A=;
        b=h9wwFhsmZrBIxNj/qy0EuRxjeJY3+AsmvG7C/IBv5IHUccm+hzC2N86EK/eEGWqaYt
         PfOlZfw+QxV36+0zUE7mos2C2C2LkK8ow5iRdg/eRU3OEjD63OkGmzcU7Fh11W5XVm4a
         66VUEXN/acpADuk2Gu7YDW/4tWDIjNdcrlf1E37+xCUYIQP1oa2+VqkEKiNiGhpZ28h2
         B2KxSvL5FgfCroh+rruMO18UowyWLalUVTkdMgXgJrR7aU50Ui1mIc0x8ey+fuWKuJt+
         gvBBz915pD7OKKvdMi5sgpOojiVlBczPLwOD7Ptetq8AzoKQDxSIOXM8LwzZ2wSOidG9
         Wdgw==
X-Forwarded-Encrypted: i=1; AL+hErFWL0RrOm63959mjuCKmD5/2vafzjWbUquWG+dn808u74I8Yd+Apl4FRKUBSpLzoKnnRSt+KFDDv/yvDXE/5hB4RKA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eZzi6JtDPRlDvztIdt7TiChXpMmwFF20Yw6NNzrn9+YxA198V
	UkL40hDkLCAxkSVHq12359+Jzstgk+/qJhBXR6GZFzGUkiK3lgzUcNno
X-Gm-Gg: AZFdTZcVtVpP8cFnGRlyJ682bNVB5EPcfDnHQxD/EjcLP0D1kegfEbWKOnfnE491efA
	K7AsA6p+OC0SpVe9peFPqdyIB9q/j9U9W+WL04BD1TMctZlw+o9GJeC3eoV7AZiasntzvtkD7ur
	OViMoZB1ctYu9pr2/P2I76agqZDygmuYoRIJFbfiZHdkSrTDW6n2QqlMXNWz5V8RIP8ypOBVWPK
	ViCNcevjAbDfPk3YAPqt6CkzEM7OFvWg/TFrRgIsm0RHPWDcvO/JiBzDfsLmFgpLPOOPjOtXGAi
	xSYfCNaZEK78qA+HEXmFxTAYcJRKj+2/IvnRVW3AgweqhDn22tmIX/nsw4rtTGZmaOlIEkGFZHp
	q+Svc05HPt86P1cXo8EHAP4/meyRocD4BLudYMRINVGumAx7LKquBB5Ka3Y9H3GIhgf+xbBy4oO
	Gm7T+2uCBUdIT8JTvytJyBXKfgU4MJzMo9qis1J9wQzaqBF2HPRi7o4WNnYARItTquCWXYcLQpa
	jJK6zad5LJIiyslWdmpl+iTJz1whOBkl7PAGAbKD2qE98fmfpkjKK5Tr2dRpCGjWA4ovizD0JCJ
	Ylo05LqVWtsFPkY6PbRBZZ9/yP2co2po6PePu1uImP/gbkXP2dSU3GFVIqLOeH204J6NljxRIOd
	OYXBmTPq86Nehu3ibJvFaXo7TGX8P2ERC2XjdsnpJf+sgnG62UVaAAvKx0x/3WUnsxoLprmM8yb
	SKkBdYBA4puWDL3/YJ7JMd7R0N41rz66psgkjyAJ00M4VYLtKcNWk+tDv0pZJIqHi21dt1FECuL
	4jbsZ6sHHCfxc0wfQ==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr183212725e9.20.1796599034727;
        Sun, 06 Dec 2026 15:17:14 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-6c6f-935b-8877-4967.rev.sfr.net. [2a02:8434:fda5:4201:6c6f:935b:8877:4967])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm19709978f8f.25.2026.12.06.15.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:17:14 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] tools/bootconfig: Fix command exit statuses
Date: Mon,  7 Dec 2026 00:17:04 +0100
Message-ID: <cover.1796599025.git.edumucelli@gmail.com>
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

Thanks for reviewing the earlier bootconfig fixes. These two patches
fix exit statuses in the bootconfig CLI.

The first makes the display modes report a write failure. Redirecting
their output to /dev/full used to return success in all three modes.
The second makes an explicit -h request return success after printing
help. Invocation errors still return failure.

I tested the patches individually and together on bootconfig/fixes.
The combined series passed all 111 bootconfig CLI checks.

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (2):
  tools/bootconfig: Report stdout write failures
  tools/bootconfig: Return success for -h

 tools/bootconfig/main.c             | 13 +++++++++++--
 tools/bootconfig/test-bootconfig.sh | 17 +++++++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)


base-commit: 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd
-- 
2.53.0


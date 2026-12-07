Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639586;
	b=mp6o9Ui84jZTQ7NsAh0IVTNfLcA6244kWug8fMWs1D0IXyYIMyJfP45qX7l6Nj2HyQ55
	 CnjRQP4nTv+3XfP3E30i34sQai/xV4X7GVORggWWiNFw79T/bsaoiFnkYr8ssMkbHWy7L
	 yBx8O72hIGAVkBUUb0VPq74I5u9jKQfc8+YBr4Td7z0vItNwTZ+IeI6h0XmtlaWN8Qjui
	 StL0RmY5kxUUsRs1zWVqfTfcaPKUgeBcSygqJ2ptcujdgIYD8PUFeX006DwXnteUlmJ5Y
	 slh0OMhXhYz5KbKt8oxhYapeF4uVx2v2t54PKtsOHCh9EbTMVvway+aRyRvDy4Z5rSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DEL4Ivbi1bGAyW2X5x67R6/Muq6lskm2B/kWBrs34UI=;
	b=bC6BAZ5DHL3N6nvAXQdqUuhtybt2cw/xrdk2N8IlPhiEoh0nKbhIme9R9Mjq4myiYmP8
	 j6PKvDootTLh7SXXNShUiR+UnJcJmL37QEFTaSKSILH2mzeMBImlMjwFa1NvEDndolu8h
	 nX3CcVTfLvbrg5VHT8LmOQFbMRrP9kTb8s32SP7B9kq4dz0SfAOTO55Se9ydyPl0lLD7J
	 4ugmYe+wiJ4zHdseUwfecLkXRj3W5L/EShJumubjc9jbhEvE3JCcYnYKZw/bHYltPeuOl
	 8SKe04sO0UW/U0beSUATZk7IBEXHmcF1f0/3dFVJD1qZu1yT7F5lpvX68fB+nAdvc7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEekw20x;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA22F606A321
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA22F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEekw20x
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so19864605e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639584; x=1797244384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEL4Ivbi1bGAyW2X5x67R6/Muq6lskm2B/kWBrs34UI=;
        b=XEekw20xCGmhE1dp27Feel+fUW4kYWN+iy1Y1X0HyCrsfIkYbuB4AHxqT6flRghhOd
         D9w+k8SnoiuXjHqpporCopwhxxYeMXhzyC0OuxCKD5EBbwktyENbnT5cM3boT6zkYDQV
         oMWwbOs90EO2Mhv/eynnN/8O/nqsP80Q0meonU4cfL+mefLPi11z/5Pd8TfI97h8/8jk
         tfC5gze7LwAaOmxQAM9sPr9WhiptrZV/Pqov46NqZH85G0Wg7jhO6AeZZ1ApVnWxusF4
         MuyFEn9RoCldGrM416FpIESYF3KtBWQALvBBDDZ1UFdJueE46BCiuJ9pKDgfvXALlv//
         g9Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639584; x=1797244384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEL4Ivbi1bGAyW2X5x67R6/Muq6lskm2B/kWBrs34UI=;
        b=kyh5PxlUSt2dBikU3KeZ9oRQj150WzZ3r8RZaoJ5DYBTXrFeU+56Y8H3Zjeuh+SJc6
         cLHQHjotADBvj58y51Je2i2vS5IjRibh71n9gWMg6UgTwaBM4TcD7PKHzbdaxtIbKyX/
         nd00RUELRuHRFVvZ38NfWFlH3vuAkbZw+CdNea8eqJWDEqsG7rW72eBhnE0vWElPIrM4
         eU2F2cGZwA5ghyuC9+tSl6VAiPdoI3kmWontEv7Qqqx8c+BXJHl0d2v1lYDmEvSrIHDl
         ayf2KDUk4IrrcbvfiTrUOtfQYSjECLjQ2cBdu7m1F352wMvLdfFK2akNLEQj9v5hZszp
         Pf5w==
X-Forwarded-Encrypted: i=1; AL+hErGIdOEA49BTCFswDml2Yd5PkWPmOVpxQY/l1p7XJGp1FI7TvWGaV2uJMBusAdVLA3J9uFgmkRcr4cPAFtbGkb6nYfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z85X4xWyoLb8FZ8VbzcgFEr4ac9Nkuu+FJybLntGFgEXB2vhepX
	CkS0qGfVXR7jlckP44we8IrtaaVikSBcDnze1lQWoLf48XerNFRObBpL
X-Gm-Gg: AZFdTZcnVgBPgjvAVyQryNb5yB24FLjIaza6ap91Wbq7Lh/16AYiq3YRB9O+YPDzqCx
	5ER4PLk1rIlKlZQO7MroPbX/ktuyI5p6EGo9TfOIgT9Ekxw13zVN4a/Zp/rp7KIqY+qIhIQ4FMm
	yktYx4gLAOUqDxTM2YfuUZULgLUidjpWjrQVfCLLRaKeCHihT32dQivbYoNewmGGpAodaG3Tet4
	K+KQNemqtrCQcg0QPRUiWp3+n6QHubcuGAEMhkV2E1TFURjoIoZFW5AcccvCijO39fVo8fFoizO
	puKsDbfVTlu1rtfm0rcwTjQJweyfzbjdUrghU/Fa6H4TLa1H/bhz/bBoBCFzlfCgA5u5GlfPegv
	nxYyKfHeAKXV6F4/WIuXlhfxPVX4NX7RUfvkkc0BsFA44aQIac/Pm/LhZqN7Ec0S8I/fxEKqApP
	HRW2UqTQT/EXPR3dYvUSidpog4+d4pl4ONyhhBX8LnjVRNiE8POknbldG5MBk4g4l3hD6GyKcXO
	bMJdr/yYPoZr3irTPRgWu5PXov9FvojTYUmPuePiwM5szRvSZaCPvkwS3W2oYAFKafn2J1q2rCo
	OXNiaqpH44LuF3e2+3zdGm0uwnpPD1udnRUxom8HabCmHhL85ZYAU/+09ZsOiTHoPiLHtLaNH9+
	N+vmRW8Vsszf9e9MlZ7OwVAGnfsHpPHoSn21QIRUwY3jRv7GNmNRfmaHl9+8aAEQewqD1KjnpOb
	3yIcyR1MmqXGqiieFeeqp2Y+jjVFnW8HPD4imtAKu4CBAA22U33qa1FidOFrKT4U1GyXJHVq7IO
	cJ7bCF4hWNrgn7BRYNy3zbbMpFcNwk/CSB1vHQ=
X-Received: by 2002:a05:600c:8b34:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bbeb8512c9mr196116975e9.5.1796639583866;
        Mon, 07 Dec 2026 02:33:03 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-1522-cbbd-1bcd-6dbe.rev.sfr.net. [2a02:8434:fda5:4201:1522:cbbd:1bcd:6dbe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm24841047f8f.44.2026.12.07.02.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:33:03 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] tools/bootconfig: Fix command exit statuses
Date: Mon,  7 Dec 2026 11:32:47 +0100
Message-ID: <cover.1796639569.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796599025.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com>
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

Thanks for reviewing the earlier bootconfig fixes. The Sashiko review
pointed out that v1 still reported success for -h when writing the help
text failed. I reproduced that with stdout redirected to /dev/full.

In v2, patch 2 uses the same stdout check as the display modes. It also
adds a test for redirecting help to /dev/full. Patch 1 is unchanged.

The new check failed on v1, and all 112 CLI checks passed on v2.

Thanks,
Eduardo

Eduardo Mucelli Rezende Oliveira (2):
  tools/bootconfig: Report stdout write failures
  tools/bootconfig: Return success for -h

 tools/bootconfig/main.c             | 21 +++++++++++++++++++--
 tools/bootconfig/test-bootconfig.sh | 18 ++++++++++++++++++
 2 files changed, 37 insertions(+), 2 deletions(-)


base-commit: 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd
-- 
2.53.0


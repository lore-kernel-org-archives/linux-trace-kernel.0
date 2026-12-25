Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183581;
	b=H2mkvUTPPtQj3wM/45GtUZr8hCgi/wzTi6BKVSnr3cl75vNiunt3R7MWFWpy/1c39n8J
	 RQrQ/Bu+VmGSYNy59YQPuvgn6ka3udvLkk2SYneJiaeBemn05re8Hf8qJEdZclc+5s9mc
	 3AfqNA8pxocE0tBxCHJ5PRDyKvIolWBpjjG67GhiJwpJTM87yFpHDtow4edK+/DT3Hgd7
	 IGTDiV9cY2J1P6Sfm7zGCg2WGNZqX0oSRVY0uGvhOndUbEKSUC1zdCrbBGvm16HrR1+Gp
	 jMYc1OfevNpOY88HemTdzfvRNc/9lcrZtMqr21wE9M2eer+b78nup1oZdKZyMek08Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
	b=SVO66QmgdfAR5g1Z32eGMlfCorR3Knb0I1uf80Xm92NwY6N46+2q2I4cdZLME/pO3joB
	 dF43WxMzIQ7JJL0ny8qjR9BTpkA52sHbbI57iiwuLgwqalEWaEaovhiREeQGuZyObqf4x
	 GWsA+mf/B1jCQTRkhuP9E+JHWZOr9DQWlMikXe1BZf9ymVJvMygFsMbM5MD+wIZBsNAUm
	 8uQDAtG0Mm6n6HpT5rEeF+wNccYBUumOke91q6qx+n/JNkHtbxsduVj0uXrTpCj0DCES5
	 2x7JcjiEAHdsj1ywDctt97cV5MnM4PcVHzzjuYqeIl3ut2Q7wdGdvaRiaCiEHIdFPkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlHSzclX;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528D8606A327
	for <linux-trace-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlHSzclX
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d01d7e090so2633777eec.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183579; x=1798788379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
        b=VlHSzclXKXaiSz83R5yMG9Cnl3j/ORwteNd3kZD/fqjIVDCVp7+5US+8iE0mXk7f7Z
         XvxCwEPJiU4e0YAiuKycOU6mEriK5+TRMT61sH7AyarJ9xyO4N5yzLI9olT5Czzc4Itn
         0JpyDFIvh+xI2P1Om1sKFOXJ9R+LJajBlgeCWUbdvhrA6zjhSa5FKUcsevvLbMkmApI/
         MpCA9aWp7HcNKIETJYrmMT/IeU6/afrxAkVZCt+5Ln6LTbjlKUJ3IJgLoBofkiDTvzf1
         /Td+z1FS4/+qbzXbhxOujIaxt/Tt60fExHhTLZCWU/SKAxGH04b5o25xRe9zRf/61TsF
         cIkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183579; x=1798788379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
        b=rD1+FPH8+7qALqCkGtA56IIKcjjJ1Du85qrifPPZPDLewhxNtmieNzartP0zMKNvpA
         rmRwjgzK8vslCyFO/QEHyLB9McIPix+D3cF9nk4DQ6r9be8+kRrLk8+v9acShhP/k2ul
         pPyS5G1wnN0390mlZjwL0ROCqRwKur28EnpkeCNHSLiUHKK5NgH3EaprwHZVYA6BrzZW
         es1aNY+Pd1g8XvHZWfjgFwd5zZsql9rmKfli3VZDNZd6sV6PaWI5kaIPsOjMWHzDpYmh
         Dpo67XFnBVDVxG8v8/oKk9prmgtZFF4oTNkiedQ71eyfKjvm8DKqYDct1RB9TFzLQsT9
         QYRw==
X-Forwarded-Encrypted: i=1; AL+hErHhL3XHKeCCoYSA329IfosxqVwsHycK3nkwuAexteLqoz/0aLLUNTler6or1RzpX1u9Js+B1/Q3GPCy5DCGwEqqFy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFik+ceBt1w6qC/kZA7Zt5PaRx5VkVRhPkulRJ4VMXaZuvJf7VY
	Of08fFEVBnkYaN93z9744oEJZMGKYn2mL3DnP7ysQW4cWZWC56YvKRRa
X-Gm-Gg: AZFdTZfsQC25YelhXUPs9r6/K6MJtp0PpLCii/Btuu6u9nlmpObIMOU7oy9y71KB8LQ
	TGMS1FkCW8agEPH/yY68WdBzoSBNIGX8yz/ak/IpOUgmymzFBqu3bXPH4TMiwpBZTTHh5zJ4Mc5
	H+Z2WjSECl685iTNLlQmLFWX4soxYlqGiUZVOfAFzgrhhN2YD+TBbpaLWKP8cpd2aZwETQGFMzi
	uwBbqelWqNOzUIGHvF+BZKvtj21wFQvwJJqQopIv7lDsAUJuR7ldVOSn1j1Y6RoOdH5usZ25tny
	n8qgaVY/8Gw6oWBYjIY5tsxN9Gqc0zdnEz/x+Qjty1BfE81RUTjpNIzemP5QPtzy92w7RreJ7QM
	Ud4gL0g4hEn9CshEZejCN0HLTtB3axjzlbftDnv4mdXOgQy5+sO/q1YbT4RRByPfCAx03OwicN8
	gYr4Z5yKlmMYXlvFaPRl3UjRAInBO8gFT6txk4xtboS9kPtwLji4pYGSbmqgTO6x2vdgpByWPXm
	fJ+A4P8hOfP/u1C12QfxOT59+QaDVevwT54dk0RmsQVRke+LJGJTBG100AnKlawvgQXLDKgdDd5
	PBVamjYwSU+DS0I+5pIOe+qXS8y3lqXxAMmP9aUmgqdAIA==
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr12355710eec.7.1798183579336;
        Thu, 24 Dec 2026 23:26:19 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm64490575c88.11.2026.12.24.23.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:26:19 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] tracing/kprobe: Remove stale TODO about module init functions
Date: Fri, 25 Dec 2026 14:26:10 +0700
Message-Id: <20261225072610.243810-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225072610.243810-1-congnt264@gmail.com>
References: <20261225072610.243810-1-congnt264@gmail.com>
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

A kprobe event on a module __init function already works. The module
notifier registers the probe at MODULE_STATE_COMING, when
check_kprobe_address_safe() still accepts the init text. The previous
patch extends kprobe_module.tc to test it. Remove the TODO.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace_kprobe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index da80ccd0182a..708082050b15 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -972,7 +972,6 @@ static int trace_kprobe_create_internal(int argc, const char *argv[],
 			}
 		}
 
-		/* TODO: support .init module functions */
 		ret = traceprobe_split_symbol_offset(symbol, &offset);
 		if (ret || offset < 0 || offset > UINT_MAX) {
 			trace_probe_log_err(0, BAD_PROBE_ADDR);
-- 
2.25.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067587;
	b=gnDVZe70qGVU2wP7BTUMchcl4mzgI5jz/51mdzOvI387o7daQNRKaybl7Om6OICQO5d5
	 2XGiOc5EId/GrzkCkfemGbWNT6f88namMU3rqrBUiosFi2V7aFV53p/SNjbcgJPDHQQrt
	 qaPt1xhNoWZXOik53u04WPXHV0EUj/0iqaa4Yn5qfGP5ip1kc9LlB+ZA/I3Jnbwcgs5gA
	 97YKtXLK8aKH7qXZo8gSzwCpwoUVdZDW+Z21wXFYs3CRPXdvL9NikL+um7vwkXpv8DbDk
	 NTsH8iu13yp3kPdLeJ+RL/s3RpMJTJ5Vh9TB2ygevayMzLNDMX8PVOiGb0zlQnXXnCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067587;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6TbYxSi+JLUce11v+p17Wq531OoIhcycm2CLVQYqIvk=;
	b=We34pHCma9DXDO4j+e8BJnRs8+2aExzCEpnmFNXuQRp5NwopBt4ney30n1Ix+k0ldx9k
	 FQsxmpQ5CTt+HeovNguSVWXSgNHG6LDLBfXNEAyr9vuQYJso/tEOxG0gboNcuU8vR+jWk
	 tK7EMaFEg4SNdHcY7a/6+IS+53hiIRYRmVYlo8w39LUhoT74H04mX86K3qidMQF7KBCXj
	 d3+R079vS8dsUlmHD175ybTmqUbqN/fnnxAHpV//7g+htTffnzWKbBcmsu4Q1QKVTDlrc
	 qGzwLGD4XuVHKrPpdiSfpG5o9S5kWXx1sc7ARlkV4g7HI2sg7oAeD14qIHxJJmo7HxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eW3UCUJp;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="BLCkZ4j/";
	arc=none smtp.remote-ip=125.209.209.76
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADD8606A335
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADD8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eW3UCUJp;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=BLCkZ4j/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067584;
	bh=3tizTXbMdLp+0YnN75WIZYNH7HrOu0GkZ7gUb0i7xdY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=eW3UCUJp5PZbbQV1OHypvImfDATfWiOlUndYHLLYBmGUBMvYMtu5Xd0mc3wo9behM
	 hJhyeX8lOU4c1ynCdwwbhZoZo8GAh48xQDGW5rOpldyb57fV0wlvXu7q/kjhGRdTMT
	 F/r9z6fuLRYBaW+1bJ88YekNFwwleKsr9jN8wXFuMIZe8bsa6af12gJGJpd8SNx6RN
	 iiJWNJN7ZgPs5cbt6REvpZn2l8sevU8zfbSMXPBum5h8pU6jCZZzKUrSWoOb/Cg5rj
	 p1QrY/dhk2inOestXbFWcMfpj/xd2Dpyz5SJtJj6anltVBPVkOCgBsHPSOFcXl4WDf
	 wHNR/Jqs+vFIA==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id tWyGDyuDQaCvSzeq5cGvTg
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067584; bh=3tizTXbMdLp+0YnN75WIZYNH7HrOu0GkZ7gUb0i7xdY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=BLCkZ4j/Y1GAym1XRU+yUFget01red0/tA2qCc62+3ZRL2NspXkqeZMBY1Gs9sf9y
	 8OG8Zk5Pt3UqLd85FlormC80ZuQKxbkTXvT9j7w+6HypR1s2z7tiQtRsN40EkF9Zb9
	 1e6mqMwIuvOwMv6laFTiJGO5u8XsAWrKYj3ol5HAXxBp499QXq7+AjHBwxQmP4xeti
	 zz4bzKk+wp4suZ4G1Idxp+xMrYy0JISrhaBnqNrhTalmdcL7HhM4BPsKz/TVdz2f1n
	 IT5u7Tr10X0Y/+hPzcf8u5sJxbFCw+lBmeVVeMz9vTelK50LewCCfPM7p0/McDLQEZ
	 o1QalOL1nZtow==
X-Session-ID: xQpOQitCRQypAJS12s61Ww
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: sqnqKAblFqJZ+HmdaAu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id xQpOQitCRQypAJS12s61Ww
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:24 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Li Zefan <lizf@cn.fujitsu.com>,
	Joel Fernandes <joelaf@google.com>,
	"Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v4 3/5] tracing: Balance the soft enable when event_enable_func() fails
Date: Sat, 12 Dec 2026 18:26:19 +0900
Message-ID: <e70446565a4fad88910460d2f78ead19dde5bd44.1797036808.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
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

event_enable_func() soft enables the event for the enable_event and
disable_event function commands before it allocates and registers the
probe data. When the soft enable itself fails, or when the allocation
of the probe data fails after it, the function returns without the
matching disable, and the soft mode reference taken on the event stays
set.

With that reference left set, a later soft enable of the event returns
success without registering its tracepoint, and disabling the event no
longer unregisters the tracepoint once it was enabled directly.

Undo the soft enable on both error paths, as the error path after a
failed probe registration already does.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Fixes: c949dfb97443 ("tracing: Simplify event_enable_func() goto out_free logic")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 0d4195b43208..f0ea49de41f5 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4647,12 +4647,12 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 
 	ret = __ftrace_event_enable_disable(file, 1, 1);
 	if (ret < 0)
-		goto out_put;
+		goto out_disable;
 
 	ret = -ENOMEM;
 	data = kzalloc_obj(*data);
 	if (!data)
-		goto out_put;
+		goto out_disable;
 
 	data->enable = enable;
 	data->count = count;
@@ -4674,8 +4674,8 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	if (!ret)
 		ret = -ENOENT;
 
+ out_disable:
 	__ftrace_event_enable_disable(file, 0, 1);
- out_put:
 	trace_event_put_ref(file->event_call);
 	return ret;
 }
-- 
2.43.0


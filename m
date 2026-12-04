Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356962;
	b=Jk/Ji2MJWYwpo7uxOqHkm48FKdS5TaFhooYT3uI13tXtBjX80HHZEA9CIVoTy5TGGiGn
	 FzGsRdW8lzfkHl6DmnN14vtb02u4rZqqbDKER/RVtcpB6PETL9lZ81VIdry+rDiy40eMt
	 pl11WsaSUowjLZMJ3XCJC2+4u0xt8FZT7aXIand7kfD9SOi6qCkdB4wXjOAbYhHwat1Xv
	 jPjAXkAaA7dIlE1x/NoXOY1Uoase91r7oWB8NVpM+I+5Uz5iW5PbASRVKK/8gdJ1ymu1Z
	 peXLV3+RD0o5saJ2+sb4rmbXO34/RTrxGNSrm/SDOn1QoDZF/uCzA/C8P7iMRLfqV3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NRUe+DfY+Kpzz+7G2G/ew7M5W2xS1PkeLlx2MJzUAvk=;
	b=kHX1Cnql5FEc7V5tskKlsWeMJ7Nx1Gih6pU+ykkARERezBfFzBuaRLIWQ5RZAYfzgR5i
	 b48/ev1AvBx6VLWoDC16mioZ/prODnL3KMXlndd8oBBNLl17ml6EuObTwSDHPHXCWv2KJ
	 s3cS6KWPHOw/iejekCBRpAHSg07pDMCnFL8SdklZaML3kxh1RQntVer6vmDgmGgJxeUs+
	 7TE8rcm2r0PqRLfSxv3OGJ03iESgrbpmzWScnVZIHTeTpAZcAJsBjbZ88D97WbVOMwGnK
	 jksFEzLReMTcOkqs5wCwhYi+4znuFxExN2C6Y/Y+qBC97GouJxFI9aCVBPx3Ex021vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcnPiqGP;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A4C606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A4C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcnPiqGP
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so257695f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356961; x=1796961761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRUe+DfY+Kpzz+7G2G/ew7M5W2xS1PkeLlx2MJzUAvk=;
        b=zcnPiqGP0mjQhAO+/HJ7KwEAOmJpVaGJmrxNTZ+ztdMnloMT0zlR3XZ/QbvN3A7PKS
         6FyS2ytxjt6Wx6QSbRE3n4suyD5TM3VI94MY3rfRn0JFWSkSB+JERpbjSddBDtKARgT/
         APE2Oacjrn2Wq3VUHq5Kx9iHBhoqlHQQZ2QAfl3qb3x/t+0KMN8OSVjRiPFFJ2IM0VhY
         1/FIYDPz4y/CB+5JJOfLMjDsO99qHxAYHcseqvVbDyjw5k3WuLbEe8fkturOfKFGttOS
         A8jEW7uxymmzx1X2NMhxVkITfOnmW3MZaVsdRg6RpZI8gPy605wWHGWjjSMSS6Ief4QX
         2QFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356961; x=1796961761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRUe+DfY+Kpzz+7G2G/ew7M5W2xS1PkeLlx2MJzUAvk=;
        b=VNJHp4nKME20cMo0n+ZpwRKevY8xJF7L3EpkyQNeZZ5OgEtCXbzlyHW04Utvr0YYNC
         r0OG+ivoqd4c0f3tWPhHn74D9FPaeYgm2AmwYV1zU7gRBt4Ik8JmvjIr54Uo/Sr0p8VU
         vpPCj/Q3ZMJjsWMpT9PGad8gIVySZQ7r03mkmAjJHPftBI/OHS49IOwIKgomaEsDGZfW
         z92hIBahROl7ZbuHA0rgS3M5cncFHfTzqGH/+0F0r55YbfyQD4iZsIalcmPB8IT8XJDm
         m3N7BriGnZ2uTiO1SCxS5WNF4878QDnFhwjCYsEZWDTdSC+jVy3OKnhUeK9leMtiK4nw
         SQ0g==
X-Forwarded-Encrypted: i=1; AL+hErFMQjHM5TUgM81a6RXtlN4ghKjFMZ2Lg0nBzsTRvxW6LrR4m8rUmmG8ahQSMBNb8+xxSXxA+8FohaIHScs6LRG2NsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0ciC8SD6oJ7dT/I0GJJNGVtmyLzgP/NMxTbMsrhPV7wdwsF7U
	9aKplCagNRxmrdWhUihpQHED+dC9lO8tKKcCS3SDH5kQE1zFqbOkjCP79QcYBQ==
X-Gm-Gg: AZFdTZeARUFf5MDE3lGT5kdcslgFPVaOzaGiA2+WYAkNXkD3qzlXvCkk1xzQxiYzIra
	+9i0GaEakNlfqmu9nHnbEkGXTDVNqHVOhlyyntf+/2NgJq8m0i+S/EeKHo1DmqOpnTpppLh4J0J
	QUCkIdXFqLIMzSfsSwk3nIWMo5JTChZB2ccQsmJI2WjKvcPQctu5sYjcVo3yM7BTyEba1NZcD6z
	gt0EsLS95POcW/fU25nTi6VBqBkP5VFOMg4Jts3HkbGycuSHWGqoZk3/YWL+HaikWEhOe4a6iW1
	D6P+e4iOADsyma7NKCJMh9TDzg1XmmY4hd2fi0D8RVf81p/EzF/ubhoPNXC517ZN5VjCi/QGjAf
	iZNbSzH/IO4yZr2dHI6w4mx41j0a27rJ0Xg8Q0uORtsZCEZD6MeKD4A8wMRO10gGKicu/TrnInD
	mehGXLTbtiqw4bmnbXQMzzVhdqGYqzxdytMJ5N4QlfuPSJV/BtRIqGUwSABTZXuZe77Rzlo1adJ
	pvD24C6DjL17OVLI6ezYvZ+bUFtqpNFPf37E8sOON0HnMrfbe0OLtsm90SV2cBFxbD93gv44jF6
	sEjB2bpqolxS68ZRNgxMikOAN706aKTK1gPyJdmZHzp+qJiBE6o4+WXK3E4EurbnV/4XBa9R0bE
	o1hmlLub5MT00gg==
X-Received: by 2002:a05:6000:240f:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4d1e2360259mr1436445f8f.2.1796356960727;
        Thu, 03 Dec 2026 20:02:40 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm2943192f8f.47.2026.12.03.20.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:02:39 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Fri,  4 Dec 2026 04:02:38 +0000
Message-ID: <20261204040238.5221-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

regex_match_end() assumes the length counts a trailing NUL, which is
wrong for a __dynamic_array() of char. On xfs_lookup,
'name ~ "*.txt"' misses "foo.txt" and matches "a.txtz".

Replace it with regex_match_end_str(), which uses strnlen(), for all
MATCH_END_ONLY filters and give that the regex_match_end() name.
Rename regex_match_end_dynstr() to regex_match_end_dyn() to match.
The char pointer path passes strlen() + 1, so it is unaffected.

Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
---
Changes in v3:
- Rename regex_match_end_str() to regex_match_end() and
  regex_match_end_dynstr() to regex_match_end_dyn() (Steven)
- v2: https://lore.kernel.org/linux-trace-kernel/20261203145822.591395-1-devnexen@gmail.com/

Changes in v2:
- Remove regex_match_end() and use regex_match_end_str() for all
  MATCH_END_ONLY filters (Steven)
- v1: https://lore.kernel.org/linux-trace-kernel/20261126215228.1205862-1-devnexen@gmail.com/

 kernel/trace/trace_events_filter.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 42a57cb57ff9..c38477a4bc51 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1083,16 +1083,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
 }
 
 static int regex_match_end(char *str, struct regex *r, int len)
-{
-	int strlen = len - 1;
-
-	if (strlen >= r->len &&
-	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
-		return 1;
-	return 0;
-}
-
-static int regex_match_end_str(char *str, struct regex *r, int len)
 {
 	int slen;
 
@@ -1106,7 +1096,7 @@ static int regex_match_end_str(char *str, struct regex *r, int len)
 	return 0;
 }
 
-static int regex_match_end_dynstr(char *str, struct regex *r, int len)
+static int regex_match_end_dyn(char *str, struct regex *r, int len)
 {
 	int slen = strlen(str);
 
@@ -2061,18 +2051,12 @@ static int parse_pred(const char *str, void *data,
 
 		if (field->filter_type == FILTER_COMM) {
 			pred->fn_num = FILTER_PRED_FN_COMM;
-			if (pred->regex->match == regex_match_end)
-				pred->regex->match = regex_match_end_str;
-
 		} else if (field->filter_type == FILTER_STATIC_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRING;
 			pred->regex->field_len = field->size;
-			if (pred->regex->match == regex_match_end) {
-				if (!field->size)
-					pred->regex->match = regex_match_end_dynstr;
-				else
-					pred->regex->match = regex_match_end_str;
-			}
+			if (pred->regex->match == regex_match_end &&
+			    !field->size)
+				pred->regex->match = regex_match_end_dyn;
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;

base-commit: 52cb4f95588e12edff0420886fe32d5e2f7f2649
-- 
2.55.0


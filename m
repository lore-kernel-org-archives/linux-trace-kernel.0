Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309906;
	b=zp6UfEL5aeq4PqwcXDhjIpqmvJ/CuVaprlnKSns0XFe0QmjBK3X3BOBPz/yyIM4nyTE0
	 WDOhGIVP5DZtI4xy4omUKUtzjQVvPNeEKC9OjSrZdjrhqd1La0zzu7brWhYnnjPtmVr6e
	 sebsk2V7r38OtuzEFHfdgf8rKF/Ii+FPAuubYZuLovedkb2FLwB/BTtpxAhC23BH9W4xV
	 TeioflRuDqWvd6ZiEGHFlQdcYNuqy+YDB8Wykxpno5hlfS/xHk56bRsfLnPNlv54f2x9g
	 g+rJuHm9GpCYLbX09upVwkmfEt8jiLQeJRN16U9YW/cZ+aw3Hjm28GHf+Tc6t0OA+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0xzhjMhn//0sqkGGij5uAzgW86rowZ3AddeF4bHC6m8=;
	b=0xtTHj+HtOlYQRAXTYW38WAZyn7qTEVkVFmgrPIw/2cKDQpkT9l7XTk4VMpw4dPB345B
	 4jPAij4Ef4pMkd4KdwJJ8zYRgtlKXIlCR/y/X9hE8xdk0qmFfbzGXGp2k5BfUI2sCEvwo
	 Gpu1QwB//D9dtRDW2nrdcPLoSAL7jSGts3jNihsCanNF30TG0ZTe/tzD5l8Grclwg+MSM
	 b5BbZmteLAHqmmIXT4RtwAa+bXP5RG0ayXFtaLMl4VoJSwjAn91LMfz/Q0hoQfxR7PW83
	 7vIu7sQC77K8kH0dkCxXVG6dm+t2zkeTDuClHhEC6CBp1BlmXhqz6PQvV9bj1J+D+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v12KVHho;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9430606A32D
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9430606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v12KVHho
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so114444755e9.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309904; x=1796914704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0xzhjMhn//0sqkGGij5uAzgW86rowZ3AddeF4bHC6m8=;
        b=v12KVHhofHro8/Yg19PMglGt6XlPd2T/i+TKcKpbnZ37/3xcsx48q417i9laWbb8md
         gGbkPIDullLfNSBrKArOe0Miyzjuy+piUxwnw0KiiC3pXy0i8DpIzxGlt/chdesrl4Dq
         KbbOzW20LPSAHjt9EHnmC+zqPG+LFxzmw5cJa0AD3Nx+ZkRUq+Hu/JHXYd3Lw7ez1R9r
         6gSETqvf7B5gRiRLdZJdWiD+3Bp2eqXO1HiObPt8h2m+ATyhZ21CUaG7bmZ7b4DNwiq8
         j6v7X1f/4FePLaq1gDmGWlP59lJTtDxEIBbMvrfTsEcd0ZNp9yw+SAoXqCv9DV0+UVeN
         ST0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309904; x=1796914704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xzhjMhn//0sqkGGij5uAzgW86rowZ3AddeF4bHC6m8=;
        b=tPtcma6R9XQ14cKEi/TTB5tuOrl3pwl26mt8CdW0AeNcnr5CTX5cdx2rq81WY+C2no
         VqiRjiTJKV1Icr+ZG+WIZT0gToUsTssxEsX216IjdKg4Mp0ve3q3QZIWmObn/V2VunBG
         GXTxHruA7gi94+D3KsDIttDCdMUgNCI/bnWj2zR2SBfBvHkwX6KXvW5AqmTDKQdC4RmX
         eHIfC+SDGAC1KEVh97ZJf/bMs0tpCpsinOPMS8HIjYf1/EoXu4S+Yz9w9BGM4VdQIi0f
         XmJ8gIOxEtjzVS6ZVGe9kMZouLIYRimWXEWL5v6XjZAeZSqFwzEtd0/F+oB41ExDgAtp
         B94g==
X-Forwarded-Encrypted: i=1; AL+hErGwcTtZbQIz7GNnUC7kFD6g0PxVNvoYctZrMCEwa6A3QR9M2bAumzJCOOjGpszbIMzhw+E6NNZs5J3FXswUin7z4QI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fc2pDOOK4VB9veXDc0WrGYcvPhW4vCvJbhOaGcsCkPDxEM4Zh
	A5Oqye1ZgnIDHv8JtLi4K1qhvfmi752+gWCSyLqCvVE8vAxYGgEidCJL2Prjdw==
X-Gm-Gg: AZFdTZcE/mFBsfMXOL2gsPK17grDMOwR8yCqh4EKORA5Tl/QDvkU5htvdqQJmRBG406
	fLnpwPMd44UogQACTJp/y2GPP1xfiaw98KRS5fc2E8ZOuIopyenw14huLGtPX4TKyF1IzAiyULQ
	pivpo7hqGgdskL47dkStzo25cASNIqfgNBdhgpU1b0v/cIqcw0iA5YZX4/eAV252Q70AO+5nDXQ
	ZgxmwTdbCKsB2tzt5Gvn9rHvy6OBXpR900kebL8SlJYuX7GtZFecpHN/PxfEUuFwndqLePkeQEz
	oUWVf/GWogTj6OyQ+X/XA9ZzzpR3oCCs0hOuQ99eCZDTlSUDN/pxn+sPvsInHwwnh7HiGHquDfo
	xEgn+3kUH6pnh+dkCA2mh41/eAE5wcE4VeD2TCToKHQup6RIQkTklKqpCz6pfvZdzazpRYLo1PG
	X6TJtCSZeRgKaCMB9tgSEGWa4TCWB3E8cyAbq/DV6gRjiO2MBYUTCdUXSYLLZirc0BoS+rjIbUF
	PieuEztghh2jria8OQh7rpwjuwM6pYtWn6UZh3nr64AqQjm2igcIKP8EEOi4rnvlECRd/HfUuRw
	xp7UuAzy0YbOO6yfg7WSU1Ulk5jUHW84eamSD3xMHYLHF8k5EhRw2kg5rvR2DQNC6O+XZprPxBX
	T4ybLqlX+NVn3jg==
X-Received: by 2002:a05:600c:46d0:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bb8881894amr861647875e9.20.1796309903897;
        Thu, 03 Dec 2026 06:58:23 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe007079fsm87053055e9.15.2026.12.03.06.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:58:23 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Thu,  3 Dec 2026 14:58:22 +0000
Message-ID: <20261203145822.591395-1-devnexen@gmail.com>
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

Remove it and use regex_match_end_str() for all MATCH_END_ONLY
filters. The char pointer path passes strlen() + 1, so it behaves the
same as before.

Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
---
Changes in v2:
- Remove regex_match_end() and use regex_match_end_str() for all
  MATCH_END_ONLY filters (Steven)
- v1: https://lore.kernel.org/linux-trace-kernel/20261126215228.1205862-1-devnexen@gmail.com/

 kernel/trace/trace_events_filter.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 42a57cb57ff9..93fa6f6e3124 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1082,16 +1082,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
 	return strnstr(str, r->pattern, len) != NULL;
 }
 
-static int regex_match_end(char *str, struct regex *r, int len)
-{
-	int strlen = len - 1;
-
-	if (strlen >= r->len &&
-	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
-		return 1;
-	return 0;
-}
-
 static int regex_match_end_str(char *str, struct regex *r, int len)
 {
 	int slen;
@@ -1203,7 +1193,7 @@ static void filter_build_regex(struct filter_pred *pred)
 		r->match = regex_match_middle;
 		break;
 	case MATCH_END_ONLY:
-		r->match = regex_match_end;
+		r->match = regex_match_end_str;
 		break;
 	case MATCH_GLOB:
 		r->match = regex_match_glob;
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
+			if (pred->regex->match == regex_match_end_str &&
+			    !field->size)
+				pred->regex->match = regex_match_end_dynstr;
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;
-- 
2.55.0


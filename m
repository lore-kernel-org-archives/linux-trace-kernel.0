Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796086;
	b=ASwisTZGBIXqWu5O4cp/Rn4kyAwjSUdE8mxIdCBqlsKSx6YcMJYbz8gBXJk2KhXtROhG
	 QxK3Bx84OkgGUm45JWrZ3hwFg8lbd8OSOUOOeCVGNBnqiE5LVl3lQ22iO+nAtA/CgLQU/
	 /l6if1GFkfDVfKzXjFlTjbwC20LtXS/lc9yFdXrDDa+kgvltcYctf004LSWyxVpllaAIa
	 fH3UtWwZOH17CtWdP7WlqyY+kr40OPqZu1wC88Ff2tG8ClwRNw8k0G6RIIEkqSR30fKJY
	 XAHTZTvD9Nn/PTOLnhvcaFWEVKqQRW5Wid6fN+Dv+4FpmkYNw/SjNo5B3du1ZzzENJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
	b=XnqupvZwI7aam6uy3sEzm+ES8mdi+SOsMh+mJMjyB5r6/5aQRbk+2Y0eSngVUgvQDfTc
	 M72RS7/Gfhvpls4Tg/FjMdEtbgGJUXc7/TSJ4V7xlDFh+Mc+QhjsPWTqrnN9kLb/70YfI
	 F+vEazbdXhe6REgOCpFnX65UvA2y/W+JHSNT5knx9xGJJDjWt/NBLz6ak3AmwgkAdxecz
	 AovC/1sh7fMOSfO8vJpbCr7chaHloxnsi8yhY5jZnURkAl81Cc7inpv+ZGZXJxZP9+Huh
	 /vv2YX5N5eAzDoZOvMOKfU5+dPNQrqf7Br4S+hUi3KzAX3TIWmoBkWXQ+kQvBYn6MaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74776606A688
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74776606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZssNoGT
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14861082eec.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796085; x=1799400885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=KZssNoGTfLzH8Brq3jkfeHBol2yLqU7fHfwz5GpRMGKx1CNOmZJQpQCsPjdt2m926Z
         qsgvPr2EuJlyf+uZxtnsluN0xWw9cX3tE9wzKBinfGr5I3JiTCjcgyMXX8z/flKBsfVb
         GTm/XsvUcB2HngbCLRilnUcjYe1dwbZQi+4p/rFWF18diM1Ns0kR8ZL+lnadxudGzQhM
         xA1zf1eFGjuUYVN7xfBkLeqkvezi5GXWVjyt9Y6uimRVLIU5vl5OGt0gpGn7qTxP1P0K
         vLMNrWw64kpp8tQC1A6Bv6OmyCxF4i6ebyT21b8XRE5zw9Gfw499UEApOQHFZgLVdC+F
         jgEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796085; x=1799400885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNdwbs4Ek2CLtsm2OGskgD4j7bzpfE5WATrC1zykrFs=;
        b=zDcLy7BL0MB1U3RYGGh/R9kCmNp7Qbx62dPogiJvgLipJvRobjT4X07TNkrofxzspk
         fdXzcTzQDO3QYTLU0ozx0HzyVx6R73nWbPiTc1DykIB2VSSXTFNj0VVFvC16iEpf7VNa
         9n8uL4qLQUoJ7aIpNH/q9HeXwpMMX5sLPGoNn+BSdXdb8DiRs9t7rOOiwKlcPiLa3JyA
         li0IVaeIQot6xzE9UmLFyX2TQ28mOc4728vNxlUDJ7XGzcXznvXvVcSrscUKU7OmliVP
         izdjuVhrYYBjW6h8O1fJDfZWnN6ckN+iow7z2gA0kwJeZcCsRsAbzBaN5GLestF2GNO1
         MRgw==
X-Forwarded-Encrypted: i=1; AL+hErFm6z8RGz+dR8on7RQ/F3SRUUk0bJVGXk/Y9bz4LM7oCoEHKA0Rqe1WOLf1UqzXp22WmErt46p8f6bHvYmle5dtxco=@vger.kernel.org
X-Gm-Message-State: AB4q+uH93lJAkoKuL+/jJCBd3ybwQslpv1s6uEDwys76fLhjyfkUFjbk
	VZiarSeP3SNcXrZ/kmj2ySi40mBAEaRUaOD+pI1qMLnlfMTRc7M1VeJA
X-Gm-Gg: AZFdTZf5sh0WSpJiLTU5fcgkmY+G73KEXj5SFSP+3YEMViuNPmHb6DfyKOqJnIX1LXM
	YEtoJwJf15c4OIEkaDw0V9ygEE1b8/icX/HC1ZWu35yh1N6gKw4KmsNneKqSKfUvm5DiRH+Cb8B
	nkV54Rh4D990Q2YG15+mWndZS5iT7JvwPBLiOEtE0vW0ONvcVLP5/WPKiV0KeHdjg/ZrVx1leRL
	uGI4psD+LrFMxR4poVNU2StcQFMeSPFcy2q/hkLp6k9CjKqLyTNFUhQME6ewB1ViLcuZm1JpmUu
	EM7c43zv+cirVDLTsJajq6XBLD1tjJw7xaEhEaZ8pPgApMh3t2IlzHHiOX0ha6iQk+3ACyMpr1b
	JEXw54WfJig0xqFM3jgvXk+PeEc3y/WplrsmgegXzfkHxCsgyUuJYkyvoHGrxBRaXCxEksBxI0p
	GY/k8L1paXFaG5njtp+AF/yC5z5EGR59a/8C6VaY9jrBvOI1UjIZWWzBDm6ZumyXF+DgDRWXOfm
	uL2bUrDEnAU875mMDWTQk0AI/c8o5lhL76z4I3yNWk6Q+0MsqzqB04wLPbICsB+2O8Cuzf0sWVK
	9PBE8xbaL/06yqwUXidWPWbiJ+/ZQGgSKchGjTl8+XrLMA==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr40886786eec.6.1798796084629;
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Seokwoo Chung <seokwoo.chung130@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/5] docs: tracing/fprobe: Document list filters and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:21 +0700
Message-Id: <20270101093422.1854878-5-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101093422.1854878-1-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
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

From: "Seokwoo Chung (Ryan)" <seokwoo.chung130@gmail.com>

Update fprobe event documentation to describe comma-separated symbol
lists, wildcard patterns, exclusions, and explicit :entry/:exit
suffixes.

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 Documentation/trace/fprobetrace.rst | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/Documentation/trace/fprobetrace.rst b/Documentation/trace/fprobetrace.rst
index 3439bc9bd351..96e62eaec53f 100644
--- a/Documentation/trace/fprobetrace.rst
+++ b/Documentation/trace/fprobetrace.rst
@@ -25,14 +25,17 @@ Synopsis of fprobe-events
 -------------------------
 ::
 
-  f[:[GRP1/][EVENT1]] SYM [FETCHARGS]                       : Probe on function entry
-  f[MAXACTIVE][:[GRP1/][EVENT1]] SYM%return [FETCHARGS]     : Probe on function exit
+  f[:[GRP1/][EVENT1]] (SYM|PATTERN)[%return] [FETCHARGS]    : Single target
+  f:[GRP1/]EVENT1 SYM[,[!]SYM[,...]][:entry|:exit] [FETCHARGS] : Multiple function
   t[:[GRP2/][EVENT2]] TRACEPOINT [FETCHARGS]                : Probe on tracepoint
 
  GRP1           : Group name for fprobe. If omitted, use "fprobes" for it.
  GRP2           : Group name for tprobe. If omitted, use "tracepoints" for it.
- EVENT1         : Event name for fprobe. If omitted, the event name is
-                  "SYM__entry" or "SYM__exit".
+ EVENT1         : Event name for fprobe.
+                  - For a single literal symbol, if omitted, the event name is
+                    "SYM__entry" or "SYM__exit".
+                  - For a list or any wildcard, an explicit EVENT1 is required
+                    (group name can be omitted); otherwise the parser rejects it.
  EVENT2         : Event name for tprobe. If omitted, the event name is
                   the same as "TRACEPOINT", but if the "TRACEPOINT" starts
                   with a digit character, "_TRACEPOINT" is used.
@@ -40,6 +43,12 @@ Synopsis of fprobe-events
                   can be probed simultaneously, or 0 for the default value
                   as defined in Documentation/trace/fprobe.rst
 
+ SYM            : Function name (or entry in a comma-separated list).
+                  - Entries prefixed with "!" are exclusions.
+                  - ":entry" suffix probes entry of given symbols (default).
+                  - ":exit" suffix probes exit of given symbols.
+                  - "%return" suffix probes exit of a single symbol.
+ PATTERN        : Function name pattern with wildcards (You can use "*" or "?").
  FETCHARGS      : Arguments. Each probe can have up to 128 args.
   ARG           : Fetch "ARG" function argument using BTF (only for function
                   entry or tracepoint.) (\*1)
-- 
2.25.1


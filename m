Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661069;
	b=Dp6VxUH0sYSTdb19ZLYz5Xqj9oX/EgAxO0RIBPB++dZvkwQNngzLopHx4WcbA1+AqvJk
	 qzXXFD9NOeW5W0JyETAMqQqHehHr+vq5sJ8cnZC/vPzT2TT8WMYDQlfVQKmUghIv28uJC
	 ueKhGA2Kcilcc1HnpDotd3Ux/8rf7/UwUupv3HoWS2hFs2RGRBdNvmkxwszYeOSi7OivR
	 rUyt0TbyUfIIxjuvUWQUtDtxB0lbqaaj7E3RVOkpx8GYbeyFl0JGRabvBOp3zGHqgcLHY
	 SYK/C+st15EKpftcrGNjGhBUorRqc9RqRqqbQ46vO50Ek6NHvrHJxTqzB4bMPu/x5+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e8g5+8YE6gsVSF/8I0SdjN18+QjIjpBlugeyREefb0g=;
	b=3qSUTU+1Keg1RXlVBnNtxsx+DPPnhsIr6JyA3S4V+eL8aPX+6aHtZxFLOk2rc18FnNdz
	 qMK1uBhsm3bbUuGuEc/PWkfXhRxth63yd/50Y6PS/LHwjmYm+S/cXY8O64ARDrSgLgqTC
	 OmIrkC7k6D8ldQ64j+ycBQWigskj+1G0f9PS7WGNT+/wdN6rD1p/e+tsxnAZoWefY16Wv
	 KgNSHj/RcNvbyRPspzLKi8mpypQ5wKnOBZzVuF/ki0B6TdvrpmEezXG+OZXCCUfcBtayr
	 v/+fYNTIL2bCm/NRmjX9xYYMw9bjgRylwX5u57ACQAO3Bo4BCBURvVTv2/BM1webC0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvVBPh29;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41CA606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvVBPh29
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952c36154ceso719146285a.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661068; x=1799265868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e8g5+8YE6gsVSF/8I0SdjN18+QjIjpBlugeyREefb0g=;
        b=ZvVBPh29ZzMMN42ofZ1CkQv5eM/XFkc/oNHKBgt+iMTg0tkFnWu5Ow7rYus0nvdmnt
         6ix+yUYPw7z2VSfltyWg3Iph7RtZrzfRvILqHW2qbPKDaW8TFIidg7/jRqp725ZyMHVU
         BYu8hPmDVweDSIAN2H1nXNp9GT+4p8o0X2Xf0MWJUYhf/eoDTIo0xD6el4OH+CpNUFXY
         FnCX7UbIScaulPL5IXRqcf0BKnFgU+HXbJVfJ6iL8iLTBkWiUdIc67WzmQXVI0dShAAX
         8r0LCYH8a2TWph9Wf166wq8/8U0BJdpgtB4VWQWJFGyyXC/Yh5HNapb7zKp0zBnB9Riq
         oAQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661068; x=1799265868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e8g5+8YE6gsVSF/8I0SdjN18+QjIjpBlugeyREefb0g=;
        b=I/Ol1fE4tnwCqqIjkO4jUW/T2BOCQ+jlvEe2AuAnsOy7iyJ0/D1O7pcuOSsmm7QAq1
         KIVXjEkb1xHIjO4U0mrPjheAyVl9YbpF+4nhfyMRkjEeVizsH/L0ua135MyJJh1sWzhe
         UjNk4tlR7pSrebwtxW4BDDlZI/xdD7M17Eu+DGD8/JDwjik4XA6fwmm56E7vJr9bg5T+
         srt9mvOMbwC5gSFJuDhRq4v0FkK5KiRzRdu0aVdPlb9mGlDKfJsG4bJx2uMRU0vNU5Lo
         PrsgRnwo1yz7z/MwewhRn0eyr7VDTdWcJZjlD96iz7RKO13CK468GnnxODJuRUs5O4dg
         09og==
X-Forwarded-Encrypted: i=1; AL+hErGbHtu9GymnW1bnPPGaOa1k1Y4XhFRwP7wc5mqYUJHbksILGcY4RcY5g2pslx/kBMBxGYybO2rBr6kOGXATIFG8MS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqhaiwXfbDalzdy/ydmcsRvwhXFPcIYi3HLaZX2BtFFee+Lcfg
	zM1BYMoT24wZGZUdgniQqQ241NRFc6wyapmPzUlpmSa1lViSoef5ny4=
X-Gm-Gg: AZFdTZcr8j2+ypZqtED0obvdbJDuDWm3jzpYiscNsZWSsY/RfVlfNwjR2gwdiToCpRb
	AhXyg1FhfRuPehpjNTKsZCaeIN/aGVEDtba9nnuPkHYIG/9TtdL37bhDEF+0pdTAwW2/RPbZRrE
	aWgTGcqV95iQqwihDEP8Z9Rx4yGUBJU88V4FfqTvonakJ8WZVoVzO5NlgPquLK2/Ajv4sNfD7hQ
	iS1nPYAD/i2CaCWN9QirS3868A3nBQMrVkAA9Sh3NboNJy7JEQ2bHLtwq8ZuDDLkV9l47xZiZRS
	HuNoz8DCxP8gL5iXcPDUMsA4Z63ZZkxfil0Df7O296dSoh7aq5IVlZAUadUFTF0osiD6oNPTKKR
	wM2HXgX1BWkK0ZDcmCrUEis8wy5Hg7AZOFDquaAXQwW/TbCe/ANe0BXtED/mTtMHVQleYCeBcVy
	Jl6urtVLXik/77JoHjSzIpLLZz2Z4c0irG87kcevndycK+HydJLrDwVUkvUcuarJlUwsnGVgsu4
	zEkzWww2AXu/a6eQtJl0Sle2HbY1oyHmEUz02dBCuEJLo4FSueOYP2rDUORa8P25H5LpBnFMCkN
	e1WCd+q4imvS6pd1/MZ2W0aXnZesMtYRW28xwff5Jr3ZbxFbHTxIJhoPso9uIYETSFboL5DeeB4
	fA4ftU46Q51TmsNErF5YhsSX/0xFgHOZozfBqwvcfukPgkitDHDcqI4iSB/wOIOeOsM/WjXHcbA
	jihGIpK0yG1us=
X-Received: by 2002:a05:6214:4018:b0:924:228f:39ba with SMTP id 6a1803df08f44-9249fe0555fmr469171846d6.53.1798661067593;
        Wed, 30 Dec 2026 12:04:27 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm290702556d6.25.2026.12.30.12.04.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:04:27 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mark.rutland@arm.com,
	mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ftrace: Free ftrace_func_map via RCU in ftrace_func_mapper_remove_ip()
Date: Wed, 30 Dec 2026 15:04:23 -0500
Message-ID: <20261230200424.36481-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

ftrace_func_mapper_remove_ip() unlinks an entry from the mapper hash and
frees it at once. Functions that still have the probe look up their own
entry in the same hash with only preemption disabled, and can be on the
entry that is freed. Here ip1 is removed, and ip2 is in the same bucket:

  CPU 0                             CPU 1
  -----                             -----
  unregister_ftrace_function_probe_func()
    synchronize_rcu()
                                    function_trace_probe_call(ip2)
                                      preempt_disable_notrace()
                                      ftrace_lookup_ip(ip2)
                                        // on the entry of ip1
    ftrace_func_mapper_remove_ip(ip1)
      hlist_del_rcu()
      kfree()
                                        entry->ip // UAF
                                        entry->hlist.next // UAF

The synchronize_rcu() does not help, as it comes before the entry is
unlinked. Use kfree_rcu().

Found by fuzzing and confirmed by code inspection. The KASAN report
below is from a separate reproducer, which calls a function that has a
traceoff probe with a count, while such probes on other functions are
added and removed. It needs no added delay, and the same 30-second run
is clean with the patch.

  BUG: KASAN: slab-use-after-free in ftrace_lookup_ip+0x181/0x1f0
  Read of size 8 at addr ffff88800c182f80 by task python3/176
  Call Trace:
   ftrace_lookup_ip+0x181/0x1f0
   ftrace_func_mapper_find_ip+0x9/0x20
   ftrace_traceoff_count+0x16/0x90
   function_trace_probe_call+0xb2/0x150
   __do_sys_getuid+0x9/0xb0
  Freed by task 169:
   kfree+0x204/0x410
   ftrace_func_mapper_remove_ip+0x101/0x160
   unregister_ftrace_function_probe_func+0x946/0x1000
   ftrace_trace_onoff_callback+0x1dd/0x220

The ftracetest function-trigger and filter tests
(func_traceonoff_triggers, func_event_triggers, func-filter-glob,
func_set_ftrace_file and fgraph-filter) pass with and without the patch.

The analysis, the fix, the reproducer and this changelog were made with
AI assistance.

Fixes: 41794f190780 ("ftrace: Added ftrace_func_mapper for function probe triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 kernel/trace/ftrace.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 5b161959e701..5cb2d66dce92 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5319,8 +5319,9 @@ static void function_trace_probe_call(unsigned long ip, unsigned long parent_ip,
 }
 
 struct ftrace_func_map {
-	struct ftrace_func_entry	entry;
+	struct ftrace_func_entry	entry;	/* Must be first! */
 	void				*data;
+	struct rcu_head			rcu;
 };
 
 /*
@@ -5429,7 +5430,7 @@ void *ftrace_func_mapper_remove_ip(struct ftrace_func_mapper *mapper,
 	data = map->data;
 
 	remove_hash_entry(&mapper->hash, entry);
-	kfree(entry);
+	kfree_rcu(map, rcu);
 
 	return data;
 }

base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
-- 
2.47.1


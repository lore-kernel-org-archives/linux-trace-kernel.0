Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572463;
	b=G5E2mD0BA5l7ZqAIEq2XILsEOlSxTVSS0FYab9H2XVGf1zheGmpLe+PLTIQO+6gFMp2f
	 aagwEwgcwfz2ZJZEbPfH5aGYP9/sQ97aXsmji7ma8/ZaBFOkAAeozRTKQMvwq5/x9ki8g
	 AvE4k3I2jNM7LUH9Zsc0NbmgLOI613PvmJRH5IHbKndnBqicbtOPmZMNswI0eI7k5nhsj
	 Ss3bnpu7j3xqtrZSMrcjmVmIek6mm/GhADVff/GVGCi3iYvr2mk5O87V9koEZK3Hm6pNm
	 bJycAjyXV8NbYm/mkKdQjLupessb7HrptfMVwXRD0mp1e9C48kFVSC5Bf9FbgNI5+tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
	b=ZWpbClWxQdgTNCKeOkOjv/TTkeUJKmCxSIXeBlQ6Rjvsbahe+mYOD9qc5Msb8imbZJQv
	 /weGmbHILzHEpMcML8og3Iig5bFu8mpOXJ9kUCKVedMd80u6xWi5FhbRNf6UfizeSuA1s
	 QEmrik+FknvZb6mO/W+/b1Atl7VpzFN95aoK0E/19VcfcC6hdy0v2xGmT14c8viEIOdni
	 oqtPRt3egFuoN7Fba2Y9asM26Ww74cdCeCFB6bGkzz1xd0rzr/ZLSTVexBEMynbYCmk8N
	 Z+F17F49qNuj91iGa7ucPj+dLvhHgPdhWVnjw+aRmWksXoMysS/8Jhc18ypTOrqHNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6mqhAoZ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66527606A31D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66527606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6mqhAoZ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso743299f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572462; x=1798177262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
        b=n6mqhAoZvSQw1esnWsVjNcpHspN2CpIX+/DH53KKm9g9TF0H/fhSd6XEKti8xxw0J3
         VoYrflOIfTXvDgbmYhLOvvMJzs/n0mwxroC02kFiDo9X+AiBASHVP06xKICh1+XlUh29
         Yi0xAmZ19EEEknpHmy68Lo1WTND4uZ5NHetWYtsvSHRLgnCFd2lnj9XC/xhU0/kN7G8+
         isa3qyVdRWr4gdB9E8TOkErbIqA5iCSuDxc1knpjKW3tXfnMISrWymi190pvkSwLDNYt
         7yR/4vduK9Oz57TWQMpBb2tsznCQ7Zt7aROdsTFmwraUC1al3wU4bu2caIWwpWNNy1Lp
         ThnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572462; x=1798177262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
        b=l1MW14NnLv6MY3nKjNgZdWxsmPFWz9D1SgI27Xd/wzU4+qitV0UBd0wWeAupJT957n
         9C+pnAmz2OiaYbRYIOxgBsavm6MzCSW69ytzzf9WSHeYw/sX4mxwbLc5NBRSrqkq3AZv
         zRlADb/ShXa9i6fXSVhJzQxuRyNMdwfKwP0djCBuJ2CChoFSpzI8NWOnIjeqUJTiQKS3
         CFMLyn89WSCc5JIZ8pkbH6CjTERRVa2jSMncNWV12vqbOF7XCie5JabXtjhNvrzD9WI2
         BNzGf+Njq6Innk33IGQNpIhFG444SdOhLYGXzvhHiQo6Rc/pW+ol/z4p8UG5+K2ZJB/e
         02dg==
X-Forwarded-Encrypted: i=1; AL+hErEvHwch36xST1sOhVaRpR+pF7883C0xlJ5judM5eBYOClq7uvGbhw8tnv88xK/3gahAjvM+QRdAW7+zAukwgeioE34=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr/3lq2qCA9Wg0UWXaxop3MpZ0di/npczSStJnamERO9uKTsdQ
	Mf119jDjJ91aAnrVwEvMDUXdZnAYh23P8rn2+8l6vHBgxM8WERzDeTDt
X-Gm-Gg: AZFdTZdmkNu/nEnrfBGYjg/otmpj/a2eEWRlCiICDWNL0rZ+aAnjngFYY2o+X3YLkaQ
	qXwT8JEejJrZIoJOMa4vsS1acWeBICXIvP/xoF6NRvvlpuZ6d4ab7NZY9iFPZ5lobxFEdxxfCHH
	3zwfyhjBa7Cil5khC6kklNIqZ3wEq6EQT9tTnXqn9KG5LNr5FEFO5cqEG1BLZQAFjYHDWycnNR9
	8w3qIsE6GzG3cb+z/Cl3cWayO+JGeVxHjyyAiPDXjlrFWFy7M8oGpFmyyiL/fkKGAEal7uZjpyx
	WeWQWbAzqcB1BR0PCU2/ynNk0B+6m2dMcHyNz6SFdMzG/GLnft/Y0prfw8RkQn9UxfpHxdfbuv2
	Mmt/eUnHdZML0AG57DJuX4pPJJWl3o7vkvnQqa8qm5HMm0ZcslXY2A8rhQzq2PI73c+a7owCl0M
	hKoWv0QkJNh7zkng9fsokznpL8gJQsd+IvJqePBQlKIKEr8FsBdJ5+M31QPsXs0QRsqvIJamrZk
	ZQJ03//P8xIuBsJZ963jTGcpHuwZ1osXuweZX6PQDBvX46kpSYqwyYovKyDQlJywoLybUDimHXB
	j9BNsIvJIiLjM+H20DMTamVyNe48S+k/2G0/NNvJ5O8t3giOWLz1Gk/usH/blE9oDICiHm6JB0o
	i67EmWrleNcHhKwCVeHR0hsMjpwrPjIVST3BBbbdcxUFrMNY2QVF3zXhc
X-Received: by 2002:a05:600c:3e19:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd9e0f7d1dmr60629845e9.33.1797572461590;
        Thu, 17 Dec 2026 21:41:01 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm264898845e9.13.2026.12.17.21.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:41:01 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()
Date: Fri, 18 Dec 2026 05:40:58 +0000
Message-ID: <20261218054058.11514-1-devnexen@gmail.com>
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

ftrace_dump_buf() saves tr->trace_flags in an unsigned int and writes
it back after the dump, clearing every option above bit 31 now that
trace_flags is 64 bits wide.

Save and restore only SYM_USEROBJ, as ftrace_dump_one() does.

Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_kdb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..0795e6da7c81 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -23,12 +23,12 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
 static void ftrace_dump_buf(int skip_entries, long cpu_file)
 {
 	struct trace_array *tr;
-	unsigned int old_userobj;
+	u64 old_userobj;
 	int cnt = 0, cpu;
 
 	tr = iter.tr;
 
-	old_userobj = tr->trace_flags;
+	old_userobj = tr->trace_flags & TRACE_ITER(SYM_USEROBJ);
 
 	/* don't look at user memory in panic mode */
 	tr->trace_flags &= ~TRACE_ITER(SYM_USEROBJ);
@@ -77,7 +77,7 @@ static void ftrace_dump_buf(int skip_entries, long cpu_file)
 		kdb_printf("---------------------------------\n");
 
 out:
-	tr->trace_flags = old_userobj;
+	tr->trace_flags |= old_userobj;
 
 	for_each_tracing_cpu(cpu) {
 		if (iter.buffer_iter[cpu]) {
-- 
2.55.0


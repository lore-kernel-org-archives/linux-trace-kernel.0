Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796074;
	b=fLgrqEBKUjLXG3cht0O0ytKvPtO77J63gtj4vQPJMIf5ovBtm3tGjKk+/gKpOKdwb4Ky
	 o7H6pRh+UReCEQdYf3NJutCpUvedlnfASiBEAlzO1D3xTiLanoRaE7ld42tF02ru+Tc7p
	 COkD3/ragQUusOgmR3kx/8hVlFTt+VsCloSE3A+YvxJAmripBzfX1N5uintmcKOlcCLwD
	 Pv2b9KGySnWJ21M/2afXUUsJtphdLJhUHX0CV1HqpEM7J+krJu0a+9ZS48V8QSLT6cmMl
	 TSu9vS2Sh2/YAmhBZ8fezJPm4ZbvuqwGK+X475qbwgB9ebEnM09V511wttNCjsv0Mmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
	b=rTEN/waHFJx/TMZztmok9v6pl8GMdIBzZOcSxyU2yh0t0vVAvuPNJeF01gAJH5fJpypF
	 eDn1vmdE1LHHs9gL16vtcvX554OI1Wr/VMhQUqsLLcT8jRAMv6H9Tfqqg8E0hLUMI7qj5
	 KmBxzqDe6dB0LqRfLQnwXz86XZ0dBsGl1TduiSlEZAc8CGCrQBodf2wBNUTm2KsPl2Q0v
	 jnWduwcrmXi8K3hcB/r8+Ne6o9Wpq6B42s7VqJId2NOzYFr/pDQeeIDievvo7fVA/VIXC
	 jP9Tlim50QckVyTXiXPgFYLTC9AQ/dy9gBRuO3opgI/kWrTtbyKmlQ5CNcCVlbml9Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="agrV3Z/H";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F181606A684
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F181606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agrV3Z/H
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso19193814eec.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796073; x=1799400873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=agrV3Z/H3i/EUI88ef1msZMbZy3FGFq0zpLenXqD8YnZxK1vPNst1Y8PlnDpZxzBAo
         FGUct2+1UzAg2iAVhaaurBSr96J3v4zRdtSzXGAMpEL3T5o1tL3/AvRAxmTUMW57cr+m
         eKbhJOPfvVR5vN65Z8rCjIAdv0oBgWqITQZrZqupgIG/WVdjaphVDC8mDgphsuryema1
         NdRnD6+1T3QSmc4008+ozkhC/j4R4jKlQqSSSlGBmTnRsmLveCHSAyo1/CRZG03eP8RC
         iOONHvSYREUBauT2mxOmEEDE3BZI3ybHaCHChY8rO1aFAYgZObdNUw2uDhNUa1Y/bOyO
         fwvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796073; x=1799400873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3DkZwboIsFsSNygzG6sO9GZqHQc1qqOXc2esJ4mG1Q=;
        b=Gx1q27qj5qEAd2ToQ+19/+/+Sty0JfKYay+HH6wx444Ef4N4ihFboJbSHDAsQuzuZR
         zJyqy+AgmsYMPnU47RqWldAI9xwzllb+QBjsATZQr1FNROsrrEmAsWyegdX2Aun45Ils
         EDm2GCwMDH2xd5BcoMHzklNVzVCGwDqIOBpE+uBorqzblBQyz8RcyYC/ptiX/kpBH9JU
         GNqbdM9ZNsn/Rc6VL5P6W/5+Y/KDsfz9DTM+Z0cIDzi6W3wQR99wZeH+ILdu5+pGtU46
         gN0KbnhTwQX40aS9zKYXQrXqoS9k1SyxIGLOZSUaa8kmgkJLE0xIS8ojARd3RUex0PPd
         rRYg==
X-Forwarded-Encrypted: i=1; AL+hErFaussat7aEZNQPv5eOD7eSSzL+EumC5Q3FbPfXrAlF2DAsjr/U4AIENiO/Q/gBWnxus+vZ2zrcY1T0Qju5KUtsNJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtHg1k1kGJ9l+4MH/4bzeliQ5TibK692Ae73VuhV/sVpOFKX1G
	WybuPib67Aagp5jyWEP/UyUqRWrb/dAM5XgxLbStcNGo/LbvqUy4TURF
X-Gm-Gg: AZFdTZef+aXacpma3hSDmiEcnVzcS+ZamCi2TzN1oa9m7/VqfOkt1rN/Xl6apXItrz8
	LDQDyYWVi8thbYn/g2RKFI8T65Xpo70EWRD50H17BrZ471ljTL9TzpNxuAu/M+2a+9psgmJJ8Va
	CpQMI5AbQaDkAMO26R53HPqqs462DlUl6IhnPrjBj5Gkt8wXXnnZKGj+J1rbG9pNLaGF/5QW3kR
	odryvL1/bkCfOKZZwxMU3zbsMVE4SgZ8Gr+uQm8M2kO+c8vm4/ADPfsucooUNqniV/oiB7oGhCY
	Q9HXgRQcSg7w0O/BBFTGmjRsS6qdRuU/YFX52RUYIyUm//9lLVf9Q5aWiqlJh1Hh7RenleQsab7
	JXoRQZ9smAe4n8g3N//LGnSwBmj6X8dxP3FWvks0nLZnTJy0iluPQ5uICw9sbwa6JKarKgWVwO9
	Rm2kgLUpVmA4S8xeKSBp0TlCNjScgaYvK7UdRJAcEDx0cctBn+67GZQ22RVUUou5lsG2lQ0vv+U
	sSWgLes9dgv6o6RHg+2eJyCgb/it6zuwd2yBrKgDXtPvw3IujR8onObbx6Nw1UDB+1DCuqzRYJ/
	7BFNQ5wSCA/8sonfl5DxJoGAu0RwIf2DucARzLwcHgwYVQ==
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr44880603eec.6.1798796073346;
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:33 -0800 (PST)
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
Subject: [PATCH v7 1/5] fprobe: Support comma-separated filters in register_fprobe()
Date: Fri,  1 Jan 2027 16:34:18 +0700
Message-Id: <20270101093422.1854878-2-congnt264@gmail.com>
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

register_fprobe() passes its filter and notfilter strings directly to
glob_match(), which only understands shell-style globs (*, ?, [...]).
Comma-separated symbol lists such as "vfs_read,vfs_open" never match
any symbol because no kernel symbol contains a comma.

Add glob_match_comma_list() that splits the filter on commas and
checks each entry individually with glob_match(). The existing
single-pattern fast path is preserved (no commas means the loop
executes exactly once).

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/fprobe.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 7b34a0fc8e6c..b2c039ef8b7e 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -816,12 +816,38 @@ struct filter_match_data {
 	struct module **mods;
 };
 
+/*
+ * Check if @name matches any comma-separated glob pattern in @list.
+ * If @list contains no commas, this is equivalent to glob_match().
+ */
+static bool glob_match_comma_list(const char *list, const char *name)
+{
+	const char *cur = list;
+
+	while (*cur) {
+		const char *sep = strchr(cur, ',');
+		size_t len = sep ? (size_t)(sep - cur) : strlen(cur);
+		char pat[KSYM_NAME_LEN];
+
+		if (len > 0 && len < KSYM_NAME_LEN) {
+			memcpy(pat, cur, len);
+			pat[len] = '\0';
+			if (glob_match(pat, name))
+				return true;
+		}
+		if (!sep)
+			break;
+		cur = sep + 1;
+	}
+	return false;
+}
+
 static int filter_match_callback(void *data, const char *name, unsigned long addr)
 {
 	struct filter_match_data *match = data;
 
-	if (!glob_match(match->filter, name) ||
-	    (match->notfilter && glob_match(match->notfilter, name)))
+	if (!glob_match_comma_list(match->filter, name) ||
+	    (match->notfilter && glob_match_comma_list(match->notfilter, name)))
 		return 0;
 
 	if (!ftrace_location(addr))
-- 
2.25.1


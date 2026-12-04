Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402203;
	b=UXNl415qLTEDyE+0AWfCPffYaKmdtIKyGXh6uO8Q7AJcRe+YRqzfeqhaINyzMmBBOB2f
	 DFIikvkvmLm6PNbyj5fL1IDxfv3/oF7rRTbJ4c0q4TlL/th1HMa82aMmI5lOirLbAXxTm
	 1CXeIlI7UQd/NkRZxvUhRC3Uva2D2DDR1NnJn5ne0QL+1OEFrG4+jTmJCoLr3ehiOXjcd
	 V3U4NFap1BrzSUAmDn7eL9qQi69nTusCLygRa1CjOHQY7lkEynj6puEO5X3bgbllFTtX5
	 htLqfC1I6u2FvHbwa2R/SgbiHzvzjo0FCGY7YxRZ7Snpv+699u8QBxZ7C1iCiUrzRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yBtDg390XssWqUB1VaHbjlBP2kLIyM/oNW7uuTXJDAo=;
	b=cgIxDyM2Sm94OYiDIWiVAyCdSJEYB/C8YnJ6bdyjgG8ByJq8gIMXd24GyzbwGKxVC/CU
	 BnBdQ6mmgslgUop8wpsHXSnSs5humVrefUyFt0HnEnPpl69kuRJ+DyvayAQPyt7XDcAPu
	 rAWpt06Y3ImL8N9qQhUaT75mqGYQNPFYWSwk5QQMJn9E8sqUYH4Z/zwRQ40VYW2ySwBME
	 1cgFY4sHiYtfDDnUzhTNMQdDl03tI2SiWo7ABZVDd+8ylgEd1DMkj9CvGvsTxqe0eOL4l
	 h9926xg1DZUifUJNlP/lky3tQB3nXZMEulVcb51CWZ+mgQdrHBx89rnaN5ljNg8EAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gO5SD5eK;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FABA606A322
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FABA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gO5SD5eK
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so477322a91.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796402202; x=1797007002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yBtDg390XssWqUB1VaHbjlBP2kLIyM/oNW7uuTXJDAo=;
        b=gO5SD5eKG64haMO+jCtSSou3yXnuBnztT5sljhFRwXEjSUU/PoCcI2lHUQYtLyyiDk
         6R73uaCYpfvxMJXZrvLs/ZAgHmYl3753gagmFzUf0mFPqKjSncCx2flRh/8yLCdkJyca
         qay6aNGw39nj1ZcpU3hQAjMnJLP8DOH3XiHsOTIcpKCu/0Uk/q15vvHk/7J98ub2DpbM
         nHJVZUCLYyKszYgtgWoAkgM+HTVQHU7TiopXSb5vY3w1dCmsGlm8bWebPZsjw96Cb4gm
         +zlmismDwb6ycBf0XbOv8f9ye7yUCNyb3apfeeor0YDxtErB3a3/KN0lrsP2GkDfdr/p
         3IvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796402202; x=1797007002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBtDg390XssWqUB1VaHbjlBP2kLIyM/oNW7uuTXJDAo=;
        b=YVMzLH5g1eS7mYkTPee/HKdUftC/M4rjpf6O+Znb43AFRHaS/BKhTiGpZ9gcBQaf8E
         DL34Dbas5bfSGrAvAqkTYfqmwtjBWkSUsH8XRXQP2yrFiToIr5gS27LfkZlAO1t55OiD
         52DOeJVZ7h+F8pr338l+UCHOtA5tvg9Dw9AQFnHs/ehPGcaZAAg6lZGrs5SRYaZdK3ot
         +FFBdBfwLsGtopBQrH6CfeSPoG+cYTyWsKHAFMTo8YQZG9utstauM3ZwXHTCUoBstbH2
         +Ag95FpZdm+b3arSYOrk72VrOJD0aA6iAhJU5DWwW3Sv8jwooTgGUte+Wv2LtH1ogpd6
         qcMg==
X-Gm-Message-State: AB4q+uHuSO1PCU/yZl3g7ADz8DssRYZnDHB7DrCzitFO5J/Uhn1yAnd+
	MM1Rav3s3EqV3W3drxF3Oe0WCT2D5u35ccwr7VhhibqmEF2JV4Berdb229N+x4X8+TQ=
X-Gm-Gg: AZFdTZeDlSiwwSNBImrif3A94RdWbQs2olCVoXchX3YZBx4aDVKOty+wnkITTVzGqlu
	gq+w2BcTt+JuJ/Ga7Xli3FLhpfKhPf5tnEdwerVt48+pf/qdR65bx3TMk/fz7ek1G8HSoMcZY/h
	c9YVHlqO2pPAa5WsCj7PjoU0RJo3tPa0Z3HR/92ZEZNbxO+twVap8EoSNV3U6eykJnK69W5NilT
	aS8G5mnvdf0YILsaJ+LR6lttC1O6shgejuu9kCdoHZIIBKfO+oT3BHoNsSEFHlMfYEqCUzfE5w2
	nx3va5XU4NEzTdQ4Mi+FX++GugwfB9wxQEu4huLOsxT3yOr79D018l2loln3zdSHAFDPPd8gGEm
	F3h3i2BRxX0CIZR3dRbmypu2otm2FcOiKtHpU5lNpcP5OvetwI2DPflcectdWhy+Rq4SO9eueyy
	4COdzsXuTIkWWRych9lACj+5D0N/jSsi4iuNssAhZZs+y+Xpb20npKLq5D6Znffp4uiOnhAhPbU
	m7C5bkiiqhE0Rrg88d6+ybilW7wEn8kXbFnOVyhqDRY/hQVZr1356O/EPVojV6AwuZZ6hT7Jy38
	rlCGU2U+VYQ3wOA2ZJFAlKk9JEQWl2CpfzgA5HzDaFjp7hE=
X-Received: by 2002:a17:90b:4e84:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b5e06a2655mr2201446a91.52.1796402201835;
        Fri, 04 Dec 2026 08:36:41 -0800 (PST)
Received: from localhost.localdomain ([165.101.49.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm4682299a91.9.2026.12.04.08.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:36:41 -0800 (PST)
From: EisenWalds <aerovynqueque@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	EisenWalds <aerovynqueque@gmail.com>
Subject: [PATCH 1/2] tracing: Clean up find_event_field() assignment-in-if and type truncation
Date: Fri,  4 Dec 2026 23:36:29 +0700
Message-ID: <20261204163630.17660-1-aerovynqueque@gmail.com>
X-Mailer: git-send-email 2.56.1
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

find_event_field() assigns str_has_prefix() to an int and uses the
assignment as an if condition. The int type truncates the size_t
returned by str_has_prefix(), and checkpatch warns about the
assignment-in-if pattern.

Separate the assignment from the condition and use size_t for len.
Also drop the redundant initializer of p, which is immediately
overwritten by the loop.

No functional change.

Signed-off-by: EisenWalds <aerovynqueque@gmail.com>
---
 kernel/trace/trace_events.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 394d7cde1..b5cbdd31c 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -263,12 +263,14 @@ static struct trace_event_fields *find_event_field(const char *fmt,
 						   struct trace_event_call *call)
 {
 	struct trace_event_fields *field = call->class->fields_array;
-	const char *p = fmt;
-	int len;
+	const char *p;
+	size_t len;
 
-	if (!(len = str_has_prefix(fmt, "REC->")))
+	len = str_has_prefix(fmt, "REC->");
+	if (!len)
 		return NULL;
 	fmt += len;
+
 	for (p = fmt; *p; p++) {
 		if (!isalnum(*p) && *p != '_')
 			break;
-- 
2.56.1


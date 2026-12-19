Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686953;
	b=c6Ge3GsE0lEdayka4b1t8a6ZA0MWDMgRPSbTW5vPktqjZ4mxzpGi16sSHu8nbNiInLQF
	 TmY26Tk4cimtaWCSzyxen9bTP7CcP+D2MHHjDTlhBoldUD/0n7uqdH9LOheKrmwze3nQT
	 XHweAcvnOwp0WPmro0MzpeNo3QtUYLzkr7QE/kukeAD0wqsgf12tU+ph+p8t2I/woSV/G
	 5tr2C2FIerhwhSdHH7HgEmSdY59h7hdDyrF2Ack4Eyowl0WD5UdJhvaZbV11ls+Jq2UGK
	 CeuBTHJCOo51eGbq0XIUO+aV+luPi4TNmMg6SkmGr60P0O0r8/Y4YRLLIbvzAgxXK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
	b=3rq44y4Wth4vVRSQ3X9k8UOveicuMEBnunvurXUU5tJQcIOBPj/Htc2ttQyY3QwEMsjP
	 Bih1YNnN29wGvrf4Ano1CAai2hw2wNVJSwveSgsXsfz8zy7VQ1/QV0+Gww/j4A5deX3dK
	 /UJ/WJMipw8m631v2rA+EIJJkLHN83uNo75P0Rez4uOjydSnN7fRNiLbaIOQyZaSt9P4n
	 BrkeeowqI4/2gh+lqHUuGKe865iXkVVBoLoBE3d3abvR7d4+CSbHBMisivLNq9+yjYyiW
	 FhmDLXwvf0CdgtqUMfOpOfbzp5FkGtEjsU4qNCI4XaQlVmggYWb01cWKAsyddNVKCcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGbXxHL0;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FDF606A334
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FDF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BGbXxHL0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so19358245e9.2
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:29:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686951; x=1798291751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
        b=BGbXxHL0pfdY3tn2LFA81NpdTxifIIFGL8pX0ngi/ZZmH8C7FymP/HW1WOsqDo81ok
         8QqtKe8EVHC5tsiKUdU3P28xiYxJN/0gpwFpFf2XssyZey06ms4bYxg6GtgpZFNA+EXF
         iyexI149jKmScsYofMGGVPZg+Guii01qn3wUViP56W5EdvIn89R8jyOhSrjDUUJMUhQM
         b5+JQX9+6iilS6yL+hZToFpTeDF7+OI0baapNOrm28iFaRj91KSdvFVyiVMLDiosQAr5
         v0h9UwIxMUYGiROgW2hudl89+uUuDae/LYg5zZM+SjeFDAaM0I/WSJ3AOxbUDKEYOEx/
         gxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686951; x=1798291751;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bO4zlhjx0twd3ResKWIi3nVFKtE8VjDi9og1R5NoIDw=;
        b=PCAsYJ5aeTMuMvOw6C5shOO4Ru4EeP/S7CfWZJSMMHbSB58tT1iVAZ8SYdKtDR/69J
         WVb7z2dkmGJyTlDtogDOx8F64kglCNog/+08Ji9aXvr3Tlt+eRW0JcgwPxFcUPOVEZuI
         6rH/91JnDCpz6IaTK71/Dr1VS67TYut7NYhcp7Xnfg8AWOu9YfN6reCV5xEuO2aO+9+1
         8b6Y+a4YbQOZTOAjlfFt7cQvPlzdS/NEQfI3VHQCV8BFhthGMqu8w7qWbEEG4flt6VXS
         BkE7lsrjVSDnnIPtMHsAtCel2koxwAJsrf8hTh+YF5MJilYt29Xeo829GQosMkhO0twB
         t40Q==
X-Forwarded-Encrypted: i=1; AL+hErEZObcejlg+QCrFNE2SeRV0LE8lovV1PIMrAxvTsccTrPdfgPxpzmb1k8JDd8QLyu4CQDUWlMGKdrNGjlctO6qoV4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwfgwAMjOXCwNgtc0bGtCWI+Tysc94bA0etICb/Ja+eyENdop+
	PHASqk7wBm4Nz185NFkvmd56u/YcysbTgEXhQF3okU6OvzEO+Kvfn8jj
X-Gm-Gg: AZFdTZdnv9Tnbvxs2ql+7c42g3xrl4NBj4DAmjf68PZzSfNQZP/6X+Po5YM7IR8SpzG
	n9lZ4Mhc9FjV5d6YsvqQU4HSX4P99LQSPpaoM0C8rqC8m1Pe7lxh77u+jdYHdg04BLgORXzaJ3X
	yoeAX2ERiSNVptYBRO9Xu3ZP3TbqTYBHZ0PCmDvFLNF0mxalJ94r/0hJXRewWbFdntZMc1ZWz5N
	TlSaVb/DTCBFwCB0cbs2xYbC1NuinIGgm3I+9Ebq3CQHVRRSX78m+SV5Cx982IRuPUDIWz4DyCE
	84N4VX/n0HJmYfl65pqx5n2oWOQMK2jQB078pDp/O/L+x7E1jLSZZlv+0Zy45fR41yuomhsgBts
	ghlUK/luzHFMQOGTYDh+g5uqEQiUQPxWT8wBfbEqY+un/RSAwtBMayTl7V8/RLQEYvlKwlOz8r+
	dp9GxiaeHhQRQ4FvG1BL04fcl+bzNzu+FIp1LxYxbVKA/CcLEMhlphQRv5C5c+SmWc1D0DsT92g
	2kYy/AHES6YtJqg0PUU4tG9Xk7LKl5Z+vlbZtGGe1Se/LV8yxVjmZfNJ9iA95rh2FE2ZYoMMjLU
	isIApnzv9001R3yNWli3Haezrvmg7rDGnyhYlqV2V0BjjaMoXbErtouNgLa/3UKWrAUtJkFrDoz
	QdKc1NyEx57yynFxzl4nKzpJNzkFzPf/9Nqc=
X-Received: by 2002:a05:600c:4f4d:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdb28c2766mr24194295e9.34.1797686950780;
        Sat, 19 Dec 2026 05:29:10 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm3156504f8f.17.2026.12.19.05.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:29:10 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Drop the buffered event ref when removing a filtered event file
Date: Sat, 19 Dec 2026 13:29:07 +0000
Message-ID: <20261219132907.132188-1-devnexen@gmail.com>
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

remove_event_file_dir() frees the event filter without dropping the
trace_buffered_event reference taken when the filter was set, so
removing an instance, a module or a dynamic event with a filter set
leaks it.

Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_events.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index b7246a0c6edd..5a22e449173b 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -1364,6 +1364,8 @@ static void remove_event_file_dir(struct trace_event_file *file)
 	eventfs_remove_dir(file->ei);
 	list_del(&file->list);
 	remove_subsystem(file->system);
+	if (test_and_clear_bit(EVENT_FILE_FL_FILTERED_BIT, &file->flags))
+		trace_buffered_event_disable();
 	free_event_filter(file->filter);
 	file->flags |= EVENT_FILE_FL_FREED;
 	event_file_put(file);
-- 
2.55.0


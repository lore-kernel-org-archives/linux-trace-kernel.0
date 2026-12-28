Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444838;
	b=5GTIhLqFRGvZ9d8JgAAP7dcKK4NVUAciJol7J9YL0oy+qOnrIK2tjCSYwPjXwogG/j5X
	 +KKQ/+mPu6Q4Ng5+3HqfzIalfaezzoh9ibWXfV/UhEWHDWUyUQtLvme8nVHHtMtfBxd5S
	 eUbgCJgLgyOhRDL4brm6ejoRaCtYnIdjVsAzUKtEpKwSfciiEpiJWcBk7wMRvLHEpqNc/
	 Dw7BNL+dUZ6rbNwySdEJbrDy/2pJbfJulAJXmA5+mYMswoGQg4PY8ghjqeac2fbx1syG9
	 EkiCYKZNluBt4wZ7CkoM2sdK8lBldbWvioZ97n8VAnenRbCalNpQLn9H1USXw2x8QvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iJbqt4sMRf8Gj14NYAmorRW8ORwxkHLXS4OzSEMH1Ag=;
	b=boSKSuH+fZysXAjXrTjrZZFNKl5jX7Bo1S0VRAr6wZPo7n/l9xaoGcnfFnPATYMOMIhN
	 aL6SbRfq5JnCIblWSNPcQcAm5O8BLb8KB2eIER8ppeujY3/mNFogvUXKpK4Lz8YWtwym/
	 o0hK/rQHcGgqWPEgG649JmdKEZZLP/5GEEV7M0Hc/QEfF18HLEUnVbbnDLM/ThZl4Dj7Z
	 v8CHDW0xIU0teIzqw1HG9aDbtAxr+LGc9Pd9j6gChx4JNwdWzxEOGDaLtm+dmG4ILFtTk
	 sKJXsOT6uQLgYdj6kU1srekAfgW+i6zWrVo+frLCtEzCE5QIPbpZSPHe5E5lcrbxi8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwetNYxP;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219D5606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwetNYxP
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so3128300c88.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798444837; x=1799049637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJbqt4sMRf8Gj14NYAmorRW8ORwxkHLXS4OzSEMH1Ag=;
        b=GwetNYxPSCEw8zkFfenbqretO0xcJaWWMrr8ZSogCeMyoCNqUcAqW34FU7/Gt3aUu7
         PeRbLzbfiSxHabliq+odEsGF3JCU5e18ekKlt/u0WlKk7O9e4ZCSxlxycy+u3lnKoKfs
         TP9j2BAkL2m98bQrJLi159BZMmnocTRCvEI7V5gLo3wb+Bkjy5XUgvT4G70lXGjhtzX+
         52siZyiTobJxkk6MQl98CYVFIvbIAbcjfmJFs+LMkpd/KPU4FI/P5sq3LzMv8hBS8WD6
         N6iKcarVsqrRZDLv9hCxqYnEaT0KsobqfCdnrTqnOvyUIl5nhQiy2ITnVbHtz8zmNpGF
         zjCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444837; x=1799049637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJbqt4sMRf8Gj14NYAmorRW8ORwxkHLXS4OzSEMH1Ag=;
        b=KWkpeoD3Nhwx/AepafwZJgjWYSO2b4oB++tWQTTwg/E6fyB6yAOvlfdWeIHpd4ll6P
         6+QGVjY1bTRSos5H1MnZTR5zE4uRs6C0PnWGgcVZAcaTeLxw9ttnsOqqhgkxk9YiF9xf
         uhsfo+26BVkJF/WWv7ecjutRX/SmhiEpylsIkVfyD9RFy6jFUNewr+VnVVwxNj8V15QH
         8WgPLcDVWBcltRm1kxCrgWLqSS00r7d+6e0kpTrQjIbFRynm75O+Ysp/BVsn6Lw58/Vn
         7cWjpkxATldptXiWRWClhsk2ecNWlKlIdia1/a+1GSK2w9iehCDACPMBVqF0SxT6IhEx
         guMQ==
X-Forwarded-Encrypted: i=1; AL+hErF+ohpkY6D9y0E6PrywdtQiogRhpCqSUilLT+L20cA99jnic9ZuJDaNOTzgTop94nQWTJDbgUHB0d376dHZxXXzaG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF364yR7ivA233WgBuB29ZWPIZSykiINtLyYPYpw9g7OESHMquz
	sKUkagfQy78n/jwudFKDnWEHCSp4z3Oq7KP2cHG5YQrIUWbSkSYgvGIlUkIVkQ==
X-Gm-Gg: AZFdTZfNOmnnvFAb6KYNT4pwbfxVMpGfF8OJIuuHSLUB+7YQSreRI9rk1QIheoDW2Kz
	DHU7PhYH2QSmfhFvKlDxj1oZAlXxq4VBHnclOYCOEdkU9/XDUQfPV/6rP5Z6PxrgdJW/HA4EY+Q
	6mkLNSSb4/LLKRVylzrnOTz95Ea/alzZuVVjP5DCrC8VJxkIDYE4lzDFElbsfWoT7/74QbT5s94
	IEvoikD7ekCdwSa5Ajxiwn+5u6kJ6CIlmOSDchq+xKHK/SqedNSgXe8NwpUz4LINA/XMBuWKlHk
	4KqYdPPZhH8unahjybnwFW2yVvsTVenwqaJtxRqhxIoCdy19Y0aG5BIl4HmWXkzF0mlSsO89XO6
	BZWzQdj0V5YBmYubkbK3Ss6WVgu3uxgTYGTieBe1sQOPh/Osecdhi4SW7zRfpOTWXIhcrMZFegp
	GC3F2qqpIykgz3v2PlESwA/vkTEjoS4nc2X7DWJXhmd8WbFYH+GRNqwLK8i13taZr2PEhGJEla6
	jhHtWhpd3FmlBgbump3NnoXpCgQASXfmhm+VknmovjFPjXt3c7ocep20Wn18NV9A4fEY5bmM6Y+
	teHNU0kzOmZV5Os0MUMuIVWWpzmnVkegW19qjVWlyvQLww==
X-Received: by 2002:a05:701b:4506:20b0:1b7:8093:dd17 with SMTP id a92af1059eb24-1c9b210df1cmr17096423c88.1.1798444836978;
        Mon, 28 Dec 2026 00:00:36 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm80810824c88.7.2026.12.28.00.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:00:36 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Free trigger reference on enable failure in register_trigger()
Date: Mon, 28 Dec 2026 15:00:31 +0700
Message-Id: <20261228080031.3664881-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Both register_trigger() and event_enable_register_trigger() invoke
data->cmd_ops->init(data) (which increments data->ref) before calling
trace_event_trigger_enable_disable(file, 1). If
trace_event_trigger_enable_disable() fails, they remove data from
file->triggers and return without calling data->cmd_ops->free(data).

In event_enable_trigger_parse(), the caller already holds a reference
via event_trigger_init(trigger_data) (ref = 1), so init(data) bumps ref
to 2; on failure, out_free only drops ref from 2 to 1 via
event_trigger_free(trigger_data), leaking trigger_data.

Call data->cmd_ops->free(data) in the error path of both
register_trigger() and event_enable_register_trigger() when
trace_event_trigger_enable_disable() fails.

Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace_events_trigger.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 34943c648fa8..b82875167954 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -726,6 +726,8 @@ static int register_trigger(char *glob,
 	if (ret < 0) {
 		list_del_rcu(&data->list);
 		update_cond_flag(file);
+		if (data->cmd_ops->free)
+			data->cmd_ops->free(data);
 	}
 	return ret;
 }
@@ -1899,6 +1901,8 @@ int event_enable_register_trigger(char *glob,
 	if (ret < 0) {
 		list_del_rcu(&data->list);
 		update_cond_flag(file);
+		if (data->cmd_ops->free)
+			data->cmd_ops->free(data);
 	}
 	return ret;
 }
-- 
2.25.1


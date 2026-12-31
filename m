Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688366;
	b=urPpeX8MHf+j46op4R5v5bMiJTnP/n1mFaWIkBMQdmIN72z6xG5xSH/Z3Jpc9FtSdzdp
	 NDEKG+Hpx1NXEkyxnRooLilvieFjxieI71r5ND8yqhefKy7wJjZY5QWUa23CymI1m/FZl
	 CxqLRu0kuIPdzIEW2WWEtn94IK+NELW+bK0Ph7YJg0AQXXNcGCimcDkC+sYnr6WmednWh
	 snhHjdIZa3H9JksCSnkYm6+lW5am5d+PHZVS+BJa8nxns6q0W9Ya1Zj2GEfkpYxxD6A3r
	 BGc6OcKEa4dOvIPq9wi8WmBeBtGyrCVSLLbt+QGssSNC6/FkzKeoGha/bQvxbfCNkQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kNL5DtDa+gG33mIIK2p190mm2GJUo4BG1RuIVAIxyP4=;
	b=RhVAwQtS6pMN14WJBp+PKjXjLrPzz6uW6hrwqKG/k1BqI6hlTOWVcjrevdNMZPiQ78Zd
	 CJu1gtDlcQDciJYjHX26S1oSzwLgpPzNeXyq/Pqm6apLyQVr5xYgEDWUZSnW3cwnsah/O
	 jnrK4bMHPkATqY+ENI2BVUHerO+KVR5hD7Jr0Op01fBK6eHOnPW8XZp/5/jt0d/pBDl+X
	 j0DEsWeKC/bc7hDrwMBj9URnzv1iLfZ0qfr5+mb/lTBypgF3miCfHTCeyCmrfj2i0Fd+1
	 LVnItgux1cUbo5O8G9gk7niSca7xpwUCPma0V7jo/BKi0nat8juiyq2fmUvLupDbU7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VblOX4K0;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B45606A31F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VblOX4K0
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so1853430a91.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798688365; x=1799293165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNL5DtDa+gG33mIIK2p190mm2GJUo4BG1RuIVAIxyP4=;
        b=VblOX4K0ERuG6zrGlP/cdwcDfuP3pNCIAwyeN4WPp/cocWE2mH3kWwgaGPR1jB4sMp
         CZmbU7v7/LuCINQKH6gNNrShVrXpHAvUu+07bfAks3fdkfKWYei+kgBLwFoNtX0o3TxV
         4V+SfqO3a4v+5gt7nMau2qAl40hf1I+RgObcutOeouqL9XGzdKXwcbzZNeTUJ9Fe6UVB
         blpZl0z5AI7Ioc3RpF1usbdIEG7eelzWFsHtr4avu5aKpCzf9/uPpPOuQ7aKncdSDzI2
         Vwez2gnPZS5mGK8NJvXBioPqhkMq1B3I7cVjI3fPWtSkUTyhrfZ4k6YZJwynSOOSS5T8
         SESw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688365; x=1799293165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNL5DtDa+gG33mIIK2p190mm2GJUo4BG1RuIVAIxyP4=;
        b=yQcrInz0afwGr2lO141XOIld5EyaePbPEjcem5KjocPzGFD5my3ln5mJndaLZ2t5pB
         LXXvzumim0jZnkvvVGJu5CsNQSbsEDg0rhFtg6/UNGib9AbaKzdX9NZtRSlOJK2JC40z
         bCXEZwH2qRpwxNr5LyFyqhWUw9yLimZ6lcxLhQKii7rlQAWWYZyAuer/tOGfwOSq+vh5
         3+osIx4aDXB+C2PSIkMon9jxeYj79gyUUvOeJxZWd4m/YTGptJUowAbbK+AwejEt/QnL
         Kl9I8eaicbjinTNJbpOfCvyUPFjSpvTkCqRNS+ycTOI0+fDeNl0RqLwbadD+aAgBB9ty
         K9RA==
X-Forwarded-Encrypted: i=1; AL+hErFrOoAkgITgxWnof3HRm2JgHqjGHP1KQnseqUnBzK/TS6aQ6nRaMWQsQOVpYSJLUTczvFtI8iRm6TtvjvHVJzxCIuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMWf7Ang9yocxJxsTHPCzoYAHtsRPTM7+wPLWswsYCNQXTFAnZ
	/CvvNP3XnhqCVfn/qjaLc3eZUSozPxftCD3DdEBaN0gc907kU6mihMh1
X-Gm-Gg: AZFdTZeCy/F5FV2kZIgVOSOLPPcWnqrlA7MLL5uELVlks+D+xs9gDyzvlzxRn9CHgEj
	LZ7qNkkt+yjHC0wKIEu3kbGq4i4LP8ZWiYdwvJ31oNDcdC2gG6OSc8PW+wIfHDLmyU1buKJhXMs
	6Cs11VmqmeYylrX0ca0yi8yfOLoAFjqMWIKzmRjuRCUL68scXUskpMG2wPM7bsN2/7PTIjZGW+u
	aQUjzBuOpkqSu8ARaEG0n4+kWX/XVR8T+7Ur8RUQ+Kr3RD3LPwrV4LdUavG+wqu3t7qRkhx8iFZ
	fRi9typLrMkhE5aGyugSR63xnhV5CSp2PBv0gDJBC0FJAswltCeHpkpd+R74c7zuhoI3S6xjiaf
	49raW7zpR+Pil/syNLSnoAK8kfBXgl+vW92m6vHof0lKGqai4aBrNJ+p3/5M51ZYdVPmY3/SBG8
	FP9GPChNXukLKvZFpfqej7Cd+cdiB7j6uar/joHVHuLXa2vsT/irLnW1UqX2Ft3v1AmKMuIba1r
	5yeaY0HuIgYvwESlabb7puShAqrFRmmZ/E3G92JtC2er8I6yus/cQEw60MSvl2R35Vh7ctoriVf
	iX7O8paWnjYIL+d1Q6eaZb7P9u2mvYRU2A5V8zeJMBfWZ3JFfDpwbj52ftYfr8tYg5YCWIW+cy0
	9q2sLU0iLNA==
X-Received: by 2002:a17:90b:2e46:b0:3b3:b36e:8c40 with SMTP id 98e67ed59e1d1-3bbbb7dc861mr19420462a91.62.1798688364949;
        Wed, 30 Dec 2026 19:39:24 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15812081a91.2.2026.12.30.19.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:39:24 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Allow event actions without histogram triggers
Date: Thu, 31 Dec 2026 03:39:17 +0000
Message-ID: <20261231033917.521985-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

With CONFIG_HIST_TRIGGERS disabled, boot-time tracing rejects even
simple event actions such as traceon. For example, the following
bootconfig leaves tracing off, although writing traceon to the same
event's trigger file works:

  ftrace.tracing_on = 0
  ftrace.event.initcall.initcall_start.actions = "traceon"
  ftrace.event.initcall.initcall_finish.enable

The histogram dependency was added to avoid a build failure, but
trigger_process_regex() is provided by trace_events_trigger.o under
CONFIG_EVENT_TRACING, which already guards trace_boot_init_one_event().

Pass each action to the trigger parser and keep the histogram check
only for the structured hist options. This also lets a valid action
following an unsupported hist trigger take effect.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 6fe7c745f2ac ("tracing/boot: Fix a hist trigger dependency for boot time tracing")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Booted x86-64 under QEMU with lockdep. With CONFIG_HIST_TRIGGERS=n,
the example above recorded 225 initcall_finish events instead of none.
In separate instances, traceoff:1 stopped tracing and a filtered
traceon:1 fired after an unsupported hist action. With histogram
triggers enabled, both raw and structured histograms remained active.
Also built trace_boot.o and trace_events_trigger.o with W=1 on i386
and arm64 with CONFIG_HIST_TRIGGERS=n.

 kernel/trace/trace_boot.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..7a9654dfb3 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -586,16 +586,16 @@ trace_boot_init_one_event(struct trace_array *tr, struct xbc_node *gnode,
 	}
 
+	xbc_node_for_each_array_value(enode, "actions", anode, p) {
+		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0)
+			pr_err("action string is too long: %s\n", p);
+		else if (trigger_process_regex(file, buf) < 0)
+			pr_err("Failed to apply an action: %s\n", p);
+	}
+
 	if (IS_ENABLED(CONFIG_HIST_TRIGGERS)) {
-		xbc_node_for_each_array_value(enode, "actions", anode, p) {
-			if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0)
-				pr_err("action string is too long: %s\n", p);
-			else if (trigger_process_regex(file, buf) < 0)
-				pr_err("Failed to apply an action: %s\n", p);
-		}
 		anode = xbc_node_find_subkey(enode, "hist");
 		if (anode)
 			trace_boot_init_histograms(file, anode, buf, ARRAY_SIZE(buf));
-	} else if (xbc_node_find_value(enode, "actions", NULL))
-		pr_err("Failed to apply event actions because CONFIG_HIST_TRIGGERS is not set.\n");
+	}
 
 	if (xbc_node_find_value(enode, "enable", NULL)) {

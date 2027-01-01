Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796083;
	b=pdi6vQfKrffnpURI3mSQPUW9nbLxTqNC+vaLwdydYq2PPN8qeKOpoP+y7R5Ye3q5idhk
	 jz3nua5qsQe2T0gIVsFp0EbkRFAYh9p/SenkutDJrZLSAopZWKIW5WNtBTzjfErhrasHW
	 DRLiQJqfjCYnw81sFl3EhfDqITpGHyfJyjfyDSg3Ruo/jfqc6h2bllzYzQFMtv5cAD4Dz
	 1DD8yuZpspRyyBYIBkG7IQuABwaraVRkoGc1H9epgJ+6C5GdxQHPA6PdXx5cnu0cqQ3P5
	 PDw7bTnYnQTsMVuUq6jEEgE+VgCqwwayH+njVk9Je+30WXhOzCp6fCdlH4Q7MME/Qfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=87gZHWRSx9C4nBhf2bKD2KVkfO5XpIfYmQxii7TFZZ0=;
	b=x/Xlnw2vmdIK7Cpy8Ujr0D5YeErCBlpcv6cFe0b48osFqshfi30GiSorTEvTFPorPTDW
	 47mZGgXmKF0QE+hB11ClYpEoYOzRAPvroivCj6tVerpVsNkSExV68mwDeG3gCXGsfi/5S
	 4ZIzw7AM80MypA++NhmhsN4BaDb+Zw/AvOIUgcvurC50vdwXBsB/7p26B2vhC9bN4dkDC
	 X5Da6dkaCh/gXkPtIGipiCqn1FV+V4xR58v0/N+T6nHNKwdyKFoNk3N6DtG4+LNXOPE+d
	 3HZbw0/Ikp4cIgiqHkI++aVOanvy58LlI+0FPqLDxqau8yaV9uq2YZ5ksKMxJjjN7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMt1xefS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C3C606A688
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C3C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMt1xefS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so18010321eec.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796081; x=1799400881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=87gZHWRSx9C4nBhf2bKD2KVkfO5XpIfYmQxii7TFZZ0=;
        b=FMt1xefStpbjdxoAWEZCwsK1T22M43oDCS1b45yY6IloESXSWPgsG29tddi9Zfgd/S
         4yQsaT66dlqDxDqJVyHefASk436midtWXOId6K3AXCFRS+Ll2lL8Cv8PgtBD2aMnoixe
         InKnpwvsmHWAg+I2JNd4NGt+ct8ML63mk+vKFx/X6+XcuI4W1EBet8mbvbaBJIep1En2
         VLE/ZEy6kvtPiUUsKolI1VV0BPr4mFkzsnoyZapo3rzYwOzfWCanBXUi6mTGfA1lIYPM
         L/ryeQ8e+M+ksoMy8FfVgQaXLaVnYErYBi4FPFxe5EwiYB8tX/faHq3Ggy+WVEsS+11Y
         T1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796081; x=1799400881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=87gZHWRSx9C4nBhf2bKD2KVkfO5XpIfYmQxii7TFZZ0=;
        b=YzUDi9zbLt2WnuK0bIKwQAU4TngmsFNQ098ta9bwloPC6Fw1sZM5M2dkAmphr5LARH
         G9zDgkPIK8odooMagAdmISEz0d6KG4FtAliihaa2OsWhWUfVRYAtYMgJMyssVhj8ftKO
         XgHEZgkIEc5NgS+F68q4f/+63OjbG6Q8UutiO4TK0Bi0fbtYslIUB3/wo+IMgdODf7u5
         eMhupsYAhhf92UwJKKCq66pFrEi/3HwhPdgI5Uc9Fd4Zg22kumA3xcKsX/motoK9mnPG
         /SUYw5U+a2h/H7YM/4A5vwvEukCUS7/UoqOhY54MkflQk7CUKpoT8UsEEaLklQvzg85T
         sRHw==
X-Forwarded-Encrypted: i=1; AL+hErHAtJnBDaLInYLOKqFNnLN7meuKLCnCxNiqFB78TY0GfGqPp8RA0cB5FJyuWIVf0wneV3oa5nUN5nK96vX8S4r4bqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzPyEB65WXVze+EEmLbeLMaqxXM3J7PgCAvVmfTVDQlfHpoRBQ
	wFzvxLtKyMdnO08x7JU7Uync/8GvNFjgyzMwO0dfDI9JwMFI7TBfKcD/
X-Gm-Gg: AZFdTZcTwRC/ZHXLnzFVXcj6btehp8qZBiDfnQhVVFv2duLZK/g4Hc8tLDdChk03Ama
	xPiaNKn6Ty7QZk79Qx+QHYj/nPzff3ag29GzpT9Hukt1lOUjVszqGKmgIf2PxheJ9NYXE7WPkX4
	uDRvp8VdDbDBK8kCEYghigknE4KiQD0L+qJUDrVIG+YoDHG2ZYLoD5cU07Um+JxAq2UUgIFOGyk
	RH814kl8N/gjcEWDqNkMAlt2VN//UjeH/PMhkIUbWZtmfLuWhQXUljckHBz4e0+yw/VSCbLnXWB
	xYmC6i3JjIKS8vnZfdgy2JAyqmTWzvSjWf/HUMRMKXs2K5LbB9uoZKBt/Lm1kxPeNQDtGb6bnow
	n0K1GI6iBpje16Oc6k292fgcFuNLdn05pjdHU0nf6kv3CEkLth5gxGl+R8tROSjBva1kdwJN230
	OlJOu7Bym0j3ZNa3/A+kjfPGB8LeAEnsqbGNifg67yuLcMR4wQieC1z3FVwvLj4Q8KCVatrIynB
	npu3cwWzKaGODzTT3793coTjcfxsCP/FkK9VpWJ4eDgmVKryinNmFhAsGRhyDc6OvD+2rK6nWvO
	cQdvEiSorNFc3c3zUjebKizFuuxNEe8fAgXNqzoLIDC5Ww==
X-Received: by 2002:a05:7301:6181:20b0:38d:5dd4:c83f with SMTP id 5a478bee46e88-38d5dd4c882mr12903856eec.6.1798796080929;
        Fri, 01 Jan 2027 01:34:40 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm81897232eec.8.2027.01.01.01.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:34:40 -0800 (PST)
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
Subject: [PATCH v7 3/5] tracing/fprobe: Support comma-separated symbols and :entry/:exit
Date: Fri,  1 Jan 2027 16:34:20 +0700
Message-Id: <20270101093422.1854878-4-congnt264@gmail.com>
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

Extend the fprobe event interface to support:
  - Comma-separated symbol lists: "func1,func2,func3"
  - Exclusion prefix: "func1,!func2,func3"
  - Explicit :entry and :exit suffixes (replacing %return for lists)

Single-symbol probes retain backward compatibility with %return.

The list parsing is factored into a dedicated parse_fprobe_list()
helper that splits comma-separated input into filter (included) and
nofilter (excluded) strings. Tracepoint validation reports the error
position via trace_probe_log_err() so users can see what went wrong in
tracefs/error_log.

Update tracefs/README to reflect the new syntax.

Signed-off-by: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace.c        |   3 +-
 kernel/trace/trace_fprobe.c | 209 ++++++++++++++++++++++++++++--------
 2 files changed, 166 insertions(+), 46 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f3d603b80a6e..da76f59bb4d9 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -4324,7 +4324,8 @@ static const char readme_msg[] =
 	"\t           r[maxactive][:[<group>/][<event>]] <place> [<args>]\n"
 #endif
 #ifdef CONFIG_FPROBE_EVENTS
-	"\t           f[:[<group>/][<event>]] <func-name>[%return] [<args>]\n"
+	"\t           f[:[<group>/][<event>]] <func-name>[:entry|:exit] [<args>]\n"
+	"\t\t(single symbols still accept %return)\n"
 	"\t           t[:[<group>/][<event>]] <tracepoint> [<args>]\n"
 #endif
 #ifdef CONFIG_HIST_TRIGGERS
diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 15cb6f3dd5e1..172d7ad67cd4 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -189,6 +189,8 @@ struct trace_fprobe {
 	struct dyn_event	devent;
 	struct fprobe		fp;
 	const char		*symbol;
+	char			*filter;
+	char			*nofilter;
 	bool			tprobe;
 	struct tracepoint_user	*tuser;
 	struct trace_probe	tp;
@@ -565,6 +567,8 @@ static void free_trace_fprobe(struct trace_fprobe *tf)
 		trace_probe_cleanup(&tf->tp);
 		if (tf->tuser)
 			tracepoint_user_put(tf->tuser);
+		kfree(tf->filter);
+		kfree(tf->nofilter);
 		kfree(tf->symbol);
 		kfree(tf);
 	}
@@ -579,6 +583,7 @@ DEFINE_FREE(free_trace_fprobe, struct trace_fprobe *, if (!IS_ERR_OR_NULL(_T)) f
 static struct trace_fprobe *alloc_trace_fprobe(const char *group,
 					       const char *event,
 					       const char *symbol,
+					       char *filter, char *nofilter,
 					       int nargs, bool is_return,
 					       bool is_tracepoint)
 {
@@ -604,6 +609,9 @@ static struct trace_fprobe *alloc_trace_fprobe(const char *group,
 	if (ret < 0)
 		return ERR_PTR(ret);
 
+	tf->filter = filter;
+	tf->nofilter = nofilter;
+
 	dyn_event_init(&tf->devent, &trace_fprobe_ops);
 	return_ptr(tf);
 }
@@ -844,7 +852,8 @@ static int __register_trace_fprobe(struct trace_fprobe *tf)
 	if (trace_fprobe_is_tracepoint(tf))
 		return __register_tracepoint_fprobe(tf);
 
-	/* TODO: handle filter, nofilter or symbol list */
+	if (tf->filter || tf->nofilter)
+		return register_fprobe(&tf->fp, tf->filter, tf->nofilter);
 	return register_fprobe(&tf->fp, tf->symbol, NULL);
 }
 
@@ -1163,59 +1172,153 @@ static struct notifier_block tprobe_event_module_nb = {
 };
 #endif /* CONFIG_MODULES */
 
-static int parse_symbol_and_return(int argc, const char *argv[],
-				   char **symbol, bool *is_return,
-				   bool is_tracepoint)
+static bool has_wildcard(const char *s)
 {
-	char *tmp = strchr(argv[1], '%');
-	int i;
+	return s && (strchr(s, '*') || strchr(s, '?'));
+}
 
-	if (tmp) {
-		int len = tmp - argv[1];
+static int parse_fprobe_list(const char *b, char **filter, char **nofilter)
+{
+	char *copy __free(kfree) = NULL;
+	char *f __free(kfree) = NULL;
+	char *nf __free(kfree) = NULL;
+	char *tmp, *tok;
+	size_t sz;
 
-		if (!is_tracepoint && !strcmp(tmp, "%return")) {
-			*is_return = true;
-		} else {
-			trace_probe_log_err(len, BAD_ADDR_SUFFIX);
-			return -EINVAL;
-		}
-		*symbol = kmemdup_nul(argv[1], len, GFP_KERNEL);
-	} else
-		*symbol = kstrdup(argv[1], GFP_KERNEL);
-	if (!*symbol)
+	sz = strlen(b) + 1;
+	copy = kstrdup(b, GFP_KERNEL);
+	f = kzalloc(sz, GFP_KERNEL);
+	nf = kzalloc(sz, GFP_KERNEL);
+	if (!copy || !f || !nf)
 		return -ENOMEM;
 
-	if (*is_return)
-		return 0;
+	tmp = copy;
+	while ((tok = strsep(&tmp, ",")) != NULL) {
+		bool neg = (*tok == '!');
+		char *dst;
 
-	if (is_tracepoint) {
-		tmp = *symbol;
-		while (*tmp && (isalnum(*tmp) || *tmp == '_'))
-			tmp++;
-		if (*tmp) {
-			/* find a wrong character. */
-			trace_probe_log_err(tmp - *symbol, BAD_TP_NAME);
-			kfree(*symbol);
-			*symbol = NULL;
+		if (neg)
+			tok++;
+		if (*tok == '\0') {
+			trace_probe_log_err(tok - copy, BAD_PROBE_ADDR);
 			return -EINVAL;
 		}
+		dst = neg ? nf : f;
+		if (dst[0] != '\0')
+			strcat(dst, ",");
+		strcat(dst, tok);
+	}
+
+	if (f[0] == '\0') {
+		trace_probe_log_err(0, BAD_PROBE_ADDR);
+		return -EINVAL;
 	}
 
-	/* If there is $retval, this should be a return fprobe. */
-	for (i = 2; i < argc; i++) {
-		tmp = strstr(argv[i], "$retval");
-		if (tmp && !isalnum(tmp[7]) && tmp[7] != '_') {
-			if (is_tracepoint) {
-				trace_probe_log_set_index(i);
-				trace_probe_log_err(tmp - argv[i], RETVAL_ON_PROBE);
-				kfree(*symbol);
-				*symbol = NULL;
+	*filter = no_free_ptr(f);
+	if (nf[0] != '\0')
+		*nofilter = no_free_ptr(nf);
+
+	return 0;
+}
+
+static int parse_fprobe_spec(int argc, const char *argv[],
+			     bool is_tracepoint, char **base,
+			     bool *is_return, char **filter, char **nofilter)
+{
+	char *work __free(kfree) = NULL;
+	char *b __free(kfree) = NULL;
+	char *f __free(kfree) = NULL;
+	char *nf __free(kfree) = NULL;
+	bool legacy_ret = false;
+	const char *in = argv[1];
+	char *p;
+	int i, ret = 0;
+
+	if (!in || !base || !is_return || !filter || !nofilter)
+		return -EINVAL;
+
+	*base = NULL;
+	*filter = NULL;
+	*nofilter = NULL;
+	*is_return = false;
+
+	if (is_tracepoint) {
+		const char *c;
+
+		for (c = in; *c; c++) {
+			if (!isalnum(*c) && *c != '_') {
+				trace_probe_log_err(c - in, BAD_TP_NAME);
 				return -EINVAL;
 			}
-			*is_return = true;
-			break;
+		}
+		b = kstrdup(in, GFP_KERNEL);
+		if (!b)
+			return -ENOMEM;
+	} else {
+		work = kstrdup(in, GFP_KERNEL);
+		if (!work)
+			return -ENOMEM;
+
+		p = strchr(work, '%');
+		if (p) {
+			if (!strcmp(p, "%return")) {
+				*is_return = true;
+				legacy_ret = true;
+				*p = '\0';
+			} else {
+				trace_probe_log_err(p - work, BAD_ADDR_SUFFIX);
+				return -EINVAL;
+			}
+		} else {
+			p = strrchr(work, ':');
+			if (p) {
+				if (!strcmp(p, ":exit")) {
+					*is_return = true;
+					*p = '\0';
+				} else if (!strcmp(p, ":entry")) {
+					*p = '\0';
+				} else {
+					trace_probe_log_err(p - work, BAD_ADDR_SUFFIX);
+					return -EINVAL;
+				}
+			}
+		}
+
+		if (strchr(work, ',')) {
+			if (legacy_ret) {
+				trace_probe_log_err(strlen(work), BAD_ADDR_SUFFIX);
+				return -EINVAL;
+			}
+			ret = parse_fprobe_list(work, &f, &nf);
+			if (ret)
+				return ret;
+		}
+
+		b = no_free_ptr(work);
+	}
+
+	if (!*is_return) {
+		/* If there is $retval, this should be a return fprobe. */
+		for (i = 2; i < argc; i++) {
+			char *tmp = strstr(argv[i], "$retval");
+
+			if (tmp && !isalnum(tmp[7]) && tmp[7] != '_') {
+				if (is_tracepoint) {
+					trace_probe_log_set_index(i);
+					trace_probe_log_err(tmp - argv[i],
+							    RETVAL_ON_PROBE);
+					return -EINVAL;
+				}
+				*is_return = true;
+				break;
+			}
 		}
 	}
+
+	*base = no_free_ptr(b);
+	*filter = no_free_ptr(f);
+	*nofilter = no_free_ptr(nf);
+
 	return 0;
 }
 
@@ -1250,6 +1353,8 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	const char *event = NULL, *group = FPROBE_EVENT_SYSTEM;
 	struct module *mod __free(module_put) = NULL;
 	const char **new_argv __free(kfree) = NULL;
+	char *nofilter __free(kfree) = NULL;
+	char *filter __free(kfree) = NULL;
 	char *symbol __free(kfree) = NULL;
 	char *ebuf __free(kfree) = NULL;
 	char *gbuf __free(kfree) = NULL;
@@ -1280,7 +1385,8 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	trace_probe_log_set_index(1);
 
 	/* a symbol(or tracepoint) must be specified */
-	ret = parse_symbol_and_return(argc, argv, &symbol, &is_return, is_tracepoint);
+	ret = parse_fprobe_spec(argc, argv, is_tracepoint, &symbol, &is_return,
+				&filter, &nofilter);
 	if (ret < 0)
 		return ret;
 
@@ -1296,6 +1402,15 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	}
 
 	if (!event) {
+		/*
+		 * Event name rules:
+		 * - For list/wildcard: require explicit [GROUP/]EVENT
+		 * - For single literal: autogenerate symbol__entry/symbol__exit
+		 */
+		if (filter || nofilter || has_wildcard(symbol)) {
+			trace_probe_log_err(0, NO_EVENT_NAME);
+			return -EINVAL;
+		}
 		ebuf = kmalloc(MAX_EVENT_NAME_LEN, GFP_KERNEL);
 		if (!ebuf)
 			return -ENOMEM;
@@ -1331,7 +1446,7 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 							NULL, NULL, NULL, sbuf);
 		}
 	}
-	if (!ctx->funcname)
+	if (!ctx->funcname && !filter && !nofilter && !has_wildcard(symbol))
 		ctx->funcname = symbol;
 
 	abuf = kmalloc(MAX_BTF_ARGS_LEN, GFP_KERNEL);
@@ -1357,13 +1472,16 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 		return ret;
 
 	/* setup a probe */
-	tf = alloc_trace_fprobe(group, event, symbol, argc, is_return, is_tracepoint);
+	tf = alloc_trace_fprobe(group, event, symbol, filter, nofilter, argc,
+				is_return, is_tracepoint);
 	if (IS_ERR(tf)) {
 		ret = PTR_ERR(tf);
 		/* This must return -ENOMEM, else there is a bug */
 		WARN_ON_ONCE(ret != -ENOMEM);
 		return ret;
 	}
+	filter = NULL;
+	nofilter = NULL;
 
 	/* parse arguments */
 	for (i = 0; i < argc; i++) {
@@ -1451,8 +1569,9 @@ static int trace_fprobe_show(struct seq_file *m, struct dyn_event *ev)
 	seq_printf(m, ":%s/%s", trace_probe_group_name(&tf->tp),
 				trace_probe_name(&tf->tp));
 
-	seq_printf(m, " %s%s", trace_fprobe_symbol(tf),
-			       trace_fprobe_is_return(tf) ? "%return" : "");
+	seq_printf(m, " %s", trace_fprobe_symbol(tf));
+	if (!trace_fprobe_is_tracepoint(tf) && trace_fprobe_is_return(tf))
+		seq_puts(m, ":exit");
 
 	for (i = 0; i < tf->tp.nr_args; i++)
 		seq_printf(m, " %s=%s", tf->tp.args[i].name, tf->tp.args[i].comm);
-- 
2.25.1


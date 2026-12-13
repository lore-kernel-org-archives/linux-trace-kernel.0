Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797136554;
	b=NfbUErDmLW92N4nDua+nbkylNJkB0+axBRZL3bIhcldO60DfyQK5JZSGqUenmCsomvbX
	 2u54czBzpByyXiUh6UaRi1IQK7nfWb4hmZpnwCCJxew2kIpyHKaARU+4dw3nuYhIeBZtH
	 nfGD8MDqzTLiUpRkLv2HLEudJWZCRw6g3NlbCI8FfF+NB7BU3WVnKAlyaD1YAyQPAggB8
	 ampyrgR2+4JHR6PqxR2SwGrShZUJRZ5oYmlK7JTtuguz3gOgcwtrDscKmY/2k1HUDLQsU
	 SyakQr79H5MWOdfrBCvh7gxpoiPRWmUZr0ZEdkNicE6DQVwgKDHZqeS1ofkab6FcgJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136554;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yziz4tzNIIiLVylLPqPpYXl92tMrzbnBq9P/bxkAWJA=;
	b=FHwK9sRCNj4Go6rz/VaCRRqGQfeH7T3tl/O2jz+bsfsCaNJndy+pEY05vHwf/oyn/LsH
	 NwCNOc0uavsEZ3PiXZxhAiF79qajb02t1l3pw7SNPKO5JsjIcRh8kK0SWSPXPIPvufwlB
	 TQ0OBK/33LWXGmcwFp+co9Y27KSgtm3T7M3AlRxtaEXGTw0TeVgxvIBCwz+ugF2y/PQSl
	 dNTVU8Zk4W9eR0IGZGf2h+qqIEk9Uvgpr4x8o6j4j/8toSM8tAYJKw24nm3CeO6FgQ3Xk
	 TNTe1bJBTReF/GTy9Yh7V0bRPZVwpwLY9lFq7MWYgi9thovmmNzKP7rfqcpvfCOv9jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dm/2wWeD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6294F606A32E;
	Sun, 13 Dec 2026 04:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dm/2wWeD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797136554;
	b=hjdPw74BjE8NL7OFjX/A5KnhsSR6Uoxpj7/35H2GcnTptKdVKnpxWKmmYCrJiJCfqrFl
	 NT8gXiCGTkjtmx9NZMLe7DdTiDrrrBZES7bOxxtSyjZHGfRuhbLojuqrG9IkHxTwLQzCs
	 IXdEUQv99y1TfrnTb6KStGzkErhFbcmf1muK5e7QS2TExk2gwBBIEiSd5H7cmbXeXMFxp
	 rcrAfGT5MOwwSXxv6GHw298xm4q+Ui/LTvJQHKDenQUyqX3N4jz0VH3uWgR8z+i1WyVOf
	 raGpH+O8ZCSWOyz9xYqS3XFIUSSCfPL8iYzVl1fWiEHFcpM+K6tKsOPJqSgGUhwTcXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797136554;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yziz4tzNIIiLVylLPqPpYXl92tMrzbnBq9P/bxkAWJA=;
	b=YAEwHtgJ3BfhlaFLHku7iVfx5v7lpixVOAjIjNjAJU6BJzq1+yikLqsHQisOY1+mJCUb
	 6YRAT0JWl7K+OsTKIiXZQuqr74m7PFYTpEjLhB6jaI5ECXX/z3o2z2Zn6lrCT2oDs27/E
	 Bv/Sg+C08z6cLeTd8iAXb9O8vOcJ090OotNmYq6WddBdo7fvfvRuv/W+vMnNt5PcPMhpN
	 A9af5r9gk8ri/isWi+udPgL20HJLgejQtTyOG1T1uSopApiTBISBjnjRn2/XdrDv39bQx
	 Cq2J1al2EE78vsgZZT8SSUxuMof8jpUjD1UHLL9MZG2DaVWBM5iE/zT3AMb+ZnO2W+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B91F1F01563;
	Sun, 13 Dec 2026 04:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136554;
	bh=Yziz4tzNIIiLVylLPqPpYXl92tMrzbnBq9P/bxkAWJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dm/2wWeDjPTFvbtuHtbfslxwrZzk8wM0utn2Eby/HpvMlvSJQQqKNn/ya6qytcDvZ
	 ycodHsoFoegihfo8dust2JPeRvekoXb5fZgPbLGGvjMVgULzqtLTPt4nkRVhzFT8/K
	 b1z4Nc1Ygd39kCIJo9cYkSzEP5k0lExA/uhNK1HnCSEC4BiX6IsobTv5rR7mvmLku6
	 g/82a69D2O+tHOkEzbAcvc39PDUkCTxl4me1pAsK9N0teTJmhSAPLYsfCB39TN38ZU
	 exDA7HvEM8FbDcW0WQIamCc8EiWmKariWVvQh8im27kkENAPw4Ikn+vHYoqEM1fWbY
	 x0N+hPaU9gnxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC962531FB;
	Sun, 13 Dec 2026 04:35:52 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 22:35:45 -0600
Subject: [PATCH RFC 2/2] ftrace: Skip the weak function check when enabling
 a module
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-ftrace-mod-weak-buildtime-v1-2-65531f7459df@gmail.com>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
In-Reply-To: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>, 
 Nicolas Schier <nsc@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, Stanislaw Gruszka <stf_xl@wp.pl>, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, 
 Mitch Hen Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, Lawrence Lin <deduce@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797136551; l=2032;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=vY87vqN/v7paEgOVgy/exfQqva5X7LmMhcriVmJch+g=;
 b=PSIY8FeLPE5GP33U9IzZrUnpBQSiGIb7yeVBjT71w71tAXnFKUM/iZjKU7HpymnDhCsYTw7IG
 nTeLJV5NNmdDUquM+doMqcXod4St6/PBrRmMTY6kA2m7Lf+0lVyqHZO
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com
Content-Transfer-Encoding: 7bit

From: Lawrence Lin <deduce@gmail.com>

With BUILDTIME_MCOUNT_MODULE_WEAK the entries of overridden weak
functions are gone before a module is loaded, so ftrace_module_enable()
has none to find. Skip the check of each record, and the sorted copy of
the symbol addresses that is made for it.

Time in ftrace_module_enable() in a virtme-ng guest on a Ryzen 7 8745HS,
median of 10 loads:

            before      after
  amdgpu    11.07 ms    0.06 ms
  xfs        4.58 ms    0.02 ms
  i915       3.82 ms    0.02 ms
  kvm        1.44 ms    0.01 ms

Not for merging as it is: the check also catches the records of a module
whose local symbols were removed with "strip --strip-unneeded". Those are
no longer disabled, and reading available_filter_functions then hits the
WARN_ON_ONCE() in t_show() for the first of them.

Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Lawrence Lin <deduce@gmail.com>
---
 kernel/trace/ftrace.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 958dd7c9bc8c..21aebc20d4ed 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -8157,8 +8157,10 @@ static inline bool ftrace_mod_rec_is_valid(struct module *mod,
 
 void ftrace_module_enable(struct module *mod)
 {
+	/* Were the weak functions already dropped when the module was linked? */
+	bool check = !IS_ENABLED(CONFIG_BUILDTIME_MCOUNT_MODULE_WEAK);
 	struct ftrace_mod_syms *syms __free(kvfree) =
-		ftrace_disabled ? NULL : ftrace_mod_syms_alloc(mod);
+		ftrace_disabled || !check ? NULL : ftrace_mod_syms_alloc(mod);
 	struct dyn_ftrace *rec;
 	struct ftrace_page *pg;
 
@@ -8197,7 +8199,7 @@ void ftrace_module_enable(struct module *mod)
 		cond_resched();
 
 		/* Weak functions should still be ignored */
-		if (!ftrace_mod_rec_is_valid(mod, syms, rec)) {
+		if (check && !ftrace_mod_rec_is_valid(mod, syms, rec)) {
 			/* Clear all other flags. Should not be enabled anyway */
 			rec->flags = FTRACE_FL_DISABLED;
 			continue;

-- 
2.56.0



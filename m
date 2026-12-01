Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135370;
	b=RoBDq+N1ih2Sync1PLYo11KBa8wyZJDjD/Cf6KG9Q8Z4McrNYwNiQgKjLXODgZ0r1Ghk
	 QsT5/k3aPe0k/f4CL+ydZGBlHIpi15/3jatHorbX+8l+xye9M23ZymhWB4LMlXJCK7JV8
	 O1Gpr/Zm+VWSZ/0/SRtl2Ne0FJaawNvV/ueSpTm+bc2IkwhqN+c3QL2+vu068dAOmYM8A
	 hCHMMemf7OhldK0qb7mwaXZBR5vN8UYVBJoyXSnB3j8wnAucLyBCYyDLQNDe7SPPi4zjv
	 tmYZQbPv0QHHj5xMeodc2tF31kxFpJoBU2qzawHNsz9j/NLwYTLqyzu5bJ2KGihEFHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u87m/0gePO+FcaMvLJ2Zsf15/vJPrcHmMrAGSDQTNVQ=;
	b=GRh/kVq3Ymy0NsumphiWcdSjDIErohoxQAAbjKeBINDexmpLfNAR7cc0KP/I9dukdDUO
	 57RQqFdn4HBiR7BXFSmTg6xmSoTXXWr0Svktx9IyA1vOjJppYaninqH6FBlYNAIeS+lzu
	 buxEAt4/uU5YgVsijMnlF0lEzq3BBWB3rOdj0FRdGfLbLFqFcY2a/O4Lg/QOkfv9IDo8P
	 pKjH/sZNR3jblsSo64asGzPO1w8kHrI57drGwyqh+aG9Q+cNBERy3xq6LjThiM1Vbg4fL
	 SI/O0pYmznTIMQJqYS3dDD3ZJGPdy14dVah9tK9pUEqQY9PVd9ZA3V1Hmj9lWjwUuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ltufl/Jq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B327606A33F;
	Tue,  1 Dec 2026 14:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltufl/Jq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09BB81F00925;
	Tue,  1 Dec 2026 14:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135370;
	bh=u87m/0gePO+FcaMvLJ2Zsf15/vJPrcHmMrAGSDQTNVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ltufl/JquFzYHPcuVHdt85w5Zz6XSEjVD9U3KnVkSDTnmyhpLnirMCkZvDkCL7tOQ
	 hGgfeEKSSFverF2Q5z1flZw7DjfnDDanVV2hVJBh+tz1tyzSofTqWRsAWEUwaxAirz
	 wua/NKY4MskflJ3SmedFvFXZyQpDFJrMwGtY7SorZLFF6izYgyNkf4ypcmXSF9kvMw
	 FBKOlkFE4AkjxGSYd/O3nFRz9iJRHzSogPGqyYjXTysyfkWh0OK4LJYiICZEkl1yeH
	 BPiCAobzvXyYmAFl6LxtEqikQhtVq+PDgzpb+C81m9TxwPj5yuQGlfr1T0nOniVOso
	 1W3Atr7PgP4Lg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 1/2] tracing/histograms: Reject non-string fields for synthetic string fields
Date: Tue,  1 Dec 2026 14:29:06 +0000
Message-ID: <20261201142918.1849179-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201142918.1849179-1-lee@kernel.org>
References: <20261201142918.1849179-1-lee@kernel.org>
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

In check_synth_field(), when a synthetic event field is a string
(field->is_string) and the histogram field does not match the "char["
dynamic string shortcut, validation falls through to the generic size
comparison (which also skips signedness checks for string fields).

Because a dynamic string synthetic field ("__data_loc char[]") has a
size of sizeof(u64), any 8-byte scalar histogram field, constant, or
pointer field (including FILTER_PTR_STRING fields that
create_hist_field() intentionally excludes from HIST_FIELD_FL_STRING)
passes the fallback check.  Its scalar value is then dereferenced as a
string pointer in get_field_size() and trace_string().  Likewise, an
8-byte scalar can match a char[8] static string synthetic field, or a
char[8] static string field can match an 8-byte scalar synthetic field
and leak a kernel pointer address.

Propagate HIST_FIELD_FL_STRING to variable references and field
variables (matching HIST_FIELD_FL_STACKTRACE, with variable aliases
already excluded from per-element string capture), and reject any
mismatch between HIST_FIELD_FL_STRING and field->is_string in
check_synth_field().

Fixes: b05e89ae7cf3 ("tracing: Accept different type for synthetic event fields")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 kernel/trace/trace_events_hist.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..7f5ec9ff19e5 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -2138,7 +2138,7 @@ static int init_var_ref(struct hist_field *ref_field,
 	ref_field->is_signed = var_field->is_signed;
 	ref_field->flags |= var_field->flags &
 		(HIST_FIELD_FL_TIMESTAMP | HIST_FIELD_FL_TIMESTAMP_USECS |
-		 HIST_FIELD_FL_STACKTRACE);
+		 HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	if (system) {
 		ref_field->system = kstrdup(system, GFP_KERNEL);
@@ -3331,7 +3331,8 @@ static struct field_var *create_field_var(struct hist_trigger_data *hist_data,
 		ret = PTR_ERR(var);
 		goto err;
 	}
-	var->flags |= val->flags & HIST_FIELD_FL_STACKTRACE;
+	var->flags |= val->flags &
+		(HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	field_var = kzalloc_obj(struct field_var);
 	if (!field_var) {
@@ -3951,13 +3952,15 @@ static int check_synth_field(struct synth_event *event,
 
 	field = event->fields[field_pos];
 
+	if (!!(hist_field->flags & HIST_FIELD_FL_STRING) != field->is_string)
+		return -EINVAL;
+
 	/*
 	 * A dynamic string synth field can accept static or
 	 * dynamic. A static string synth field can only accept a
 	 * same-sized static string, which is checked for later.
 	 */
-	if (strstr(hist_field->type, "char[") && field->is_string
-	    && field->is_dynamic)
+	if (field->is_string && field->is_dynamic)
 		return 0;
 
 	if (!!(hist_field->flags & HIST_FIELD_FL_STACKTRACE) != field->is_stack)
-- 
2.56.1.839.g22a8290db9-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361171;
	b=z7EsvnorRqOfBADiLF/EetHJA7Yxos1pLIdQ2uMMsWI1Stfrlgg8pkm8fYWO7Aet8R1E
	 Vo5TwjqUbEHrncWHybWjAKb4OMDEiaJ/Kb1BamNr13mUKg+YO2+TOkVRTscJpRXp1jV7A
	 mXTYWO/V5K9oXA6ynX0dyEaxUyf92peHAyzzNl8O10iB48HIMrq36E4VWcBn5F73/h5ix
	 foZ72wDI8Igp03n+vZwuIUcs8D2g5GTYcW+JboHjDG8jzDabV8i2lhEFOQ33Tn5SZ4EMQ
	 lU0rG2mloGKjKTYhsSj7IMg+rSE0cZkFOFMe8hQUe4r+lW+P6uLL1Yk0d4laZtz/cxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361171;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aGcP1BaaQAjlBcd6vUxI+i6aAsSLaz3BoPGt2VBUit8=;
	b=4/PygRDtCkWwcbQ/ddgjjVO96nVnX4g7OLLaiBRdiU0g5KDH5UpgXXZpSC/MPpT2KzbO
	 Nq88DFDs6wl98km3l2JIaanyWnm7XddmH/r1gup7kI6ARhjEKEhwLaaO2tOA7a+6gUs84
	 6OwcJbUkqSTdqJUZAscHz/O9/YC3IfBZ6mg5o1TzPROtGvs61nl8x8ZsiZwQuUlmlQHA0
	 gOq+JRSB2Qhc88SQYarG7ZnGTFa7ebvN5W6y/u071PTnZ8gDr93Vd5CJYJ3FhNwduy9Gj
	 mpx6sNdTqrWj7pHZl1CfatEyT6i71O+e2eOazOZOHKzSnhC7hxP2NobreRh2Ox91lTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=m2ofLno0;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=nFY8KCIz;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9F3606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9F3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=m2ofLno0;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=nFY8KCIz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796361169;
	bh=n4Ch0K2SPONiZE3RdT0YVCclnr3ss3fhm1E3nMKdlP4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=m2ofLno05Sj7SrotsvtYazcBiTb8sKZB6LPiFgzoNfTxAIbsnDHGQjmhksLu+cUpC
	 w6pDBda0G1B731oIuYD0jyeuPsK877+OgsHN9vrTiqvZAhJUDsR6OtUm5jq9KibLsE
	 gKozzjLL9jNoTGYks2fmPIHlIdnrptQ/fUuVS+fA/tMBt+UyXnmkIhWncIphL4fvXH
	 kfFAd09qCFtJBlFzY1Jqk4davq+mPEY0JzRPLZCBBKiMch+Rcv48lkgEMDzd7OfqZ7
	 PbF+BUGV1YCiqNh0wYpesOy5ELqlR36ie46aYrWP3vK43C6ovKM/qOp0xqUg+25guQ
	 N2jNe3T40LWQQ==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id ZIrhrsqpSnKAH9eMXpC2+A
  for <linux-trace-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 05:12:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796361169; bh=n4Ch0K2SPONiZE3RdT0YVCclnr3ss3fhm1E3nMKdlP4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=nFY8KCIzxHeesL5wRFVkAxW5PxICjU+MzddVuVfsxQC0HQ4/TeH1cqjm5gTsr9hcG
	 ifrLHA2VgdRc1Ox3PWOubDuutag/WspR01EgZolMplJphmoIXcjsSnxFJbqhPQOdir
	 h4+aAPwj/NvcjGJGHuSIwnD/NjYHDGC5FvHmlU2P/I3HgBTG9pgSxsrCpEKJh1i2Ep
	 3xmcEe4zpdOzTDUhQaTzpfe76Cz6uBfoasknl5l6v8YTMmPp9R0H2yvyaZD46/0UBy
	 9KSkBQhtbhA/JsriqQ/C2KuGb80+87ykuvhw6a5GUQdzeu8whnX57UxtXPVwrLsrsW
	 MMri4A3vy36Sw==
X-Session-ID: M1GGX4MGTDCx6TGjHzvdVg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YrbZKqMlFqJZ+Hm/Fob/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id M1GGX4MGTDCx6TGjHzvdVg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:12:48 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: check field variable references before removing histograms
Date: Fri,  4 Dec 2026 14:12:48 +0900
Message-ID: <179634936693.931432.2335780990204797817@skku.edu>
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

A field variable creates an auxiliary source histogram owned by its target
histogram.  Another histogram can reference a variable in that auxiliary
histogram.  Removing the target checks only references to the target's own
variables, then proceeds even though removal of the auxiliary histogram is
busy.  Unregistering the target's field variable histogram consequently
warns and leaves a stale variable registration:

  WARNING: kernel/trace/trace_events_hist.c:6379 at
    unregister_field_var_hists
  RIP: 0010:unregister_field_var_hists
    (kernel/trace/trace_events_hist.c:6379)
  Call Trace:
   event_hist_trigger_free (kernel/trace/trace_events_hist.c:6400)
   event_hist_trigger_parse (kernel/trace/trace_events_hist.c:6961)
   trigger_process_regex (kernel/trace/trace_events_trigger.c:388)
   event_trigger_write (kernel/trace/trace_events_trigger.c:418)

Keep the auxiliary histogram pointer with each field variable histogram.
Before single-trigger or file-wide removal, check its variables for
external references while excluding the owning target's expected reference.

Fixes: 02205a6752f2 ("tracing: Add support for 'field variables'")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 kernel/trace/trace_events_hist.c | 38 ++++++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff19e5..b581909bad98 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -558,6 +558,7 @@ struct field_var {
 
 struct field_var_hist {
 	struct trace_event_file		*file;
+	struct hist_trigger_data	*hist_data;
 	char				*cmd;
 };
 
@@ -966,6 +967,7 @@ static struct hist_field *find_var_ref(struct hist_trigger_data *hist_data,
  * find_any_var_ref - Check if there is a reference to a given trigger variable
  * @hist_data: The hist trigger
  * @var_idx: The trigger variable identifier
+ * @exclude: An additional trigger to ignore
  *
  * Check to see whether the given variable is currently referenced by
  * any other trigger.
@@ -977,14 +979,16 @@ static struct hist_field *find_var_ref(struct hist_trigger_data *hist_data,
  * Return: The VAR_REF field referencing the variable if so, NULL if not
  */
 static struct hist_field *find_any_var_ref(struct hist_trigger_data *hist_data,
-					   unsigned int var_idx)
+					   unsigned int var_idx,
+					   struct hist_trigger_data *exclude)
 {
 	struct trace_array *tr = hist_data->event_file->tr;
 	struct hist_field *found = NULL;
 	struct hist_var_data *var_data;
 
 	list_for_each_entry(var_data, &tr->hist_vars, list) {
-		if (var_data->hist_data == hist_data)
+		if (var_data->hist_data == hist_data ||
+		    var_data->hist_data == exclude)
 			continue;
 		found = find_var_ref(var_data->hist_data, hist_data, var_idx);
 		if (found)
@@ -997,6 +1001,7 @@ static struct hist_field *find_any_var_ref(struct hist_trigger_data *hist_data,
 /**
  * check_var_refs - Check if there is a reference to any of trigger's variables
  * @hist_data: The hist trigger
+ * @exclude: An additional trigger to ignore
  *
  * A trigger can define one or more variables.  If any one of them is
  * currently referenced by any other trigger, this function will
@@ -1007,7 +1012,8 @@ static struct hist_field *find_any_var_ref(struct hist_trigger_data *hist_data,
  *
  * Return: True if there is a reference to any of trigger's variables
  */
-static bool check_var_refs(struct hist_trigger_data *hist_data)
+static bool check_var_refs(struct hist_trigger_data *hist_data,
+			   struct hist_trigger_data *exclude)
 {
 	struct hist_field *field;
 	bool found = false;
@@ -1016,7 +1022,7 @@ static bool check_var_refs(struct hist_trigger_data *hist_data)
 	for_each_hist_field(i, hist_data) {
 		field = hist_data->fields[i];
 		if (field && field->flags & HIST_FIELD_FL_VAR) {
-			if (find_any_var_ref(hist_data, field->var.idx)) {
+			if (find_any_var_ref(hist_data, field->var.idx, exclude)) {
 				found = true;
 				break;
 			}
@@ -1026,6 +1032,21 @@ static bool check_var_refs(struct hist_trigger_data *hist_data)
 	return found;
 }
 
+static bool check_field_var_refs(struct hist_trigger_data *hist_data)
+{
+	unsigned int i;
+
+	for (i = 0; i < hist_data->n_field_var_hists; i++) {
+		if (!hist_data->field_var_hists[i]->hist_data)
+			continue;
+		if (check_var_refs(hist_data->field_var_hists[i]->hist_data,
+				   hist_data))
+			return true;
+	}
+
+	return false;
+}
+
 static struct hist_var_data *find_hist_vars(struct hist_trigger_data *hist_data)
 {
 	struct trace_array *tr = hist_data->event_file->tr;
@@ -1114,7 +1135,7 @@ static void remove_hist_vars(struct hist_trigger_data *hist_data)
 	if (!var_data)
 		return;
 
-	if (WARN_ON(check_var_refs(hist_data)))
+	if (WARN_ON(check_var_refs(hist_data, NULL)))
 		return;
 
 	list_del(&var_data->list);
@@ -3160,6 +3181,7 @@ create_field_var_hist(struct hist_trigger_data *target_hist_data,
 		hist_err(tr, HIST_ERR_SYNTH_VAR_NOT_FOUND, errpos(field_name));
 		return ERR_PTR(-EINVAL);
 	}
+	var_hist->hist_data = event_var->var.hist_data;
 
 	return event_var;
 }
@@ -6760,7 +6782,8 @@ static bool hist_trigger_check_refs(struct event_trigger_data *data,
 			if (!hist_trigger_match(data, test, named_data, false))
 				continue;
 			hist_data = test->private_data;
-			if (check_var_refs(hist_data))
+			if (check_var_refs(hist_data, NULL) ||
+			    check_field_var_refs(hist_data))
 				return true;
 			break;
 		}
@@ -6823,7 +6846,8 @@ static bool hist_file_check_refs(struct trace_event_file *file)
 	list_for_each_entry(test, &file->triggers, list) {
 		if (test->cmd_ops->trigger_type == ETT_EVENT_HIST) {
 			hist_data = test->private_data;
-			if (check_var_refs(hist_data))
+			if (check_var_refs(hist_data, NULL) ||
+			    check_field_var_refs(hist_data))
 				return true;
 		}
 	}
-- 
2.43.0


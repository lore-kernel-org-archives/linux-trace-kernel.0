Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458855;
	b=ZgDdBokoWBnduf3g+A+HG1jcLpDGqgUw6PLhP/D+BPnwTjNG8W+cqJ1hnl3XxxAsXHqq
	 zHFWOg3Vnm9D3dLuaLLQsftbvOMTmR+EnUFQOC4SZQv4Z2PEr//w2m8QhLAlt2yXoJKcF
	 r9ZIyEcuPy2ocM/qyLxKrcMw96L1JuGjNyRj5LxQNA1+2xRZ6s+XqCzPaSwuZ3LO0JawG
	 AhcUxkiuqOzrfgWynWVPJjP/cpV+vnWcVHO0oVBWGscs63tbptIk9BcG8pGWMZYYCpMYH
	 aPRwdWiIttAMP7jUTq/fnFh1pYzKiXzE3KtMRKK06esnXt3wkCYlGI/qU0F3QoxaJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458855;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cVyCVdfYZ5cP/qTaeRz9GEkiOKYgh+tzK5/OQDDU4qM=;
	b=T+4KHKASQq9/qvUZUFPvDWqkrQBhQUXyd+EZBzXmkL2xCYZg56plyZrqXRwbtvzTayS4
	 eAeoNRC9ycAJkWgB92LFmMPnpm2WItsbb+sT7EmY1ufEiJruvpcACf6q/DurSm/b0gCNr
	 MCxg3eXzk9lTmnQmfTeIBVQ8yE8wqSnqoZ3fZc1HEtAgOoi/ySua3YEvT38UzC2Vd6N4w
	 FA1ClWxDh6zHhOcHee419DI7RZ0+2d1o08pVTJqp0LpxF8UaDnocWQoJSI9Ak8YdolMBK
	 P6MsFmo5ASU1RTYXc2IlWPYfrdFtn1EFHBU6exNj/mr87TH1ccXkXYTZ7dv2T/OCxbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HG0sJbTq;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="do2OhJO/";
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDD3606A682
	for <linux-trace-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDD3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=HG0sJbTq;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=do2OhJO/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796458852;
	bh=BSFlyficx44w6s1g1kRKwKEO+bie3AOvbriYMoDaMwg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=HG0sJbTqXihJt8k8ypIiMg+Yfdr12dW47PopwciAZxHT8WPrAfSpZ1Z6c+yRLXhvy
	 hPZaEM44aZmZBX3fZtZdzsJzzsxdZaHUofsQYP0R2aeuZPc2MCqbFoBcvaZH3QlU98
	 Zwmar3VHabW3da7pRqjwMB+MMntxwi6aOS9/wB2sIfJd+cDcjYA5S5uauQoqLTnaMk
	 CTPn8tHn9bcgeg6zPff0A59wRcE1DRG8lvNhdQZU443D9ZBoMGC4jhsCogV0oH9lI7
	 Yx7fHoo/n8y/dlXXoSIavrEUTePMCrHIZZIsO37wEp5qgishdrKo3yMw0tm+HOCgrA
	 rWBDvCgQzL7Zw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id zhp1TvwDQFyyZ7aDSlv7jg
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 05 Dec 2026 08:20:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796458852; bh=BSFlyficx44w6s1g1kRKwKEO+bie3AOvbriYMoDaMwg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=do2OhJO/ROL4zqhIjOzJuTuXCKKT9Tgf1jOeNwYQfmD0TejTzhrw/nwx3H/5k6vSR
	 m0wtdF0VUf1lt6+q+rYL8qWTBzEU2yzozk99oTmAWKYeQpotJ0/MLbzq7iWtCYiX4k
	 ArSdSQS1CPAI+l/XxIhREORDOhArYLq1CT1tUy5oWZD4fhewRorSpJUSn/lMCuCPN/
	 LYrlfVIctzOM9wHQsSlyrqiYwVNgAX25K7T6Z3sBceKo0Mdo5qkY9AbzbzG0lVN4Dh
	 HE602kwRALvYvPmLSiCZI0dfzjntUUMlq0i294MsjuHuZLIhnxFHF5lQVaihTWtfg1
	 6bnhdKnduukgA==
X-Session-ID: PBbWOdcoS4q2Y1Oof6QOgA
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqKZFAMlFqJZ+HmwFxtr+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id PBbWOdcoS4q2Y1Oof6QOgA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 08:20:51 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2] tracing: check field variable references before removing histograms
Date: Sat,  5 Dec 2026 17:20:51 +0900
Message-ID: <179637501341.1425433.12285501811447803361@skku.edu>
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
warns and leaves a stale variable registration.

Keep the auxiliary histogram pointer with each field variable histogram.
Before single-trigger or file-wide removal, check its variables for
external references while excluding the complete removal set: the target
and all of its auxiliary histograms.  Remove the auxiliary histograms in
reverse creation order so sibling dependencies disappear first.

Fixes: 02205a6752f2 ("tracing: Add support for 'field variables'")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Exclude the target and all of its auxiliary histograms from reference
  checks, then tear the auxiliary set down in reverse order. This addresses
  the sibling-auxiliary case in the Sashiko AI review:
  https://lore.kernel.org/all/sashiko-outbox-249148@kernel.org/

v1: https://lore.kernel.org/all/179634936693.931432.2335780990204797817@skku.edu/

This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 kernel/trace/trace_events_hist.c | 61 ++++++++++++++++++++++++++------
 1 file changed, 51 insertions(+), 10 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff19e5..a5fc58736a48 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -558,6 +558,7 @@ struct field_var {
 
 struct field_var_hist {
 	struct trace_event_file		*file;
+	struct hist_trigger_data	*hist_data;
 	char				*cmd;
 };
 
@@ -962,10 +963,27 @@ static struct hist_field *find_var_ref(struct hist_trigger_data *hist_data,
 	return NULL;
 }
 
+static bool field_var_hist_is_owned_by(struct hist_trigger_data *hist_data,
+				       struct hist_trigger_data *owner)
+{
+	unsigned int i;
+
+	if (!owner)
+		return false;
+
+	for (i = 0; i < owner->n_field_var_hists; i++) {
+		if (owner->field_var_hists[i]->hist_data == hist_data)
+			return true;
+	}
+
+	return false;
+}
+
 /**
  * find_any_var_ref - Check if there is a reference to a given trigger variable
  * @hist_data: The hist trigger
  * @var_idx: The trigger variable identifier
+ * @exclude: A target trigger whose complete removal set should be ignored
  *
  * Check to see whether the given variable is currently referenced by
  * any other trigger.
@@ -977,14 +995,17 @@ static struct hist_field *find_var_ref(struct hist_trigger_data *hist_data,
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
+		    var_data->hist_data == exclude ||
+		    field_var_hist_is_owned_by(var_data->hist_data, exclude))
 			continue;
 		found = find_var_ref(var_data->hist_data, hist_data, var_idx);
 		if (found)
@@ -997,6 +1018,7 @@ static struct hist_field *find_any_var_ref(struct hist_trigger_data *hist_data,
 /**
  * check_var_refs - Check if there is a reference to any of trigger's variables
  * @hist_data: The hist trigger
+ * @exclude: An additional trigger to ignore
  *
  * A trigger can define one or more variables.  If any one of them is
  * currently referenced by any other trigger, this function will
@@ -1007,7 +1029,8 @@ static struct hist_field *find_any_var_ref(struct hist_trigger_data *hist_data,
  *
  * Return: True if there is a reference to any of trigger's variables
  */
-static bool check_var_refs(struct hist_trigger_data *hist_data)
+static bool check_var_refs(struct hist_trigger_data *hist_data,
+			   struct hist_trigger_data *exclude)
 {
 	struct hist_field *field;
 	bool found = false;
@@ -1016,7 +1039,7 @@ static bool check_var_refs(struct hist_trigger_data *hist_data)
 	for_each_hist_field(i, hist_data) {
 		field = hist_data->fields[i];
 		if (field && field->flags & HIST_FIELD_FL_VAR) {
-			if (find_any_var_ref(hist_data, field->var.idx)) {
+			if (find_any_var_ref(hist_data, field->var.idx, exclude)) {
 				found = true;
 				break;
 			}
@@ -1026,6 +1049,21 @@ static bool check_var_refs(struct hist_trigger_data *hist_data)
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
@@ -1114,7 +1152,7 @@ static void remove_hist_vars(struct hist_trigger_data *hist_data)
 	if (!var_data)
 		return;
 
-	if (WARN_ON(check_var_refs(hist_data)))
+	if (WARN_ON(check_var_refs(hist_data, NULL)))
 		return;
 
 	list_del(&var_data->list);
@@ -3160,6 +3198,7 @@ create_field_var_hist(struct hist_trigger_data *target_hist_data,
 		hist_err(tr, HIST_ERR_SYNTH_VAR_NOT_FOUND, errpos(field_name));
 		return ERR_PTR(-EINVAL);
 	}
+	var_hist->hist_data = event_var->var.hist_data;
 
 	return event_var;
 }
@@ -6374,9 +6413,9 @@ static void unregister_field_var_hists(struct hist_trigger_data *hist_data)
 	char *cmd;
 	int ret;
 
-	for (i = 0; i < hist_data->n_field_var_hists; i++) {
-		file = hist_data->field_var_hists[i]->file;
-		cmd = hist_data->field_var_hists[i]->cmd;
+	for (i = hist_data->n_field_var_hists; i > 0; i--) {
+		file = hist_data->field_var_hists[i - 1]->file;
+		cmd = hist_data->field_var_hists[i - 1]->cmd;
 		ret = event_hist_trigger_parse(&trigger_hist_cmd, file,
 					       "!hist", "hist", cmd);
 		WARN_ON_ONCE(ret < 0);
@@ -6760,7 +6799,8 @@ static bool hist_trigger_check_refs(struct event_trigger_data *data,
 			if (!hist_trigger_match(data, test, named_data, false))
 				continue;
 			hist_data = test->private_data;
-			if (check_var_refs(hist_data))
+			if (check_var_refs(hist_data, NULL) ||
+			    check_field_var_refs(hist_data))
 				return true;
 			break;
 		}
@@ -6823,7 +6863,8 @@ static bool hist_file_check_refs(struct trace_event_file *file)
 	list_for_each_entry(test, &file->triggers, list) {
 		if (test->cmd_ops->trigger_type == ETT_EVENT_HIST) {
 			hist_data = test->private_data;
-			if (check_var_refs(hist_data))
+			if (check_var_refs(hist_data, NULL) ||
+			    check_field_var_refs(hist_data))
 				return true;
 		}
 	}

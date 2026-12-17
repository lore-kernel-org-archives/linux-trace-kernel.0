Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524068;
	b=mosm/ek0K3/Ix05+hCwww9D24WnBO6n7GXhlsVyO4FVDrwBARwXPv9FupHGzcD/vR58i
	 0DPDYkNJnqQIX5Lahuix5sGaLefKVfbd98nu8I0MfMItCwtPjWJR4PSivMaU2UcrVu1qH
	 2YM3mJeNqdXeEnVxMX6eUcJf+rcz2Lhx3BFkL2muA0ilvpUtd+so/m8mkX9HBGsKDdaKv
	 zcXwpF/C1j8D9FvyfJ/T+aGaubGiIPTAZjjwhCCQucikyb1hfBs2r/zNNkoYE0SqhRqpx
	 uffztmzLxnLexebbINt9OuYP+20WzGs/CBH9GS3BaPT1lv33ZB8PzhtN+8JoVZKbNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524068;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=adF8axg1N4ir5mHzC73J3zxkTcPeEIXggc3I5tgD+kQ=;
	b=vyqRglppKazunV0y1YGdZwG4cLRYBdvb8OiEyoZBoxeHH7FmOMFkuBMn/C5Q2LbghTf7
	 c2MDM9gaxFM1cTezXFthcrYPva7UwoCd/51NV8Jvad/u0TRdDM7mHSBedggXJ6IN7ST+w
	 5rtjWYrB13S/VD4G3fxKld6IkDl1S8Rsq4ojK4u3dcG9QslEYeGHPfH5gMigEs9GwgkUT
	 XN/cBuwo9Vb5MyypqralfhBbSy4+CbXHERbM0Roa1hZqbAjH8deGIHt4ians2AFpCwITQ
	 vqWqOSCKo0cfnO7IUk3iHVgn6VDIY6JWXXTfOCH50uARjSxqpkoFdk8hBGqHgVZlaHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=qoDTc+BH;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AC7606A329;
	Thu, 17 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AC7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=qoDTc+BH
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D5EC180370;
	Thu, 17 Dec 2026 16:14:20 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id AED8D2E;
	Thu, 17 Dec 2026 16:14:18 +0000 (UTC)
Date: Thu, 17 Dec 2026 11:14:17 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Fengguang Wu <fengguang.wu@intel.com>,
 Tom Zanussi <tom.zanussi@linux.intel.com>, Tom Zanussi
 <zanussi@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] tracing: Compare more hist field properties for
 named histograms
Message-ID: <20261217111417.5236890d@gandalf.local.home>
In-Reply-To: <c3b7173ae2e8ef7019ff53768d4095dc3f11c27f.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
	<c3b7173ae2e8ef7019ff53768d4095dc3f11c27f.1797036808.git.kyuwon.cho@skku.edu>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: AED8D2E
X-Stat-Signature: dnmkmjsfouag6mrqmp7cy6am5brwyh86
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18MwbwiLvnKbWv66YxWajbA6vyC20FtVcU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=adF8axg1N4ir5mHzC73J3zxkTcPeEIXggc3I5tgD+kQ=; b=qoDTc+BHkwLwIv8g+SRht1fmvJeDI1+SVqrHtyHmKDkuDfbAlrW/EmJkuh5QN/qZfDDQVzLsNTLIElcCKpJ//GCbczDj62i+zUZy1Kf8hm/NVFRMkcuedKtYZNSDN4OfvkM7jPqtNNuF8J2QplijAqOF6XtG4skUDdjhPHav908=
X-HE-Tag: 1797524058-114041
X-HE-Meta: U2FsdGVkX1/CZ6o9BJPiUlzuqpGAxU87baqovLkVIupkUpAHUWlNMvQYUqVRwBEYri0o98+EfswSeBzXVjgOuy1S7oEW4mWo3v6x0Nn73LeRkhdsu76a3MDWCNSN0A9fig8RBLUOkV+IMDtyrW6v9OVQhC+w16y+BK7hy48D3nQNK6u4uux7KsBJZuJcnWchvg6k9TdqRlFa915pGP1VoiPebnELBvDcNbeTNU8aHLP6VfkncB8e4q5A3Go6aGpJ4hzyxAWX8dmYkhx8EPX0kmE9iaRAcenTz1u3gz0gpT1cRDC/kC6Dpl+ilV7ogpY9


Why is this [PATCH v5 1/2] (and the 2/2) under the [PATCH v4 0/5] series?

-- Steve


On Sat, 12 Dec 2026 18:26:10 +0900
Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> hist_trigger_match() decides whether a new named histogram trigger can
> share the histogram data of an existing trigger. For each field it
> compares only the flags, the event field, the offset, the size, the
> signedness and the variable name. Fields that differ in their function,
> bucket size, operator, constant, type, name, or in the system and event
> of a variable reference compare as equal, and the new trigger then uses
> the fields of the first trigger on the records of its own event.
> 
> Compare these properties as well. A folded constant is printed as a
> bare literal and reparsed without a name, so do not compare the name of
> constant fields.
> 
> This is also needed by the following patch, which moves these checks
> into a helper that compares the operands of expression fields.
> 
> Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
>  kernel/trace/trace_events_hist.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
> index d4702ad4e003..c8a966b21d82 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -6474,6 +6474,14 @@ static bool compatible_field(struct ftrace_event_field *field,
>  	return true;
>  }
>  
> +static bool compatible_optional_string(const char *str, const char *test_str)
> +{
> +	if (!str || !test_str)
> +		return str == test_str;
> +
> +	return strcmp(str, test_str) == 0;
> +}
> +
>  static bool hist_trigger_match(struct event_trigger_data *data,
>  			       struct event_trigger_data *data_test,
>  			       struct event_trigger_data *named_data,
> @@ -6524,6 +6532,27 @@ static bool hist_trigger_match(struct event_trigger_data *data,
>  		if (key_field->var.name &&
>  		    strcmp(key_field->var.name, key_field_test->var.name) != 0)
>  			return false;
> +		if (key_field->fn_num != key_field_test->fn_num)
> +			return false;
> +		if (key_field->buckets != key_field_test->buckets)
> +			return false;
> +		if (key_field->operator != key_field_test->operator)
> +			return false;
> +		if (key_field->constant != key_field_test->constant)
> +			return false;
> +		if (!compatible_optional_string(key_field->type,
> +						key_field_test->type))
> +			return false;
> +		if (!(key_field->flags & HIST_FIELD_FL_CONST) &&
> +		    !compatible_optional_string(key_field->name,
> +						key_field_test->name))
> +			return false;
> +		if (!compatible_optional_string(key_field->system,
> +						key_field_test->system))
> +			return false;
> +		if (!compatible_optional_string(key_field->event_name,
> +						key_field_test->event_name))
> +			return false;
>  	}
>  
>  	for (i = 0; i < hist_data->n_sort_keys; i++) {


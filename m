Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541435;
	b=olCFN0QGzylAKHRJF51jnb1GSoSx4bSeXqG8gEPYncl25sFkD8MXbgGLhDY3c8B25xpl
	 BWUo+PAVkYhQ2iJq1k2E6bQbPfRO/K9uVC/vySp590PlVP8aPCLJjRgjaSJGUgS8Z2ppj
	 /6DeC1590QeYQTm9ofpDJAw3A6uSuVfEbNaRnYGzHf/e3pRCQtfjg6fSkVhf9n/4fUtFO
	 P8x048fQ1r3qT/29p/1gPz7vKoO5m+z0Hw4L96XAwSm9lVBvjfczifZ7dbl3NIMSoZZnG
	 u2vcYT15Ld/Jnx8GZxdxldKZ/yWpXWEK0VMLoaJYO+KHjSgDXvCk/19PEpZKGjR/2Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541435;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=z9bFnyteJmJ8CeikCcn9OCIkjvTAYWtwE9wlOqt44sI=;
	b=wEgDTL6WBRS0s4oB8yvKRfDpF/4qOX+kFdH0QVxdzSF25GgM0VDl3Q3ky0VdVaooDOEm
	 ls2IcJwn92quNJdabtDtlk02/SzPWo26OCFkqrPv2WSid1GiXEsDf+SSmdW10JRSAYEPt
	 sEs9G1uu+NVAzlYRBh7nHdW/ilM+jTmFKxfWHmP1oG4jVvnf6CN937XKJu8mQh2zHeU/i
	 N4fW+SU/HbI+WPZXfeqwZqF2uxKA0XjiGXNWyDiDFBCTIDB0z6yddIGSB64FSUDIpA+Q/
	 vwREQErv0rI7Q984sNH7M7HZvP3Vh8ROixinLpuCfQkIJMMnjG9sqQrElybYHWhDVsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Ryd7lFhk;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBE8606A323
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBE8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Ryd7lFhk
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 248B8C04B8;
	Thu, 17 Dec 2026 21:03:47 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 0998E20010;
	Thu, 17 Dec 2026 21:03:44 +0000 (UTC)
Date: Thu, 17 Dec 2026 16:03:43 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
 linux-mm@kvack.org, kunwu.chan@gmail.com,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/damon/core: add damos_quota_goal tracepoint
Message-ID: <20261217160343.4e3ffc35@gandalf.local.home>
In-Reply-To: <20261217205838.42752-1-ravis.opensrc@gmail.com>
References: <20261217205838.42752-1-ravis.opensrc@gmail.com>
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
X-Rspamd-Queue-Id: 0998E20010
X-Stat-Signature: f58zz4ye35gjjfuehndgm9tbjqr6efek
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/VTW7T66CPq+EibCzkC4buLY2aHGRJlxE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=z9bFnyteJmJ8CeikCcn9OCIkjvTAYWtwE9wlOqt44sI=; b=Ryd7lFhkXc9Acnb1/2PIrOuyuFfbfDUBDPCxVEfr0wCGDY/7PWGaotwLFVR41JZwU3TsuEp6cHeBkmKj7AbFnagyXCATSzzipzBRQIVIf8VlTF2jczan86R2Xh7+yeveQV1L+11khajJ7Loa+p0Pys1HSb0KBMzFD3oU7SXZjtI=
X-HE-Tag: 1797541424-488352
X-HE-Meta: U2FsdGVkX1/tKj2TxGtgJelXilsdUULVuM2GMmJ+hBEqpgI2FXwnjDWJxw9ZNjKIE79V2lpMEpOQWGgWOJoUOyCn0fX+abpKDrP44v0iMtmiIxoSr0ejtLvbRkLudcb+J9hnXNo24QpdIAiB5od8ydPD+NiMrdMteX5GBTRfSbSKRv+G58R/WYRVCM321ntlSn43JRFPtxtL/7PPXl7QuHuaJn6ej9lmWAlM1mITvmga/RFqXwRd9nRkHiuLY+C8c5oWTzpWXGQqXME1hRF4W7tc8sTk5Q3QaRhbKeJYWlWvonEQMuJmocfyllPwWi+25KgaFfBrtLfyuzJ/2Qlm4J02G843uE7R

On Thu, 17 Dec 2026 12:58:38 -0800
Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 9995df4d9a61..c0fe26e18af8 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -3424,18 +3424,54 @@ static void damos_set_quota_goal_current_value(struct damon_ctx *c,
>  		goal->current_value = 0;
>  }
>  
> +static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
> +				   unsigned int goal_idx,
> +				   struct damos_quota_goal *goal)
> +{
> +	unsigned int cidx = 0, sidx = 0;
> +	struct damos *siter;
> +	int nid = NUMA_NO_NODE;
> +	u64 memcg_id = 0;
> +
> +	damon_for_each_scheme(siter, c) {
> +		if (siter == s)
> +			break;
> +		sidx++;
> +	}
> +	switch (goal->metric) {
> +	case DAMOS_QUOTA_NODE_MEMCG_USED_BP:
> +	case DAMOS_QUOTA_NODE_MEMCG_FREE_BP:
> +		memcg_id = goal->memcg_id;
> +		fallthrough;
> +	case DAMOS_QUOTA_NODE_MEM_USED_BP:
> +	case DAMOS_QUOTA_NODE_MEM_FREE_BP:
> +	case DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP:
> +		nid = goal->nid;
> +		break;
> +	default:
> +		break;
> +	}
> +	trace_damos_quota_goal(cidx, sidx, goal_idx, goal->metric, nid,
> +			       memcg_id, goal->target_value,
> +			       goal->current_value);

As this tracepoint only gets called within a branch of

   if (trace_damos_quota_goal_enabled()

It should use trace_call__damos_quota_goal() instead as there's no need to
have two static_branches for that tracepoint, when one will do.

-- Steve


> +}
> +
>  /* Return the highest score since it makes schemes least aggressive */
>  static unsigned long damos_quota_score(struct damon_ctx *c, struct damos *s)
>  {
>  	struct damos_quota_goal *goal;
>  	struct damos_quota *quota = &s->quota;
>  	unsigned long highest_score = 0;
> +	unsigned int goal_idx = 0;
>  
>  	damos_for_each_quota_goal(goal, quota) {
>  		damos_set_quota_goal_current_value(c, s, goal);
> +		if (trace_damos_quota_goal_enabled())
> +			damos_trace_quota_goal(c, s, goal_idx, goal);
>  		highest_score = max(highest_score,
>  				mult_frac(goal->current_value, 10000,
>  					goal->target_value));
> +		goal_idx++;
>  	}
>  
>  	return highest_score;
> 
> base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326768;
	b=zecnprsF6fRbEKuSdz3sZ3Dqg90vJ+lpwFImR3/Y96MlCl7EBpdJ5XIsZe0q5hPmLspx
	 8JiiuIwKKNdvTUirAk0Q0wxZVcm8NM2Y/Xk4aLDoAX4xSg9Pc/zJ1IqPTIRDCvSSxHQu9
	 Q0Aa+WaZG9QY74blBqh3FWUTZsBjJj6c8gT0WdpTm19XbmqUCvKEffQDA3vdeN+WT4W/e
	 DXkXvpnpodoiYLbqxGsVSRAFVMjUKNRniuQWdUJYqVxaitZO6J1sLHhJ/pmh4WEeKcccg
	 sH936om9i0vTmiyJW1PhHugVY4bMydWZealhambo+2lv/3fxnDzjQSf3Bm+u25woXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326768;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=MhBuSlPExkbSJ+zwejxzHeQjFpdD5VDKkHfiaN2cQ3Y=;
	b=nEo3b3cc+89jUj/0BQTZQdNh+Dbo9VIy2+5jS/vCmd2f3yPRZiyJIVWLbIXNjRu0B8A5
	 m8/BnhyHFBZvd2a78pSSTRDJ9kJIlRaKENOXJ6C0LSF8ECIzdEeVHHBP1TnuDqByBPZs9
	 1GBTqVN/oSCDK83L1gM6DWzBOA8PfJDGwkdNLaWWOrp7xF1NR6nPyrsz7CfqBXEknm7wK
	 DMOxgTtc7iWUs/VEDB2MrsnrJvi1/38bBx4pXYP5K7cTFeniIEJzSTewzXtzjqzepdFLC
	 UqvWq+AvoXJ0pFdH/QjC59/HouQrpNeW0QfUd+U4tzQIUUFCGLtHVTqdgWG23ts8vvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JS7iJR9e;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4577460A3808;
	Thu,  3 Dec 2026 19:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4577460A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JS7iJR9e
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C365EA649C;
	Thu,  3 Dec 2026 19:39:25 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id E834C2F;
	Thu,  3 Dec 2026 19:39:23 +0000 (UTC)
Date: Thu, 3 Dec 2026 14:39:22 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Carlier <devnexen@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/filters: Fix MATCH_END_ONLY on dynamic char
 arrays
Message-ID: <20261203143922.416a7fa5@gandalf.local.home>
In-Reply-To: <20261203145822.591395-1-devnexen@gmail.com>
References: <20261203145822.591395-1-devnexen@gmail.com>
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
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: E834C2F
X-Stat-Signature: m5ipuo1wp54r6kbfb586y4maprzpkgpj
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/amREnalvcNLMKAZRZnpVrSS6vTdcWZ5c=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=MhBuSlPExkbSJ+zwejxzHeQjFpdD5VDKkHfiaN2cQ3Y=; b=JS7iJR9erv8Kt0jUg7QjcEfDIp7yuE47B4CPfC5G80ez7R57vrI1c82AcTKaOuvdtW/relA3mnHlKx/8Ztv2RNXEd0dlcDkMXOc69bW2I1e6ad2mKhmZk9gDIjVwQe5F3TTXhOyKpyF7eMqRG2CgNN/8Qq4hY0A30KYxf57u4es=
X-HE-Tag: 1796326763-631585
X-HE-Meta: U2FsdGVkX19DlBodFSezEw044uar5g6yelHXYbzMTOuHFV2gKM6QK1CwTftUCVDj7rspV9O0vxNIwuvgzGzUnZLg/VJaLm9Am1PY082qtXkiDBzxh5gUAtXuLS9dsU/Qkycq3xvGFFUOqw1WLJptPMG1wHo3gfp1AtkDYsyNsqZWd6KYlGlWsJ5usRJ1gIaZnCduFbjlUuMQCE7DXOD5nyozH6FZc1p1SkKGpbqumAP5mxQGogqKxIHPSoy9jMUlFU4cGuD6XjtIAnuQSdhDyWjkk403wxrTC2Gsi4bw+KOQLNAa5jO/p51T5OF7EvIDHb4rh8pokuAGO1lsxOzQci3b2zzYJ3e44A1F2QOfXZBgBvuoFTP8EjnEPueEgodEnSFlJFQ02TYPyiiGrM9BzjaVjJuqIHJ53WBoxMuV2LA=

On Thu,  3 Dec 2026 14:58:22 +0000
David Carlier <devnexen@gmail.com> wrote:

> regex_match_end() assumes the length counts a trailing NUL, which is
> wrong for a __dynamic_array() of char. On xfs_lookup,
> 'name ~ "*.txt"' misses "foo.txt" and matches "a.txtz".
> 
> Remove it and use regex_match_end_str() for all MATCH_END_ONLY
> filters. The char pointer path passes strlen() + 1, so it behaves the
> same as before.
> 
> Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
> Suggested-by: Steven Rostedt <rostedt@goodmis.org>
> Signed-off-by: David Carlier <devnexen@gmail.com>
> ---
> Changes in v2:
> - Remove regex_match_end() and use regex_match_end_str() for all
>   MATCH_END_ONLY filters (Steven)
> - v1: https://lore.kernel.org/linux-trace-kernel/20261126215228.1205862-1-devnexen@gmail.com/
> 
>  kernel/trace/trace_events_filter.c | 24 ++++--------------------
>  1 file changed, 4 insertions(+), 20 deletions(-)
> 
> diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
> index 42a57cb57ff9..93fa6f6e3124 100644
> --- a/kernel/trace/trace_events_filter.c
> +++ b/kernel/trace/trace_events_filter.c
> @@ -1082,16 +1082,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
>  	return strnstr(str, r->pattern, len) != NULL;
>  }
>  
> -static int regex_match_end(char *str, struct regex *r, int len)
> -{
> -	int strlen = len - 1;
> -
> -	if (strlen >= r->len &&
> -	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
> -		return 1;
> -	return 0;
> -}
> -
>  static int regex_match_end_str(char *str, struct regex *r, int len)

Actually I was also thinking this should rename regex_match_end_str to
regex_match_end() and the dynamic one to regex_match_end_dyn()

-- Steve


>  {
>  	int slen;
> @@ -1203,7 +1193,7 @@ static void filter_build_regex(struct filter_pred *pred)
>  		r->match = regex_match_middle;
>  		break;
>  	case MATCH_END_ONLY:
> -		r->match = regex_match_end;
> +		r->match = regex_match_end_str;
>  		break;
>  	case MATCH_GLOB:
>  		r->match = regex_match_glob;
> @@ -2061,18 +2051,12 @@ static int parse_pred(const char *str, void *data,
>  
>  		if (field->filter_type == FILTER_COMM) {
>  			pred->fn_num = FILTER_PRED_FN_COMM;
> -			if (pred->regex->match == regex_match_end)
> -				pred->regex->match = regex_match_end_str;
> -
>  		} else if (field->filter_type == FILTER_STATIC_STRING) {
>  			pred->fn_num = FILTER_PRED_FN_STRING;
>  			pred->regex->field_len = field->size;
> -			if (pred->regex->match == regex_match_end) {
> -				if (!field->size)
> -					pred->regex->match = regex_match_end_dynstr;
> -				else
> -					pred->regex->match = regex_match_end_str;
> -			}
> +			if (pred->regex->match == regex_match_end_str &&
> +			    !field->size)
> +				pred->regex->match = regex_match_end_dynstr;
>  
>  		} else if (field->filter_type == FILTER_DYN_STRING) {
>  			pred->fn_num = FILTER_PRED_FN_STRLOC;


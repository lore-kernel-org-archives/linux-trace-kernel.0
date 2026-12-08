Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766713;
	b=xjUE9aeJEj6Pnowpx12W7zQh5mhIgE477tfpTBt0kZpIYeUy+ZaEr4WroZGz8RsufjMU
	 hDIRAnV98tTlr/foXxdN9BQHxFVWDYHr2RMHo4hFs85ToeY+w+5FLcAf64WnwnXvIJVtf
	 jIpX0hxZzy7qQjI2oHYqP8Wz74wFJ88TdCRGZiwIDnXZz/BBEAtUwTXfFBY3PI2aVIvXI
	 asl4fl2QHpqOY3bpYbzO+qJDSB2NhGe/wE520KC5luDPKk6Q8WyCUyKeLIIwMr2MSRn5x
	 ujpXRKVfdFp+AjC9s+f5lAQCeHruNlinpueqt+1RTviaFmTJx0fttHqTCAP9bgtbSHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766713;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=n18WBdB43e1CqRN1jexE5qSqQ5Z3UVnEsuNBUn1C/2w=;
	b=xULliFNCwoKHSqORgioOs6pDPQbg6BfCBWL8WVpHAJU8a5M0nrvjQTprdHS8ALcrfJVI
	 K+hpTiTsoPSiG9OXyanKl/dVrt8KCOOwp07avmNkeus1MhzOc0UC8+t+cKN76xW4GpWe2
	 k/TBulK7ZRe0D2z7hgE418j+9qniQVL9InHSn9eJLqc/uG03SiU1Ym17MEm9SR+aD7o3t
	 pfegxCWgJSHFNqTq5tzHTTuoGUpT5O8uX9dQA+7P/D1FWgv6/oKx7KqSYWWz9z3lRxfA2
	 Zxdby+SXKhYrEu9H4SgFuhEThf9G7bJ5U8+aAvCMBTK81VFra6jDmQmS6HpeSp9UfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JTPFEEDm;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26E9606A33B;
	Tue,  8 Dec 2026 21:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26E9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=JTPFEEDm
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 94B7112022A;
	Tue,  8 Dec 2026 21:51:44 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id 8C20E6000D;
	Tue,  8 Dec 2026 21:51:42 +0000 (UTC)
Date: Tue, 8 Dec 2026 16:51:41 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, kernel-team@android.com,
 linux-kernel@vger.kernel.org, leitao@debian.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ring-buffer: Let the reader spin on head page
 update
Message-ID: <20261208165141.5016f74d@gandalf.local.home>
In-Reply-To: <20261208154602.828769-2-vdonnefort@google.com>
References: <20261208154602.828769-1-vdonnefort@google.com>
	<20261208154602.828769-2-vdonnefort@google.com>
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
X-Rspamd-Queue-Id: 8C20E6000D
X-Stat-Signature: pqq6hq61nnzw8kxbmforoxgrdc9k5khp
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/FcdDokFrS2H6ZCQiTrBe/4RPxlRqIZDE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=n18WBdB43e1CqRN1jexE5qSqQ5Z3UVnEsuNBUn1C/2w=; b=JTPFEEDm36mWnjzp9iLPJbnef///zsmGZR73Cqrqwu0sd5rEG8aiA4e4r2EQFQckPWFMIY+hJOXNtsRVMH0MFGhqDj048WJHuD5W/SW/vhwDh0/ty2SVgg4/IF3Jv+tlkw3UW4aw7GkC3bnBRqypBJXr3ENvMgiZzbnZMDWJ5o4=
X-HE-Tag: 1796766702-697868
X-HE-Meta: U2FsdGVkX1/Efm30kciq12ExMq12iVwI2Ti1MUOc9yoIprutzqp1RlCWkw3ikjhRPirQxEAbSpgr/NRotq2kggn3+NF74uCeQZE8FEBh5lXDVzV0fJ5Lan58+Js4hNVZLfAbfq73xQ1Ig1TZnBJCxUBZOCxkCL2+mVOkpfeLL+CWltF292NGXhA9ngpZpQsQt2otvUw+vqByudcs55ZFNZBhLIOXHZ/CKcb/zaRNQSohw1f0HFo6nmKBpMzaZtwOdxaQWFH/q8NvAEFPXARGaZiPJQWMW9hJaLnGb/xbwbQ/E9PhJ53E2rQ9Rq3eDp/vdETj3LXkTvw4QumKoUt3pTXwMbRAeTK2

On Tue,  8 Dec 2026 15:46:01 +0000
Vincent Donnefort <vdonnefort@google.com> wrote:
>  
> +	/*
> +	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
> +	 * to HEAD, effectively releasing the reader.
> +	 */
> +	if (type == RB_PAGE_HEAD) {
> +		struct buffer_page *prev_page = next_page;
> +
> +		do {


I always get nervous with loops that can turn infinite.


> +			/* Interrupts might have moved the head further  */
> +			while (!rb_is_head_page(new_head, &prev_page->list)) {

There should be no update hit here too. We should probably add something here like:

> +				prev_page = new_head;
> +				rb_inc_page(&new_head);

				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
					return;


> +			}
> +
> +			/* Try to release the reader */
> +			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
> +						    RB_PAGE_HEAD_UPDATE);

And here:

			if (RB_WARN_ON(ret != RB_PAGE_NORMAL))
				return;

?

> +		} while (ret != RB_PAGE_HEAD_UPDATE);
> +	}
> +

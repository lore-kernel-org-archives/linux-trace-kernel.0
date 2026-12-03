Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304543;
	b=ddjwhpTbXC2PnBwy4Eg6FKacNkVo6iiOY7x+mVqM4Lhtwa7XT/LhtPR+ygZD4GELmN6l
	 51HkjLknb5xlfqiXy4zbOuQIAUn/+qHZZhQgXNgRjZGoZDARv+nAbq1Dmv8hPZ3aojGZw
	 z/g5xE8EMzbjmeha8i4UWswEh/g3OWkKA4oNw7C00IYB3rNJ3VBoh+H33oVlKQcFA9wb8
	 A+Nlouy/nCocbn1M0H6qbgGt9FZezjq2SwBDCyuyvg1OWmbN4coZBTaZZXB/UAl1mKij0
	 zDlOIahBeChNiO7v8e6wwYhb2w6bhtRonZJ4TuNIm87rc33DYtf0/57Pzj+CAL+0SVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304543;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=5WH3cmuITjpEa+txQtB9WTIaFBCMeWvZb9iMHly5Z4Y=;
	b=LkJlwrCoeHXrq5s8mSPPj9wTX8vC4Y4bz7bnKroJ+ivI5Sx1EHWGbJB6j08db3BYx8nw
	 tnIg4qLYpxzVuR4OJQP/ubxADuswhfjKUECL53mR9vv0BI4OHAdfd0S9PUMdhUD2W8Wvh
	 I4tA0680pHi7PYJAdQnz9i8Pm5dlyHqudG2QxKRjK3jAV15TwOCEI9gtBCW+g+OckmLpT
	 QCtVhoAHC6vn7a9OwkxGGwNwz3q/pBeM/HAtcgpz6Csp6Y77m0Xs9t877mrhZXYc5/zav
	 L6fulrZ5zZG/N5CKY2vJECPcgybFy/ftTzZao0Dnw/OGH0HBXTICateTcQtNuyQIn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ocKXKeqD;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B53606A338;
	Thu,  3 Dec 2026 13:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B53606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=ocKXKeqD
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0B147C06E2;
	Thu,  3 Dec 2026 13:29:00 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 2E09120028;
	Thu,  3 Dec 2026 13:28:59 +0000 (UTC)
Date: Thu, 3 Dec 2026 08:28:56 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Carlier <devnexen@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/filters: Fix MATCH_END_ONLY on dynamic char
 arrays
Message-ID: <20261203082856.79aec9cf@gandalf.local.home>
In-Reply-To: <20261126215228.1205862-1-devnexen@gmail.com>
References: <20261126215228.1205862-1-devnexen@gmail.com>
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
X-Rspamd-Queue-Id: 2E09120028
X-Stat-Signature: airdqyh16gotysw6gxdtsmqs6eky9p1o
X-Rspamd-Server: rspamout05
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+2LSSMMNmDUE36JdQyZ3Yec8iMoubz22g=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=5WH3cmuITjpEa+txQtB9WTIaFBCMeWvZb9iMHly5Z4Y=; b=ocKXKeqDFyjwitPnRrpPsu21SEvAe0uV0wvQf4A4rqVhvrpQIAkHl81PNAPSVdaY86X3+ej2zpUqUEKgRGeA8UpRHrCYNmhyhsAg2COQat2WOCmZBphYBgG7M/vDS9sUU7E/wERYQj7zdYQ5h6d6J6A5+Wfsu7jjju+AeSZvrSw=
X-HE-Tag: 1796304539-611762
X-HE-Meta: U2FsdGVkX1/Rqa6uFUjFtaYSn3wJ/6pwJGZoti7RhUkzFfmCF/Rb/E/M1ZwnO5EALxl3StWTXyGS9PX9sKkfv7iyp7gj4MZFToIqFTaIiujag2DnOCSKCcrQorhX2LlpaBIjcLYvSno/LlC0KanSPdafs/0Yxm+/Yb0YeppQdym8FwNhxHOtQxAJq5ehDAblbH8yCu+wHhnrRpizhg9ezL1JWjO1Eeixwx9AGfkvDML72K1lFbCI2vI0donMuu+Tt5Z2Teeq3HKI8c9ao2fi6gGQgv7gvmlGkqojlRoBVC+hYIpxTGf8oIsq/StciQP6QM/YsbCp4KV1ubh/bYCCtzGHaL4tB11y

On Thu, 26 Nov 2026 21:52:28 +0000
David Carlier <devnexen@gmail.com> wrote:

> regex_match_end() takes the string length as "len - 1", which holds
> for __string() fields where the length counts the trailing NUL. A
> __dynamic_array() of char does not have to be NUL-terminated or
> filled to its length. The xfs namespace events copy name->len bytes
> with no NUL, so the compare is off by one:
> 
>   # echo 'name ~ "*.txt"' > events/xfs/xfs_lookup/filter
> 
> misses "foo.txt" and matches "a.txtz".
> 
> Use regex_match_end_str() for dynamic strings as well, which finds
> the end with strnlen().

After this change, does anything actually use regex_match_end?

Why not just remove it or replace it with regex_match_end_str?

-- Steve

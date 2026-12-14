Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277705;
	b=Zp1QeGQjp7poKRYqe7gy+dcNFAt/Lm2QOEC2I62klBmeIcydUX47XUpZFSiyHy6cgPg3
	 SXl3F3EAyu/ScvgaQ4R/MZLPMELgd3SrXKOmf2rH50r6+r/hR+L3FBC2EoLoo9kwPqEf+
	 9grpugGEfujNHIN7A4jI/UISsyfIuppov34Zw60KWurVzX53jSynlNqDUsVfPd0hnlEtw
	 ukfshC3zsnKIIUx6r5BlBOpFBq8ozkH3f2G9TfwpXcoA4Aal9DwFfen8LSWuz5hbaXNnA
	 iClkj3ylHWF5y8RGvEtepuIs8QSYQaAen1sZRGnIc1AAi4mM7TbWwMdKZ2Ezr1Klc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277705;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=mcuSqmIW9SN1toaUoehCun+f8YkKX2J0YzjBdUv77jU=;
	b=Fc2oELe3AMXPUTu1Q9WVBp5pfKCEgasOvRiVVSp72+7Fxt9HzsQaVrflFRPhQdAlQ7aI
	 jzfXumjjtum0NxM4B5dPO8OOsCj/ZodIWrxIZAtUVcaCxCvt1jqnk+k12zKs5UDmnQs8V
	 xNxGiFtbngLkvznlokp2XywI5xAM1dYCpohYN4sHwGyZTi7++yoIgoQvQ9sZrc7MSXFc8
	 dvD6n5AddUoqVdtUwVnBMV70bTIAolDl9WV50YRfemBjj6oiftA8y7jfEs1/1wJ3X+znO
	 aDi8bAcg0q+cOYBxQA2gZITbhnpLs+f1iwuMOgLi2JxTNyX710Ts3zZN9d4SBR6gmNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=GaUuVzl7;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7250606A31D;
	Mon, 14 Dec 2026 19:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7250606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=GaUuVzl7
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2EA0B804F6;
	Mon, 14 Dec 2026 19:48:22 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id 4C9D720025;
	Mon, 14 Dec 2026 19:48:20 +0000 (UTC)
Date: Mon, 14 Dec 2026 14:48:18 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: <petegeeg@gmail.com>
Cc: "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Tom Zanussi
 <zanussi@kernel.org>
Subject: Re: [PATCH] tracing: Compare field offset in compatible_field()
Message-ID: <20261214144818.0b75886c@gandalf.local.home>
In-Reply-To: <20261214154811.0b25605f2f163195@gmail.com>
References: <20261214154811.0b25605f2f163195@gmail.com>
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
X-Rspamd-Queue-Id: 4C9D720025
X-Stat-Signature: meqwxqa9r5t1zyyz3n93tamjg9ofst1c
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+gieYDr0G2kuewTHWll3zKBceSBC4+5w0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=mcuSqmIW9SN1toaUoehCun+f8YkKX2J0YzjBdUv77jU=; b=GaUuVzl74E6pcIag0WiWhLNYz8aWSoJuwrAMp9nzRT9O18wdkT8Wylb9iOWp+kEtrW3B9DwfsEI7ihKOvTkbc8iadcrL0E61uLyz+5GwhZNBb/8odUa7I9X1OlFeSh9ZoG3OTS9cajVYrl90OPVsPral+nBIz4nT6gBq8TxcGQc=
X-HE-Tag: 1797277700-796350
X-HE-Meta: U2FsdGVkX19nnoKWocwsTCWG/cPQTfEYzTaqcCYYFgot+j7EdYCi5danZdDh2QRHPWN5x6EXSA0Ye95b4NbaIEsH7M6HxapHX5eIklv7u07vZfnoGkYsHmYWlZi4gdykip5ntEtiAg/nq7rKFVwpGlHoxgAAyzZIWjnh1zov03644KXAudMrKadLAQ/baAHFJ3mwzy2ZdpzQCJPE+Rlk7oV7TDjjtPwH+cbM5I9pLZ6a86vBUgCmW/oDnA4e/qkhONMOZfmYfpfI82ZZMnc+0kURxSr4WEzISvMx0GGqGkpBoGh1oHl/E3KVA5s0FmcJfTKxhFVs97mg3G8387LzCVZBXp4hzAzvJt20hpUh32F7T0Q8Pr1D1g==

On Mon, 14 Dec 2026 10:48:11 -0500
<petegeeg@gmail.com> wrote:

> Named histogram triggers shared across events whose identically named
> fields sit at different record offsets silently record wrong values.
> When a second event attaches to an existing named histogram,
> hist_register_trigger() reuses named_data->private_data directly, so
> the second event's records are read with the first event's
> ftrace_event_field descriptors.  compatible_field() checks name, type,
> size, and is_signed, but not field->offset, so sharing a named
> histogram on pid across sched:sched_waking and sched:sched_stat_runtime
> records comm bytes as pid.  Compare field->offset in compatible_field()
> so mismatched cross-event named triggers are rejected with -EINVAL.
> 
> Fixes: 5463bfda327b ("tracing: Add support for named hist triggers")
> Cc: stable@vger.kernel.org
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>

I don't know of anyone that uses named triggers and I'm wondering if we
should just deprecate it instead of fixing it.

It's one thing if someone sends a bug report/fix that discovered it via
using the code, it's completely different when it's discovered by the new
AI onslaught because it's something that can be fixed. I rather just remove
it than fix it.

The commit this fixes is 10 years old and nobody complained before.

-- Steve

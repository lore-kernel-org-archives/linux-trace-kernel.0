Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686174;
	b=k48Ir7isYqzgaeVDtppoaR/XpVQjVNW+Afr1s/hXtcT0cJinmKyo1+U6Qgev8QW7LSZ0
	 jZX0IMWn5zafM7yBM7biTgC/8FCGJ5cdJlc3TXnALb1c9cQPrSPnMuOtraFyzCQ+87/PK
	 0f9A4EPqJeyRlP38i+Gzn3OkkGMjli6SBajQZw7ZjJgkTMaHQDyS8D0ClNtkdZCnR5Z/n
	 4m6mljTVeYCbYNTBIxtBm5dFrBphNaVus+ht5KZHspEZgv0Z7TRZg9jtjEaYOXlIJ9XyD
	 OKEOv+7vy+HQM2woypFzckbF8KZbshTlXTxI3qolIJRX1OSWgb2b7vdRnsM7utIPj/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686174;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=CIIIgRXErnm3PAi5Uqnb37BebvGyPDJ+4OD6eFFY2l0=;
	b=VRTblYgBWqXKv0+JSfFxWW7STps6k3Q6e72rH103h4FtGZCtiTwgbaVo4fA12c8FPvJ3
	 44kQ0QiWUEHb4ooq6z56rqhTYZD8khOECvxJ3fXIxVnvw01k/5jmwme/tEKDNUBzCBCfZ
	 cKGPgGe++c/eDKMTtOJVX8mObfRYtFWkrYD4p1tIxQDJgnEEu/5ucKVEfQyN8zVwt9We8
	 nKloFxsiUHXH/exdGiXBZSOdGAsMKtwhI2Ud/buuSl56QffkP+Bfxc+TSUrQl9TBJH1Yo
	 wPk6ILJmb6kUmXDNzVcCoMnGAlX6cSvoE1esTBVBhMNSd/6Uo2Jm+LYO5kujeNVzzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xSRvQf9M;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2107606A32F;
	Sat, 19 Dec 2026 13:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2107606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xSRvQf9M
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DABE6A789D;
	Sat, 19 Dec 2026 13:16:10 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id B525E20025;
	Sat, 19 Dec 2026 13:16:08 +0000 (UTC)
Date: Sat, 19 Dec 2026 08:16:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Weiming Shi <bestswngs@gmail.com>, Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update
 failure
Message-ID: <20261219081604.539fe748@robin>
In-Reply-To: <undine-1797682262924155206-2a675b4abeed0efb@undined.local>
References: <20261218191904.1532531-2-bestswngs@gmail.com>
	<undine-1797682262924155206-2a675b4abeed0efb@undined.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: B525E20025
X-Stat-Signature: 36bq4hb5gy7uh9f3nwjfokmjweesa63j
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+QM7I431xTm1BTz8ccYZijPhhazMEyKQ0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=CIIIgRXErnm3PAi5Uqnb37BebvGyPDJ+4OD6eFFY2l0=; b=xSRvQf9MJ6qi4vzoRQEJS604ml5UNF1KsBYHV+/qtI6okf1+8EOpC4xGGAQocNjF0GOe1UoHmA/U8+UAsFkVkGyAEbgVk9oMgLHcZGJksW78UGjdAibFMpkuvkZRFEZ170wX5GKt+AOMsAdlRbagtrbINq/7ptZYfRpUSw2dymI=
X-HE-Tag: 1797686168-859262
X-HE-Meta: U2FsdGVkX1/PRTgnsVk4t8oPP4qVKLuh2ra5xt8Tp3WFuMTYtUoZM0CAfJ189cgugncF+naXPpj1GlMyg023QaPL0ey5QcvRD9TSmW9YSZzuRUy4z1nj+tdf4tY2nhdxBEbjgMZ+HwzNivaQeRcxwT7+us33YpcVEGqRof7XDsudA7rWsNaSbEe4/Kx+1bbrOVYyfCXpeTxqkiNw7VrwiQaZTGKlvkWwWuXTbV+fW7IA8CNXShUa9IR4AOxQFgw6IAUvb3dfn8/S3Fiit95Ex96h/dhS+UP/XWctcUtJPC6I2lUXK2uXgiYYUk9b5HqqfG7ly9bGRD7hNZw1yJeGjbosiIYowxcDOi6DFAl8HHY2HLEMU+CcC5DR52wrqvUrQ42Gkn699cJVJeVIHhId/g==

On Sat, 19 Dec 2026 21:11:02 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> Thanks for updating! This looks good to me.
> 
> Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Hi Masami,

This depends on changes in your probes branch, so you'll have to take
it (hopefully you test it well!).

Acked-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524155;
	b=F0CJvotHBNNudRpnWT60I/mIC1XQ1OIxRtP+OXE82zRPEFXHqz4oJv7OYIH3dJxIK5Cl
	 7aYDq8ZnwnpZGYk6ZeQLqiNHGbS6DpBv0cSzBoM8yzHoqssprn7TgommTJHvUJ4DUI4pV
	 fq71tQWsH+AEP8iZpclz8Lgo4DRQc3hQfPjWZ27yAFUJ+7fsgnKIO/4Yp7MukEjYrNs8h
	 ybf8Gerl4/i0eOHazGIuYPR4BzXXWzXWozS+PJgQMpsoL6tNkzb519cB4jSyHN7ZIiHxS
	 20jcd+Uax/KnhdAvMfACL2w8w/HlzOInwuJVUXTqzaOx+EaJ+qrx3jkqQui6H1mNM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524155;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=GdlJ6VBNqibH+TCg1o9ay7eChr6U7Bi/X78tPCMbx7g=;
	b=1KUCopjcAoLsdpHEIw/IkIilahxRbGMx+050F5Rd4huM2t6+Hiab7ugqZgMfH1Aw8Gnj
	 1llW8WTpEXz2+1Z1etZFqitza6EynyL+5GyXzvucz4FVb05TOGJJIsU7uqGwyTyDE10aC
	 WnMtE5lTzJGJBwFKr2O64iDEmQHuJY8lXga0sZkCkpcY04cm6zeXhygKV9sS479sOLo72
	 +DPc8vm0kgMF/3/H3cg0YbK6kSa60FjluB4N+5hjp9VrQa6LQnUyVhBKDv4st7XRDAJbp
	 Ph7LBDX0d0/gZmWXnOjTYO/EuoimyIWnZU3te8lCPZtZZ2ANigPtDI9/kyRo6eckL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=3I7CpCZk;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0DC606A31D;
	Thu, 17 Dec 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=3I7CpCZk
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 99742C037B;
	Thu, 17 Dec 2026 16:15:52 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 6EF872000E;
	Thu, 17 Dec 2026 16:15:50 +0000 (UTC)
Date: Thu, 17 Dec 2026 11:15:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Fengguang Wu <fengguang.wu@intel.com>,
 Tom Zanussi <tom.zanussi@linux.intel.com>, Tom Zanussi
 <zanussi@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/2] tracing: Compare named histogram expressions
 recursively
Message-ID: <20261217111548.3c6680f9@gandalf.local.home>
In-Reply-To: <cover.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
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
X-Stat-Signature: 6ndnk8n1ogezd7oydh5ycq5samwszyzz
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 6EF872000E
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/7k3pBO6pGwXPqKuUuCLONsy/Rga2gVd8=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=GdlJ6VBNqibH+TCg1o9ay7eChr6U7Bi/X78tPCMbx7g=; b=3I7CpCZkUWqVUChzXJyWhvq7jvDbUmEjarofsEqcXK8D61NGLVdeIxYbBGe1tvNnmgcPKzXeaAfl001bd5gOA+GCEm9wxtsMEqrVFyJdwxEcrLxwRngzdvO/1vEfSR6ZTZjRQ432h8WQ7iBfzD68OahfrF3dxTom3ZNyR7AxvKI=
X-HE-Tag: 1797524150-115406
X-HE-Meta: U2FsdGVkX1/hDW61JYmXa/7IXG3t0cVrrQf9FzlE93G6Zs7IBTxwgYUOaP0x0VESj6wCCylt15GWX2j8v+JZ+2Xl9ncyYYKoKveiKoRtn58NZc9J8H2tKcetBVDZgB+yVEKLbzJOCOkTOmbAjcW35IkwG92b9Fk0SaCbICEESE3jMI6Z2fkHmLt9FbG6vfttQEgjmGM5y7SUzpVYgcNT1gf72/c5pRPr+6sb0nzuy521Urq5hv6El3fNkbDnGtPfAciD4J833pAVzAS+x4aqsmvuZqs3MCBDh75UPo7qIurZbmQfqEsn94jYr6cbyDQk

On Sat, 12 Dec 2026 18:26:09 +0900
Kyuwon Cho <kyuwon.cho@skku.edu> wrote:

> A named histogram trigger shares the histogram data of an earlier
> trigger with the same name when hist_trigger_match() finds their keys
> and values compatible. That check compares only part of each top-level
> hist_field, so triggers with different expressions can share the data.
> The second trigger then evaluates the first trigger's fields on the
> records of its own event, which can read beyond the end of those
> records.

I plan on getting rid of named triggers so I am not fixing them.

-- Steve

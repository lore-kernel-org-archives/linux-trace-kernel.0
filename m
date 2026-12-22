Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949131;
	b=hWVcWbbaNws61RvdUspI1pIqfMNaM+CkLRNo1sHCO5yZpqhjyRmDZDUXYnjaIcZr6XBs
	 8JvLilEbnF7HTbokG6f+YuM6LjFq8OhRo+Z/Lqya1luPBbiX/P294VqS+u1TPuXjjTKwO
	 vTBWoGjOUSS49CsboKwe1+YkkPsqkCNoQXh+eeZ/zZobrTyTTM4ac6MMsqZB8xwmRb3+E
	 vGeSAxjl22jO5ZMwrQMymGJKKorjY8S+NPay23btGSKru5vW6tELSS1gDMBL3hG7UvnSd
	 FVluZ0xYo+/SMkZXkb62ZH7jf3M/JkYPZCDW2nfvQEJ+xMO9BOP3TZti9Z8A5NCyZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949131;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=1AvfwAzGrxDJFAizCLyVfr5J8E/vsQVTt0U00K5hXdY=;
	b=xOb5dcSrAfgwd0vIuS40eTOYgWyxaKHASz5ccRp4FT52ji3wERMJ2l2C2o8Dvv+UmmoZ
	 2rSPkOwpg9suPV6GFGKItPpATfK02K22PRDDyyXIVlOJN/uQi53Ar005QRwQpYc1w8ejK
	 UQh2ymMrtP0Zegmda+NGTfdcsC4OQViCF+erbpfl3rjXSK+z3fo7FuGFv3EhboYpqSF/Z
	 eoxAwvslFamY07488QrSFet5rm/7mCD8K4rLP2nPXb+gNENlXAwpApA2DUeWdHHkxJL6b
	 mit2DgJM7AbmvNKJuCPN3yzAX4JLanMJDeKSqR3M/3k4Hlb43Ouv5LUl22Y05ywOQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8sUBDaa;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7BB606A31A;
	Tue, 22 Dec 2026 14:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8sUBDaa
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6356112182D;
	Tue, 22 Dec 2026 14:18:49 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id 9C7842002B;
	Tue, 22 Dec 2026 14:18:47 +0000 (UTC)
Date: Tue, 22 Dec 2026 09:18:44 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: avoid cancelling autoremove_work synchronously
 under locks
Message-ID: <20261222091844.799e50bc@gandalf.local.home>
In-Reply-To: <179785780420.243262.3671591471270705077@whu.edu.cn>
References: <179785780420.243262.3671591471270705077@whu.edu.cn>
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
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 9C7842002B
X-Stat-Signature: djx8nschuhnje11jfw47fbgzoc84y1xb
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+vb636k59k6LoOfPGmkCYPByJ43EZqqQM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=1AvfwAzGrxDJFAizCLyVfr5J8E/vsQVTt0U00K5hXdY=; b=k8sUBDaa4ps8y9vTaVA2OM5Rl+FS25uqkNxOzeNV9gGT7tagy3qU5H7TGSvdPthVOyBUehdGPvZja5i+zQGb2rFKlbhoDhxMn9bBJ6En5pL8/3evs1YknVi//U0mBGCBpnftRKLOsxZI1t/p73UQWJUIyXZ7LMo8dWKD6FqdB/4=
X-HE-Tag: 1797949127-97703
X-HE-Meta: U2FsdGVkX1+rigWJx7P5UlRqF1S8FwuXyYNbG0+U2zoHYgUoIipk2z2YIWJQ59HbEDNB/gp8U3Gf366jyGnzRZSTb83P/pgKu7piSdk69xi9lWo8Ah88g8HgqQX3T3Rqc42A3p5/KejSjISBkBrQqTfW0fOfQ8Zs7Ot0INB759kaVBI1cp29pTrAct1tKiFN5gH99E83jG8ecuMJInTRWRX90eG0dhnTtG7DnQotskU34mWbxtQirsO4TWEbaj/aWGc65ocsiu2hrXnG/bSiWTD+TlpaCXDxYjskmoNyicamnjCUqloPLUdXYYqKFbgJt+J9vg8Lj9n5gcxj5nw4I06qQiu5Vqk9ieoTp8iJ3MOT3UBjhSwN8kZ+3BZ6wG9RQQ0HXh87DysSv9O6PGsViqqh/kBs4MhfHZhZOghWWmRn05ZmQrHTDWtI1nm+xgIhzVaKFrMQBYVWXFM/c0qLLw==

On Mon, 21 Dec 2026 20:56:44 +0800
Keqin Zhang <2024302183046@whu.edu.cn> wrote:

> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.
> 
> Thank you very much for your time and review.

You means fixing it like this?

  https://patch.msgid.link/179636442838.1289712.13795618409820116708.stgit@mhiramat.c.googlers.com

Which BTW is the correct fix.

Always check the latest mainline before spending time on fixing something.

-- Steve

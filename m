Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260837;
	b=G4vWD58ZLyM1ce5D+yeulnlON99fDbBI5lh1S5fBLUk5SgXfn3/mhfaNliUaiTEv4Ytx
	 4wG9rcz9dz56cs8XcBumqIVzJ8MNU8VkhsFjYrlcUhqI4/v652AVbH6NMF7zGeHS0Qai9
	 M7XrylNKCJCfy7OChVQQz7zi5OdU2Bvc7q0VAOvpiWCzn21LZtRuDgwYcL4ogLsg/8KOv
	 b124jQsIlT0ThcLHpsljyM0sROCQ2cJLp3aXqbRHe1yCYandRmOFVb4ND01oOnhMRDjYw
	 um0YXhv8VH1HNNOxzZkbaV40hOwb4lA3Vwr92D0iROebK24X+IuqhDXbICjUrueSHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hUcvZ1/tsqCX9VWGlu8cAXvMuShy/uTPlPGFi4zUzlk=;
	b=5sxz9xH+QTVo1TVOhb564wlSIRpIoADpHMfsWY6oUuOluQ7qVokIOrdpeEUAUlg831Et
	 JVNj/Ph4LQTX52x43vnpI1B/K7K1pvUMH/mVpkYM2SNJHusWNxOx5wx4ehzn6u466fbny
	 WADIS8BoowqG6npTFbIDOLsiWgT0xpjYjWtfBr6Nxdr83FXJh/QhKSvOUzA5N9tg+s0mc
	 Oi1bDRSnOOQIHHKKt8QUhtPATZI3zRFsMRfbNQ1a17msLW7kXEmLOYTGUJYE+kY+gNu2i
	 MemEY7PgvdaWajlDs74l7vnkObTwxIaSsHobhHCZh+4azDmbVeybeJ54HFdFeDc5b5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd+S0xGJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874CC606A322;
	Thu,  3 Dec 2026 01:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd+S0xGJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7111E1F000C1;
	Thu,  3 Dec 2026 01:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260837;
	bh=hUcvZ1/tsqCX9VWGlu8cAXvMuShy/uTPlPGFi4zUzlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kd+S0xGJb1fmNpo9fb7lAXa+zyZOhAXm9NIdfR2XSt8iUSiZ+zFz9/KkvjApePqiz
	 2AG6/Dd1dNR5KCxC+ywLRhMDZN0iB72yfUbZvTsuje76m9g7ffUH2SzjW7fAdx6Irx
	 rHZ/PkFfWGPj21VpsNsH02fYVxAcscAjWmDQEXaG92HjhlJ0OJLgWnQKu7YbM+sJEB
	 Ryz+ZZXnFwb8TcyI6d+j3Ejs5DVvI/jmquxfv6Skzre+zscO+n1gvc2TCSHCyvHtxF
	 W+1DYmHkgykKc2MWLnKJvogtMvxC+HKY/5uQiSUU9ZpCbmZD0f0emZvAhXHgE0GeaC
	 KbcBYXPY3GZhQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Antoine Tenart <atenart@kernel.org>, mathieu.desnoyers@efficios.com, vmalik@redhat.com, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and event file removal
Date: Thu, 03 Dec 2026 10:20:33 +0900
Message-ID: <undine-1796260833367088696-43c903a19e497330@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202113356.744159fc@gandalf.local.home>
References: <20261202162333.168965-1-atenart@kernel.org> <20261202113356.744159fc@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed, 2 Dec 2026 11:33:56 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Wed,  2 Dec 2026 17:23:07 +0100
> Antoine Tenart <atenart@kernel.org> wrote:
> 
> 
> > Since v1:
> > - Do not add back the synchronize_rcu() call and use Steven's suggestion
> >   instead (freeing the object after an RCU grace period).
> 
> Masami,
> 
> If you ack this, I can take this and my patch through the trace/urgent push
> I'm working on. Otherwise, you can push this through your branch (if you
> have something already brewing) and I'll push my patch through my branch.

I can pick this but it still has a sashiko's comment.
Should we wait for v3 to fix sashiko's comment?

Thank you,

> 
> -- Steve
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

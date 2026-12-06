Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556445;
	b=rDCY/GAD0sXMJsAenbgNdQDb8qDRZolvLRuTfkvBIu92dJ/IucO8yVR0u/ChD2+gkGJf
	 z/p4SOFJumzLBGk9DrHNEz7zNEt6H8llxrJYKTDa8LuNNbxxfa7a8Hyh82FJOf1j5f9gR
	 0cRCgLlAcqMnAHn085A8Rzt1pwAuJL/krfNnZ+lGCckm7p7w3NLv8QxlaG5bS/tUEz98J
	 Bka6b+/3cJJY+0t2Jn79tNTkz2UR9dHDUJfVpCsKsIjRrr948IDuagKI+5bQbeKD9qE+/
	 Qd14DhrH9mrRBZOOe7wA3gfAsNpgkU6Bv8gnLFJH5miVMav1rgUOjLt6sVEi9KBdKwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556445;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=d+jwTNvTno0lC35FFeXTpf0WQ2APJ33oISNt5ft9HK8=;
	b=XT/9nNOJYIuK2/AbQDYOZXMnqF+Qu6PVK8XUeTKAxxsuXxkSDQ+wDoNVx0Usapch+Tje
	 ZQeyZbFBuAegVEmfUzyGcWXUHSVjgza9a+zGMsTIruWzVf6pKDdE/1NHMataQgC/aK6Iz
	 mgwqBQGeRcXN8VAoRsliOkCBqDScHE8CgBBIMPpAdjEo19OdfyxorvdRG8hD+h39Th2Z5
	 +DPnd28L6Ykz2k9kW/UErAF6Zqh1yD2m1RfgdzG55bGUG3U+mQ6Plc216dZVstmSSNAJH
	 7OA/90Zo1R4QoHe2IlVNP9lCKWXynQj75D/Hf9/sTjxs4OaiIrjE4i39d0QQQT8rh7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=y0OiZG6I;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8dfYo9Mz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFC5606A31F;
	Sun,  6 Dec 2026 11:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AFC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=y0OiZG6I;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8dfYo9Mz
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796556442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d+jwTNvTno0lC35FFeXTpf0WQ2APJ33oISNt5ft9HK8=;
	b=y0OiZG6IOj9xXG46VRmh6XCl3ZmBDdmaG/TEPbWkGgwP3SJ+dK9AAGvTKK3jsLsQdxhMij
	Bq9pHApPxK5+fRvxvxRBaweVF7jTS/epeuzNP7ZU0Claa2q0Yu+Mnnn/lQfXA3eezCM2RR
	uKMMDxnTsi6mUAFyF3yEtR+xRZmPPEtsbVt0rSP2PUFTGwN2D+vsi9H6lwwxzVcXAAg9nV
	/DDprtwgx3pi7xfHYVx9ZeAZISwTmRGJ8Dyr+f0x8EyVTyOcjqt1Qoisfcsx8oeoQ7TE0U
	9uoLds/Af/6tCrn4ye/GfgnMsH7rUJCoRIDW8Nr2HV6QMSjoAOlAAllRcXdUNw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796556442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d+jwTNvTno0lC35FFeXTpf0WQ2APJ33oISNt5ft9HK8=;
	b=8dfYo9MzfG2geggZWMuohLQqcWE/xna0A2qdL81ki647uSsSciCgodpD+KGKZcKlmBA3Bb
	pMrNkMmgMgC8uoAw==
To: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
 Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Wen Yang <wen.yang@linux.dev>
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
In-Reply-To: <d8ea35200c3b007b01f9e54f21d771652e4b6325.camel@redhat.com>
References: <20261201073453.56226-2-gmonaco@redhat.com>
 <d8ea35200c3b007b01f9e54f21d771652e4b6325.camel@redhat.com>
Date: Sun, 06 Dec 2026 12:27:21 +0100
Message-ID: <87cxrek5t2.fsf@yellow.woof>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Gabriele Monaco <gmonaco@redhat.com> writes:
> This approach is yet again opening a can of worms..

Agree. I feel these three flags will create a maze to maintain. And
likely they are introducing new issues.

> In the end of the day what Karl proposed (initialise timers once at the
> beginning) is probably the best and simplest solution.
>
> I'm going to try and draft something like that, adding a path for per-task
> monitors too.

Sounds good.

Nam

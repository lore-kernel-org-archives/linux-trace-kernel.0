Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765394;
	b=ptKP1GCebqPcfZ5ajh8Fe/gk7GieRhi3Xy4EpNLDTkcQkxI4jalBuz+1r9RU1ribeI0H
	 koGf5G4tfTIXJO2MgnApWm0NdGjKh/VziobelSD+aOtt6kDWYL1kneF2Ou3+RdsIYO9mR
	 keu69cTG9npQYlRjluugLEk0O1s2xnENvT5c2TN1yTyWbhSBlkFmOQ1N15L+keqHpK5wf
	 e4koK6S1R9OrDVj7B/LbciGghm5kEaQ/CWPHEmeZo73AuWh+UJhLNjRhxFpQsi9qBiM4r
	 AT55OIilYHhs1Asb3Nq+my4gmggdQiQxZSkw2Aaea8lQ6XzEZSCjtbbqE/Gq2Zj7Jhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765394;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=urU9n3wwXosHc8Di9fTlXgXl7WRIMqaPZTxoXF0uh24=;
	b=zlvz5LeApTxE8QE7CxykRTLCt9KxNxDrsaNZEcDMMtnQKNQ2LYbXjFQwfRlE7J7yHXy4
	 eMqcMlEfxdDzHfUFZCvPdBxnCTEE64UX4a3QW2/KcEXRAY7t5StzZIBPEYluOS04UOfZ2
	 /2NztQGVSRcWKUCPvZrYkBrzWdb5chMn1hlYnjom6WRRnITsax9GUCiGVFTv4WlVrecKp
	 RDQOD3VBn7IZrK2m2ZVqVj8HAWb6AYdfOgtzxf2R0wezT818RHWAN5vYIKmqmZHynMD5S
	 SDWbAo2Bbcj+bPwC6Q2jL1wC1Sohsu0W2wX4uoinR/bFlF7zPmuiTcVywubTsmMR1Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gOwN/Cay";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BF8606A682;
	Tue,  8 Dec 2026 21:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOwN/Cay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF6201F00A04;
	Tue,  8 Dec 2026 21:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765394;
	bh=urU9n3wwXosHc8Di9fTlXgXl7WRIMqaPZTxoXF0uh24=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=gOwN/CaymlCukbsZf0y4sRYdqXsBJcP608MRYwcJzvn4aVD/KCWn114W+L0iq5XW6
	 o8InPnF2tTBl+pEuyz5ejs+zAUvDMwIa1cPjFytPjAV0/wSw4ApHILhNgdJP2kDnMs
	 WzPdrMDVYObhC5jGf3SCvf540/SbLlHD4uEt5iw2hf+KQEUqihRZHqhzvG2MyOSK7f
	 pkWhYeUhtvBz27nN3Mkg9k/x5uaEop9EpaNRoRVl9F/AlWTHWZ2CCu7nbajLlg9dsJ
	 uXFtgfQZCX6soC6IJdsBB/vu0v1IObBqo1Ae57+DULcY+boe/OooFk/Au/lWKj74cQ
	 81bHQ0VYKupqg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 83158780043;
	Tue,  8 Dec 2026 16:29:53 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:29:53 -0500
X-ME-Sender: <xms:0XYYa314WDs9nhs1kbOBwiruwUKJ-hmOCY0NvJ76Yxf5ldh-XMCpCw>
    <xme:0XYYaw5vthUKZ-_UN5McCeCuvkxSkDZX8iPdLpMG6Ffs50c39YRBpIYcGiclLkJjq
    Li4y9oAQJquxE4StWW4ASV6bomi3XSNljFHJLPzfYHk4X4RgIZUFaU>
X-ME-Proxy-Cause: dmFkZTELbpCMPProH2aO9np+EWVW3OZHNPuRbR0ym2s0UpuChMsh7aHjIbVFq63rRLht2H
    Vxnb2FmN/JvT4mVNhNg9u3hyBbXwNgkitsaVukWdduGw3cXPyUfi98ma4FZ3w7MCX4Xh8G
    nO7uXGmXMRCW4JjkwpYTC+phayRWT8+XEuI6dyFUJatDABKNpPK47Bo3mYVPO5mdtXSjbA
    riEepXOOP+DF0VVTWP7GSO60jsKBYM8gkyGFqSY5KSg7i0u8Tevwz0iP1GnYKQCiav/Gnk
    43x9+D5ew5gv1cre7x9JXwg3Va2vZHQmETq98tgtVrZ80oPA7O9Ao70hOBuQHkRVbbJvLq
    8HKLz2bPUQMJHAxAEC/RQcLc94a7aCPMEbWICW1hE1TO0SOolEJsl/Rvf1KECsmcMBuV62
    Cv3vVKqg7lYrfQwZEzkyj/IzxKb8JQHDibsVnx2jq3sJMIpdnoRKwo6ZyAqTjUuRHTP1KW
    WBB/Ejn+8MNF2jffbrPeAduqloztJKh9dDb1701fq4e0x1QWIev+KBvzH6Lm6zZNWKUz9A
    8/bb7l7oSBtDloUjaA7TmopYDpKF9G3HrIKL9jjAUCrFrFOT+g74kr9zY1tX3W9//Knhid
    pCW/DDx55wdSkXPKkg1gVK64Agf9hwOxGWX/pNGExnObmCAHS4N50jAaXq+A
X-ME-Proxy: <xmx:0XYYa3-rZaQm-PycQ3MN-gRjCEj18k5Zm9xJbtXOqHgcvtB0UDxfiA>
    <xmx:0XYYa_Iwu5FOKqw-4IX-qMMZPIQ925M7us_J8qpt6DJtvh6n9UWJPA>
    <xmx:0XYYaztptoXa0wbeAnWRpIX-FT3cejODNCBgnqgTOvob7jl0TD7C4Q>
    <xmx:0XYYawn_O1YClXU_dwIm6MvuXi5_45xjfyVBBWbuBumZenavOkAgDQ>
    <xmx:0XYYayn5Q7FQVsMDIBr5PjmFs_e8npwCw7z2nAWjnnJ2EkGDGdvzNNOe>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 54269F60088; Tue,  8 Dec 2026 16:29:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQTuYwOhV_MN
Date: Tue, 08 Dec 2026 16:29:32 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261208005001.15208-2-mason@kernel.org>
In-Reply-To: <20261208005001.15208-1-mason@kernel.org>
References: <20261208005001.15208-1-mason@kernel.org>
Subject: [PATCH v3 1/4] module: Remove BUG_ON() from strong_try_module_get()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

symbol_get() causes a use-after-free if it races with a failed load of
the symbol's module, and oopses if it races with an unload.

find_symbol() skips modules in MODULE_STATE_UNFORMED, but free_module()
can set that state right afterwards. strong_try_module_get() then hits
its BUG_ON().

If free_module() sets that state right after the BUG_ON() check,
try_module_get() only fails if refcnt is 0. After a failed load, refcnt
is still 1, so symbol_get() succeeds:

    symbol lookup                 module load
    =============                 ===========
                                  mod->init() fails
                                  mod->state = MODULE_STATE_GOING
    symbol_get()
      find_symbol()
      strong_try_module_get()
                                  free_module()
                                    mod->state = MODULE_STATE_UNFORMED
        try_module_get()
    use the symbol
      /* use after free */

The fix used here is to accept only modules in MODULE_STATE_LIVE.

Fixes: 944a1fa01266 ("module: don't unlink the module until we've removed all exposure.")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/module/main.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c1..56eb3683349e2 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -183,9 +183,11 @@ EXPORT_SYMBOL(unregister_module_notifier);
  */
 static inline int strong_try_module_get(struct module *mod)
 {
-	BUG_ON(mod && mod->state == MODULE_STATE_UNFORMED);
 	if (mod && mod->state == MODULE_STATE_COMING)
 		return -EBUSY;
+	/* try_module_get() accepts MODULE_STATE_UNFORMED */
+	if (mod && mod->state != MODULE_STATE_LIVE)
+		return -ENOENT;
 	if (try_module_get(mod))
 		return 0;
 	else


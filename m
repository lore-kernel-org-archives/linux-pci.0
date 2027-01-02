Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907154;
	b=Q0MAuo9x71+iyn+yzu1d4Yhhnp3860J4yewFHgjXJEJfaCrhEHNpMXA9nAEIx1xU84pc
	 5X8F0nGcCjg8NehYOehKtCy7xDXWDNUmEMWxEXTjd6U1ch5Qxn7Clwcifc66YhCq44WNC
	 8PKaEBTF1Q8FvjN7UAHyxzwACXKvjdlavYKGY9r2GkJOgn7yt/Q0Ln01dugRo2pCASmJJ
	 Y0gzlleF1vx9Bp+DlX/J5MUiZBbipJQAtvgKMK2tUFzzLq9gbC4EmaTbnHuKx+hJI0lCs
	 P1BooLhTvdbyFWamj2h2jkIYEqJq2txjSuS7Pr96MvJCodOaKNn9GXfExq3fqLZzfZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907154;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-Rspamd-Queue-Id;
	bh=F3bGTM/gQolnftIn2r6rh+S2hwjidkGNLseTR8mAE+s=;
	b=Mfx+j5pzOF+njbR9rUkH66OGgR09YgUv5kNCfF15w8KVQ05X1+3b42EtCqc/Zv7ZS4aY
	 ht0duGM15khhNHuC3tHh+IUgLLUgfkjqfzMomlUKsX0fzRG9/cF45/CvdSBATs6dsYC1z
	 ykOdfxsH3ikPMKGC29lx5OSGPk0+VSIELnQ1Myu8Dt1Iw0bWhTNllSangDxGeWh/qYkDt
	 fgecAacF26ulJ4jmjoPRCmNvXabFba+9O4bWiNKKiSCASsTbEbYREFB+0Mho+byXGCLFl
	 fxs/BxQfgjmbZ+OBqpy6Ioddc+xPXXqOQu2SZr0O3lsFUJCOcKPLrbUlTazW/7IcAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=zGl9pEM9;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178F2606A31F;
	Sat,  2 Jan 2027 16:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=zGl9pEM9
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4k1mJF3VSgzKnRZ;
	Sat, 02 Jan 2027 17:25:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1798907149;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F3bGTM/gQolnftIn2r6rh+S2hwjidkGNLseTR8mAE+s=;
	b=zGl9pEM93x3PDw7gTCTnhD57iXE/acDwAGbFCo5upU6MM6rQJgFwMmqsdc5t8U1IcI9PM8
	genqr4iBaQmalEcdpWZcQCXAiRdz+vhFchb6NgAq2tlo7B2NKKbvjWsPKP2XoSXTWkrN4E
	1vHl6b6CHrrHVONaBU1rmMehBE0MyeuRipELOQOh9MMsRjzK9psiKUKQXiQmCseKY0rhns
	Dl7JvTUm2HuFHCLgsLhF3LkPtMBA/Uky1fY2EsyLgcBoU4aNCe7+Aepx8bB0HUY7FWj5/3
	iadQxMw6sS4isd/wWy6oXqiaAAd3DEgxrYj8wM2FMtxL7I2XKoet3LBnhju9GA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=hugo@hsal.es
Date: Sat, 2 Jan 2027 16:25:49 +0000 (WET)
From: Hugo Sales <hugo@hsal.es>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org
Cc: linux-pci@vger.kernel.org, "bhelgaas@google.com" <bhelgaas@google.com>,
	"lukas@wunner.de" <lukas@wunner.de>,
	"rafael@kernel.org" <rafael@kernel.org>,
	"westeri@kernel.org" <westeri@kernel.org>,
	"superm1@kernel.org" <superm1@kernel.org>,
	"marcomsousa@gmail.com" <marcomsousa@gmail.com>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Message-ID: <1993020787.240459.1798907149044@app.mailbox.org>
In-Reply-To: <sashiko-outbox-295617@kernel.org>
References: <20270102-pciehp-no-hotadd-in-suspend-v2-1-33be6b7d35c5@hsal.es>
 <sashiko-outbox-295617@kernel.org>
Subject: Re: [PATCH v2] PCI: pciehp: Don't add devices while the port is
 being suspended
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-Rspamd-Queue-Id: 4k1mJF3VSgzKnRZ

On Sat, Jan 02, 2027 at 04:10:52PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can unconditionally queuing PCI_EXP_SLTSTA_PDC for every OFF_STATE slot
> here power on slots that were intentionally left off, and wake idle
> hotplug ports on every resume?

It can, but only an aborted suspend is new. After a full one,
pciehp_resume() already turns on an occupied slot that was turned off.
Empty slots get one extra check, which can briefly wake an idle port

> [Severity: Medium]
> Can pciehp_complete() race with an in-flight pciehp_ist() queued by
> pciehp_resume() or pciehp_resume_noirq() and cause the newly added card
> to be immediately surprise-removed?

No, I don't think it can. pciehp_complete() only queues the event in
OFF_STATE, with state_lock held, so before pciehp starts to add the card.
While adding it, pciehp_check_link_status() clears pending PDC and DLLSC
events once it finds the card

> [Severity: Medium]
> Can waiting up to 20 seconds here trigger a dpm_watchdog panic when
> PCIe error recovery collides with an active hot-add?

Only if the watchdog is set to 20 seconds or less. It depends on EXPERT
and PM_DEBUG, and the default is 120. Such a timeout is already too short
for PCI, because resume can wait up to 60 seconds for a device below a port

If you'd still like to cover that, the wait could be the lower of 20 seconds
and half the watchdog's timeout. The PM core would have to expose the
timeout for that, since it's private to drivers/base/power/main.c

> [Severity: Low]
> Is there a data race between the lockless READ_ONCE(ctrl->state) here
> and the plain writes to ctrl->state in pciehp_ctrl.c?

Yes, but it's harmless. state is a single byte, and the wait checks it
again when pciehp_ist() finishes. pciehp_ist() already reads it without
the lock too

I'm not currently planning a v3 for any of these, so v2 is ready
for review

Hugo

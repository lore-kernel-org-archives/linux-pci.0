Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515485;
	b=H5yTCzOphLtShU2uGJVZ4no4ilemuXHm/TIjxUOk4NMwIY/hE8WO7usOkNyY08dwUl0Z
	 v+0em5qtAsinIFZt5MA1D/eagwR5Pt8jZrigr5/wlz6ZARmW1k+rIvViHKjjphywz0Yqw
	 roAektl3gW8wRaKpHwHS6BWTGHj/Wf30yIQTAHu6P44ONCD8Pv7XmSlcVexupp/X8gNv3
	 beyEaq46nX9IeaftAbK2O+1aOdiEg4fxn+j9LuvlbjtFRptkx73M/+guWQnDou67IoDp9
	 ot7Gf7P0run4zCTQvlJwELU8Sg9jDhVXVQhyrWCgjTfvbyhRjX6V9FGF17BYDWpjSWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515485;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=NLzEdfCc1AWK2injpe1hQYAtJAnkBvb73tAWs1Si9Ig=;
	b=S16DgSKfmlUoYBMg6uXziHRJjL0YBAnUPqzPlGBwGvLLwX7igvfM3/Q5MRcynw3NH7pD
	 E9WL9ModmtBGzLV28UO97FXAZYXKLvYy6nmi9Nnd/l8voI7P4KOf6+s3VGg9PU33q2LSL
	 CluBhx6yvgdcggXOSLQv2uoUrXCOXJKIkHJU/8CdJLsrYi3DBsH8NxdKLs9Xc1l+CbWGp
	 WhBA3Jw5W7/lxtDih9ah2S/OjLDu9vWQiqk/3bCkvjk3IQcOGqPka5T5SzP8qSNbilmbr
	 /fGlRSlFYiMPh2r/3WQJ4s4LYTI3zKFFQlSx1wXBKoJgXY263jg76tyga4s5J808G3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ca1XRGQp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=s65TyBsi;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EB8606A32E
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 13:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12EB8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ca1XRGQp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=s65TyBsi
Date: Thu, 17 Dec 2026 14:51:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797515483;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NLzEdfCc1AWK2injpe1hQYAtJAnkBvb73tAWs1Si9Ig=;
	b=ca1XRGQpo8jhaoikse70qV/B+LAjwwueoB8dgg6g2zBKkCsR0S2zfQxnMCZ5NrWPzlK+d5
	buAqFUKOQ4w3uM4i2YR+hdIeg9kDRn3naxei9xgIjbF6z90dmXxyMT1+rnD4VEAOory70Z
	4Si/2XGOVR5GNy385zMEIMSEiqHes2UEn/WEK84OkjF8XE8PIJdeFwSPYtGWKBxzwy7tSl
	I/H8rhpsSNW239HWgIsiLN+HDYgbeoZuKUCTAVbFbjXIcUhKQ3JacY3zhcg6sSqtDsHWyP
	e9EpOUsTD7gFrHbYV6TGWBYXLo0hB56D3K10IWtWCjoOQ97maYDeprCnXXAoLQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797515483;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NLzEdfCc1AWK2injpe1hQYAtJAnkBvb73tAWs1Si9Ig=;
	b=s65TyBsiCtanVvlBEFZiP7zOWX/ikTiRSuRok9MUvZygxKwq7+NNqB0K8MCOZ9OLg8/6gz
	kO7Kpkgd7Mc0DNBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Sasha Levin <sashal@kernel.org>
Cc: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	xen-devel@lists.xenproject.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH] xen/pcifront: make sh_info_lock a raw spinlock
Message-ID: <20261217135121.L6qYbsAa@linutronix.de>
References: <20261217130440.2742547-1-sashal@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217130440.2742547-1-sashal@kernel.org>

On 2026-12-17 08:04:39 [-0500], Sasha Levin wrote:
> Reading or writing the config space of a passed-through device in a Xen
> PV guest through sysfs (lspci, or any user reading
> /sys/bus/pci/devices/*/config, which is world readable) goes through
> pci_user_read_config_*() or pci_user_write_config_*(). Those hold the
> raw pci_lock with interrupts disabled and call pcifront_bus_read() or
> pcifront_bus_write(), which take sh_info_lock in do_pci_op(). That is a
> spinlock_t, so on PREEMPT_RT it is a sleeping lock taken in atomic
> context, and it can really block, because do_pci_op() is also called
> without pci_lock from the lockless config accessors and the MSI paths.
> On other kernels lockdep reports an invalid wait context on the first
> such access when PROVE_RAW_LOCK_NESTING is enabled, which is the default
> on x86 with PROVE_LOCKING.
> 
> Make sh_info_lock a raw_spinlock_t. The section it protects copies the
> request to the shared page, notifies the backend and polls the event
> channel with hypercalls, may print and may queue the AER work. None of
> that sleeps. Without PREEMPT_RT the section already runs with interrupts
> disabled, and under pci_lock it does so on PREEMPT_RT as well.
> 
> Found with slockdep.
> 
> Fixes: 956a9202cd12 ("xen-pcifront: Xen PCI frontend driver.")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian

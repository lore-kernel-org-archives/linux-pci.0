Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717430;
	b=CRv9ncDmng69HWw2BNuqB463xIu5qWzST1Nh9BZ9RgDRiJNwFClLPSReQie+//C0assr
	 DA/Tkurm7QcLRS8Xz4jSwSK5JnkgsyEvXwkP6Q8EV3yExUCoq+GR4efqM5pv/t5XVfBuv
	 UF0kyp3TodE7cKn6J4EWJw+5Qi9YRZlonozeP8cXngw+7+0oszgG8q1Pzzroe86+4gxr4
	 FwNKJkJigsrq5v1Uf800ZyDdLIP1ALg7PKQQseRzsykWAoI9RQxjT4wTinrgIOXc7UsEG
	 fpOygeBrr72kXxoXSM2wa+g/f7FOqCKDhFEtTL6v3k03zlqp8uSjYKuGdNTKhjWc2Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717430;
	h=DMARC-Filter:DKIM-Signature:User-Agent:X-Original-From:
	 X-Lms-Return-Path:Subject:Message-Id:Mime-Version:In-Reply-To:
	 Content-Transfer-Encoding:Cc:Content-Type:To:From:Date:
	 Content-Language:References;
	bh=Yz3pz4NBNimhjCU6FH4Ezlrs7qEsTibqOKaTELYBATs=;
	b=zUbw7ZMwj6HQHAMPuw6wlOwY7K2RcxcDVubJkOO/80ThMt7DMLXf1xseYFWcR3qg/qts
	 HCQwRZv6uv+/MNZ8GL+QbFJt+JbsxCXtj+lkyuZ32IDIYmMNrddTfop/Wm+wXa+tLlxtv
	 QrOnLRTHGEIBSyXilSwVh7GNasnBX8A9FX2YvfzrCmpZ4nMLYzqPjRX3SNE72ldcbBgAf
	 7Knxrwz5osDWnyzQ8zGJ/p5KWXXca7gidaH4BNSnFmhM73eXYvheOum0UuopISIWwVCxz
	 VF67xslJGk0xQZzvTUKyDCijUftMMhDzBI/YbEtoRmIyy88ga/QwSMKAyiDlqI37hBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Z5RcdZuX;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B1E606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 11:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Z5RcdZuX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798717416; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Yz3pz4NBNimhjCU6FH4Ezlrs7qEsTibqOKaTELYBATs=;
 b=Z5RcdZuXGTn8w1wrVi600Q4G41t2e+RpA6vSBDPNRFIWaZsWTbyYKMweot9/m5kvns8e0b
 miCb5PISVT3Y7gk8BQh+z9SjOCDN7yKKKY4MhdUlQz0dRvHNaWWALmoKSQcyXqT0sYMFz7
 TrDXxvaJuu9ydIclYQQxrQu1EM5YvFF/Xfv9ExjlEto3sgy4kEaYIrMbu9z9lmkRA9Yffv
 1Pmr4ufa06ZIDhFIEZkLaSTOtOv3RpaE+yZKA070NvQ+uyGUc/+ND3U5+MD/3Q+5TGpmHT
 lz8G1YO+o4H1r+2T3GpdmBhOkRF1p/AvTtnR2wVxQel9PMXGQY6Z2zl4jog8nw==
User-Agent: Mozilla Thunderbird
X-Original-From: Diangang Li <lidiangang@bytedance.com>
X-Lms-Return-Path: <lba+26b363fe6+402609+vger.kernel.org+lidiangang@bytedance.com>
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
Message-Id: <478016e2-f93f-462e-9973-d2379315ea37@bytedance.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261231052407.3603797-1-rathodpriyank@google.com>
Content-Transfer-Encoding: 7bit
Cc: "Lukas Wunner" <lukas@wunner.de>, <linux-nvme@lists.infradead.org>, 
	<linux-pci@vger.kernel.org>
Content-Type: text/plain; charset=UTF-8
To: "Priyank Rathod" <rathodpriyank@google.com>, 
	"Diangang Li" <diangangli@gmail.com>, <kbusch@kernel.org>, 
	<axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>
From: "Diangang Li" <lidiangang@bytedance.com>
Date: Thu, 31 Dec 2026 19:43:24 +0800
Content-Language: en-US
References: <20261230100616.927035-1-diangangli@gmail.com> <20261231052407.3603797-1-rathodpriyank@google.com>

On 2026/12/31 13:24, Priyank Rathod wrote:
> Hi Diangang,
> 
> Leaving the controller stuck in NVME_CTRL_RESETTING on permanent failure
> is definitely a real hang. A few edge cases I noticed in this patch:
> 

Hi Priyank,

Thanks for the review.

> 1. `!pci_channel_offline(pdev)` misses a failed reset on non-fatal errors:
>     report_perm_failure_detected() in drivers/pci/pcie/err.c does not update
>     pdev->error_state. On a non-fatal error (pci_channel_io_normal),
>     nvme_error_detected() returns PCI_ERS_RESULT_CAN_RECOVER with error_state
>     still normal. If a sibling votes PCI_ERS_RESULT_NEED_RESET and
>     reset_subordinates() fails, pcie_do_recovery() jumps straight to
>     report_perm_failure_detected() without calling nvme_slot_reset(). Since
>     error_state is still pci_channel_io_normal, the early return skips
>     teardown even though a secondary bus reset was attempted and failed.
> 

On a non-fatal error, the controller stays NVME_CTRL_LIVE with unfrozen
queues and error_state remains pci_channel_io_normal, so nvme_timeout()
is not blocked. Once an I/O times out on an unreachable device after a
failed bus reset, CSTS reads ~0 (CFS set) and nvme_should_reset() drives
it through reset failure into NVME_CTRL_DEAD rather than hanging
indefinitely.

Dropping the pci_channel_offline() check would also tear down a healthy
or recoverable LIVE drive if recovery fails without a reset or during
another sibling's ->slot_reset().

So I plan to keep the pci_channel_offline() check in v2. Separately, I
can look into a PCI/ERR patch to mark subordinate devices disconnected
when an attempted bus or link reset fails so pci_channel_offline()
reflects that directly, and a follow-up patch so nvme_slot_reset()
resets LIVE controllers after a successful bus reset.

> 2. Race with an already-running ctrl.reset_work:
>     If reset_work is already in flight (for instance in NVME_CTRL_CONNECTING
>     or NVME_CTRL_RESETTING) when pci_channel_io_perm_failure arrives with
>     pci_channel_offline() true, nvme_error_detected() moves the controller to
>     NVME_CTRL_DEAD and re-queues reset_work while the active instance is still
>     running nvme_pci_enable() / nvme_setup_io_queues(). That active instance
>     can touch the dead device (and overwrite saved_config_space) before hitting
>     out: and running out_dead: a second time.
> 

Yes, that is a real race. In v2, I will call nvme_dev_disable(dev, true)
synchronously in nvme_error_detected() before queueing reset_work,
re-check NVME_CTRL_RESETTING under dev->shutdown_lock before
nvme_pci_enable(), and jump straight to out_dead when the controller is
already NVME_CTRL_DEAD. Running out_dead again on the re-queued work is
harmless since the teardown steps there are idempotent.

> 3. In-flight scan_work from NVME_CTRL_LIVE (e.g. s390/EEH):
>     If perm_failure arrives directly while NVME_CTRL_LIVE without a prior
>     frozen transition, setting NVME_CTRL_DEAD in nvme_error_detected() causes
>     nvme_dev_disable() in out_dead: to skip nvme_start_freeze(), leaving
>     NVME_CTRL_FROZEN clear. Since out_dead: doesn't flush ctrl->scan_work, an
>     in-flight nvme_alloc_ns() can add a namespace after
>     nvme_mark_namespaces_dead() already ran.
> 

Agreed. Flushing scan_work before marking namespaces dead can deadlock
on frozen queues, so in v2 I will check nvme_state_terminal() in
nvme_alloc_ns() (under namespaces_lock and again after
synchronize_srcu(&ctrl->srcu)) instead.

Best regards,
Diangang

> Thanks,
> Priyank

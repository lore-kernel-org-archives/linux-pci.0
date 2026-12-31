Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717499;
	b=1eGd7cv81VPA2Lw5QoyOAMnBCGwrCMihEDe67Ok4rgsgWB/etxFt1tLbNTVLc5FwWPtG
	 NGznTJALLLgvvh8OiWP4AjGRAHFEdPRKN9UP/2I9hdzk0BLy2RBxTDQbX/VZMzAvoh2Dl
	 i/xH3/zO6r3N91Pk5s2irOv/YOQ2h/DJU2zMQBlFkgH5k5+jAGfzLd/JoOnEyyOg5W2gW
	 ZZLMZwGl/ayPzbQKJsBp7pGDnoEp0cnZAJsla0M6uVamoFlNhD7E8Ox2VWQagZZl1sChS
	 3kcqvPdesOgDeanBrZPjRkCeJJ1y14ORZft984MZtSFMPn0PU8+//koWIybIK8ZHFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717499;
	h=DMARC-Filter:DKIM-Signature:Subject:X-Original-From:References:
	 Content-Transfer-Encoding:Content-Language:In-Reply-To:Message-Id:
	 Mime-Version:User-Agent:Content-Type:To:Cc:From:Date:
	 X-Lms-Return-Path;
	bh=Yz3pz4NBNimhjCU6FH4Ezlrs7qEsTibqOKaTELYBATs=;
	b=bXOSa/cTxT1bJ6w1glfMjXMZYOTLM+5eZLxZwg5hqZ/igEXzwWFbdxOo+feNYtqQYQVJ
	 FYit6oRNNsp+oI+sMCVX9YMBCVThjaYT9Q2cpi/hPqQSKm+1U52aeVg6tj0M/xgCpSTCk
	 rCAa1wW/IuHQVasFdRliYCeGFCKvZUdExjJd9OYFw2Q9uIyaCA6tKrtgzS8H+3nxgK9s3
	 3xsGLzMf6YrPBMwfz0rWK0wYorjk0FbQl/RtrbOWZEOdRsfwh0N0zDaLxjbpWdeg2retj
	 jBwzfEb948qCY0N3XW//YvOib/jnh77CLY82ccwbXB1Bfx0gv1Pk1HCh9FAIXE7Zfyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CQL28bn5;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9105606A68B
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 11:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9105606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=CQL28bn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798717494; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Yz3pz4NBNimhjCU6FH4Ezlrs7qEsTibqOKaTELYBATs=;
 b=CQL28bn5gDHqhQAVYTC3Em0njvPnLBmbjLXxGus5HCd+xiPllZ7/R8MOvmky/LLTvgiUT6
 nG/sM/WYTdxXNS8qMRTyFvBVMj4C6GRTa0aBcrwre3kzVnnYGKaAyF41c//j7yGVev6aw4
 VtCQa0pOkaHIJtAKzWe+X9Yqf2dyVyP+hc4ODkThtIPm3KRStoN2FnsfM4ktTti8Vl1DOA
 SPe4FgqbWPtibAp0F7l/Ehix8/4CnE5HVdxxO4niN2NMCQ+eBdZM582dE83Flr1kqGYTj8
 8+qzbMfmegxXU+gfguhR3/xYDyb50x10Z6P0hgd6uBe4xoilsCoNPNdBSW9zkw==
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
X-Original-From: Diangang Li <lidiangang@bytedance.com>
References: <20261230100616.927035-1-diangangli@gmail.com> <20261231052407.3603797-1-rathodpriyank@google.com>
Content-Transfer-Encoding: 7bit
Content-Language: en-US
In-Reply-To: <20261231052407.3603797-1-rathodpriyank@google.com>
Message-Id: <e74a87bf-46fd-42da-a2bd-1add09d5f6e3@bytedance.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Type: text/plain; charset=UTF-8
To: "Priyank Rathod" <rathodpriyank@google.com>, 
	"Diangang Li" <diangangli@gmail.com>, <kbusch@kernel.org>, 
	<axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>
Cc: "Lukas Wunner" <lukas@wunner.de>, <linux-nvme@lists.infradead.org>, 
	<linux-pci@vger.kernel.org>
From: "Diangang Li" <lidiangang@bytedance.com>
Date: Thu, 31 Dec 2026 19:44:38 +0800
X-Lms-Return-Path: <lba+26b364034+a4201c+vger.kernel.org+lidiangang@bytedance.com>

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

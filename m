Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906343;
	b=zJ49FDa1KnRcRuuGOeP0rKGwo4Te9vpygOvj2laX3tbcSnOqtFtOWVU+Q7n+1U+qw0is
	 fSVwYaAWnu/Fsf8Kjy1GJYOn1eoYi32mgL0x5CukwmphKpkCFVqruiEbnDYgMhrMlVc8h
	 4phu9pW/7mrIjJg+jbIIGAO/ZONqwjg4jlmAT8bcAy/Jnll6Kzc/0hnXhMpd+o4r/9Pbm
	 lwyAPT0fC8zXxl4BNrtTPSK155DA5Sh4Rddk21B8TXZazSJsnOGxdiMwEXKpl+qnERpJY
	 /hKXyQ8wxUvf0A4qjLNgwXQ1rJ+1+rvOlV8c2Q6Z3mQJF0VKut+79GbrPvqxPZhTY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906343;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GRiN1nBSApEV/v+Wjf5d5slL0vDeHTvJV05dtF73eCM=;
	b=2RLNFz5Boq+pKbKrMgnuW4iwbZWAiZ6k/WvBcSYGKLYTvYet+xVpz2uFW5BBDWcOZwVv
	 Mrl2/Azm52S//vSNpeJLs6kpMr/zDFMwBHN/cr68G5hFnI8Yuqe68U+Urkj3oidiLfyA1
	 2rjGYFSqfzk8IONh1dHGbxwS58b9wdrOG30GcdeGsKfwxqAP6l6fm6nwoawKf9uLu4IUJ
	 /PG8CFSlxvvsop0yHjftyks4/xTcrE4tt0Ni0LlGvXBtaEmM7UJAhU5SRJeQNo4GLim+X
	 KVSINnk1OnOSK7OuiL0byFH3o0yILugjDs2VjKTOVGNYrQqI19KmcqvTp1yhbFM2Yxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kdPgkgZa;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43A4606A31A;
	Tue, 22 Dec 2026 02:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kdPgkgZa
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797906339; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=GRiN1nBSApEV/v+Wjf5d5slL0vDeHTvJV05dtF73eCM=;
	b=kdPgkgZaNaYMiyOVU8xoCqrrDKGI2Wkec4mnSMyJmZ9zwf1NRrEds1ZSiMOGd+GyAPyZQN/i/FrB7VeBvG0SUSZYaJbgFeuO4NNQXeBjec/bi6GGDyeuHTQB9XUhv/XfUYiCcmmtFENIA+YT5E4RJ5f7FMaA9vtlgXsB8C/tjqs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XI0dMcX_1797906326;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XI0dMcX_1797906326 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:25:37 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org,
	iommu@lists.linux.dev
Cc: bhelgaas@google.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	nicolinc@nvidia.com,
	kevin.tian@intel.com,
	jgg@ziepe.ca,
	peterz@infradead.org,
	mingo@redhat.com,
	boqun@kernel.org,
	longman@redhat.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2 0/2] PCI: Block IOMMU activity during slot and bus resets
Date: Tue, 22 Dec 2026 10:25:22 +0800
Message-ID: <cover.1797906038.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
References: <20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series blocks IOMMU activity across slot and bus resets, restores
configuration before re-enabling IOMMU activity, and excludes topology
changes while the reset scope is being used.

---
v1: https://lore.kernel.org/all/20261221010351.2458971-1-jiangtianfeng@linux.alibaba.com/
Changes in v2:
- Hold the rescan/remove lock across the complete operation and support
  callers that already hold it.
- Establish rescan/remove locking before waiting for pciehp reset_lock.
- Restore configuration, then IOMMU activity, then driver reset_done for
  each device in parent-before-child order.
- Check virtual buses and reject VFs and PFs with enabled VFs before any
  physical reset. Enabled SR-IOV configurations are not yet recovered.
- Precheck all slots of a multi-slot bridge before resetting any slot.
- Preserve restoration after preparation or physical reset failures.
- Add direct production KUnit coverage, including public slot/bus entry,
  physical reset counts, failure paths, lock reentry and a deterministic
  pciehp lock-order concurrency test.
- Correct the KUnit prompt dependency for KUNIT_ALL_TESTS.

The AER pci_bus_error_reset() path uses PCI_RESET_NO_RESTORE and remains
unchanged. Ordinary function-level reset paths are not changed by this
series.

Validation on the current mainline:
- Non-RT and PREEMPT_RT images built with PROVE_LOCKING, DEBUG_LOCK_ALLOC
  and LOCKDEP enabled.
- PCI reset KUnit: 9/9 in each configuration.
- pciehp lock-order KUnit: 1/1 in each configuration.
- No lockdep, WARN, Oops or panic findings in either run.

The tests use QEMU and controlled fake topologies. They do not claim
physical DMA/ATS/PASID validation, enabled-VF recovery, AER no-restore
IOMMU integration, or target-hardware remove/rescan coverage.

Qoder assisted with analysis, implementation and validation. The human
submitter is responsible for reviewing and signing the changes.

Jiangtian Feng (2):
  PCI: Block IOMMU activity during slot and bus resets
  PCI: Add KUnit tests for slot and bus reset IOMMU handling

 drivers/iommu/iommu.c            |   5 +
 drivers/pci/Kconfig              |  10 +
 drivers/pci/hotplug/pciehp_pci.c | 114 ++++++-
 drivers/pci/pci.c                | 170 ++++++++--
 drivers/pci/pci_kunit_test.c     | 528 +++++++++++++++++++++++++++++++
 kernel/locking/rtmutex_api.c     |   8 +
 6 files changed, 814 insertions(+), 21 deletions(-)
 create mode 100644 drivers/pci/pci_kunit_test.c


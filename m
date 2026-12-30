Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625203;
	b=3vNcZe1kcQn6viWNN/awDh+mWOyooRl/TZ+pxEbwvIUDOnEZXPjvNtNRVc0GLWFDQq+F
	 OeIQCWqR+J6tuG3Cj3CCkQmdcKAFH8ul4r5YwlU6LPoXObzakzCz7+gJsDa9bU6JD3I/R
	 kfFNkeYtuuKyehpU05+nZpU9dcGkNdVnUABLu124ffMnbVFPNCdz521lQPfdKcD/opiiO
	 dAfIxs32npAL79x2NFDphJvEHe/RcqEUURmSrc5qusIV12Env4p8UEDuD9JMboM/U6aR8
	 ndnj1/U0wVXZrt11dB3VBXOL384MGkwbpyM3pIxfZpm5H5WCy4toaoRMiP5pysinJFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OtUfhsqLc/DM4CMK/+loNCcMJhSKUTjWkwk4SA6XQzo=;
	b=qXJfUUwS/LcWEXmtljNP4yk1XMEqCfn7l9eJ06qBGTpiXF1Ea0RbvhUJoENhbqfhx0f1
	 ntOjAjnqHjdIomxgv6NzsX4t6l1m4XuCkHqSuAPEcVGPbzNy4mk5Dhh7aLqRELxrgaSxz
	 s+M3ni8xhTYTwaBtQlIvULLVnQR9I4kMyNNSwjrSPGWvUt6SRoEv8D0BL4nEBXRFvDv9p
	 i5PlFPEF339pX+WGQVMaDmwUPjN0ixb3z1a5bTBvglXxPs0lN1KOjAP99VeVkMvwG5LmR
	 8f1cdyfKiQMqYjpZPiG4XEiGJIkotS/Vmm/ZW7Mfq9AvluSw6cehgnwlmSpb60FHwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYH9Kr9F;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B7606A68E
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580B7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYH9Kr9F
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2468a852dso3017876b3a.3
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 02:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625203; x=1799230003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtUfhsqLc/DM4CMK/+loNCcMJhSKUTjWkwk4SA6XQzo=;
        b=LYH9Kr9F/JMxkk/XVG+q+pUniYuRnvKr1o+n0hm9IC08jdbCuT80djiKhJbTsUgqnm
         3cYdzCOFmMmXmn6Chczo4Z6ayBginJsncjnYJZfvWH4UuDCbvh23s9EEr+4iE5oQHuv4
         M+OHMp7PDxcQUmJAWRDCSDjvitN6SlQCyTLI5niV1N7EF9VDrUxVMHGFlaLDfJMrfzNQ
         QkatDDWWrdRcbziyjvkc/cVmu3xBH7Ya5hzry2Fb5hoBuibbAnARbFgO0dlkiy5fjvT3
         /xPEVF0QfmmpuQH1oCDRgCO1wJldOmooLE8/tWGJ9SaPb+Ci06sn3zV/uqefznIhqx7w
         oXKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625203; x=1799230003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtUfhsqLc/DM4CMK/+loNCcMJhSKUTjWkwk4SA6XQzo=;
        b=dvwobm+lfaAxV2v04phQBWyP7V27VGUyVSX5Namj+BpfJ9LdOxGEtMbq6KfVs6amHX
         z4y5MLd92PUei3ouIWs8aB8njsO7Su51uGj1Ok0eFhXK+KbMmp570R+w0HpgsztxMmwX
         82rCf9bPdUjeZOQIMLghGvHDesLdiL/LP045vb1iuRWiYnyhIPvr5uAAcHnCSFrDOEON
         hlg9UQp70VSFGN+WfayZiwDmxNxqZiXIacpQeaapZVIqLGjl8heG+vE4MZeIpsYFTgCs
         syVvkB838lBhWZAs7VhFnyLLYkLZ8spBmZf2ZebIt3jgW8KeFsoOh+R+B4Aq5i3NQ0ds
         Z3nA==
X-Forwarded-Encrypted: i=1; AL+hErG6kHhwP2bufnvnMQoy5tHd4a2y9lCRPUWak+Vo0iuGzWXtA2Ow1Es1uJPP3ybkVQLn4GUkxbVdVqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHguJYMsMeOidOjHdBACFjAx7S63WCft3IH3fK+DVNz/YxjqNmO
	cKi2a17W9NKS99qbIiJEEP5+B0oiUImqBuMGevYtorgPO9///nY1m6ET
X-Gm-Gg: AZFdTZc7DejdIn1uvbzsTh+JKFYvlFL8gFPRQKffzQvyAjTxBhxoxlQ0YGG6c/BG+zR
	FObP9A13GmhQnl+LVuFTX9c26+huycGoDaoCIh5Q0PmwffIinbK7wKUBKvO2g8vst0dqS87s2nU
	CfcQqrvCS8jhTgKbDO3V6USx6bG8w1zoQ8hhF9BcJxbbT6uf9GkJe9etQUDjg8hLL9pHy3j2QBn
	NQS2Y3R32PNK5UFlha7AHMx+SADZb0DCMdxLlULlu1EAUisJJ1ZYri+gTqIJWx6FO3sE5IXoohI
	mBRLXca/Qbv7iZpKi2bG+HYUkFqv/4JUrnbuiY9eiQV/rCugJuu8491q0BI26gAkw0LSbPMnoKG
	mL3ZILeZMSehb5ZOQWXakx1oHDzz4TOcMnbGdV5QFb5z3mTbybMY/Yd84MMyo3M8Qt1hV+uZTIg
	Chovkhv7HZNxmv7F8QgV3kase/+WbzHLOABp1JQ1MInZ79qvujND1lz0ex99JJEsBtzvXpU81x5
	1UNrKVZXP8bhiY41qZpXaDGZ50rbowxpw8HnzogiBfyE45u7+2PEsOR/cWRa1hCo9avhPO0TVfq
	pqdm3tmet51uzABryN9Cf8PvEKhjrMpJ8uWB1XxPwGaZpa1h9qb7U3E1Lw==
X-Received: by 2002:a05:6a00:8085:b0:8ef:8ba:76c2 with SMTP id d2e1a72fcca58-8f274e28f62mr18455969b3a.50.1798625202495;
        Wed, 30 Dec 2026 02:06:42 -0800 (PST)
Received: from tmp.U7K6pYZ2ox ([221.194.165.141])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b0e0sm24227270b3a.17.2026.12.30.02.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:06:41 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	Lukas Wunner <lukas@wunner.de>,
	linux-pci@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
Date: Wed, 30 Dec 2026 18:06:16 +0800
Message-Id: <20261230100616.927035-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Diangang Li <lidiangang@bytedance.com>

Commit 9011f0667c93 ("PCI/ERR: Notify drivers on failure to recover")
and commit 4cdf2f4e24ff ("s390/pci: implement minimal PCI error
recovery") report pci_channel_io_perm_failure via ->error_detected()
when PCI error recovery fails without removing the device.

nvme_error_detected() only logs a warning and returns
PCI_ERS_RESULT_DISCONNECT. A controller frozen earlier by
pci_channel_io_frozen never receives ->slot_reset() and stays in
NVME_CTRL_RESETTING with frozen namespace queues and quiesced tagsets.
New I/O blocks forever in __bio_queue_enter() and nvme_shutdown()
blocks in nvme_wait_reset(). We hit this on production servers where
NVMe drives share a PCIe switch with a GPU lacking AER callbacks; a
fatal error made recovery fail and hung jbd2 until a hard reboot.

When pci_channel_io_perm_failure is reported on an offline channel,
transition the controller through NVME_CTRL_DELETING to NVME_CTRL_DEAD
and queue ctrl.reset_work to disable it and mark its namespaces dead.
Running teardown in ctrl.reset_work avoids calling into the block layer
under pci_bus_sem and the PCI device lock, and serializes with any
in-flight reset or nvme_remove(). Skip the reset failure warnings in
nvme_reset_work() when the controller is already NVME_CTRL_DEAD.

Return early when pci_channel_offline() is false. On a non-fatal error
with a sibling lacking AER callbacks, the controller was never frozen.
After commit 45bc82563d55 ("PCI/ERR: Update device error_state already
after reset"), nvme_slot_reset() has already queued a reset before a
sibling fails ->slot_reset(). If the device is unreachable, reset_work
or nvme_timeout() will tear it down.

Fixes: a0a3408ee614 ("NVMe: Add pci error handlers")
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 drivers/nvme/host/pci.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e5..9599f0c6384c 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3652,12 +3652,15 @@ static void nvme_reset_work(struct work_struct *work)
 {
 	struct nvme_dev *dev =
 		container_of(work, struct nvme_dev, ctrl.reset_work);
+	enum nvme_ctrl_state state = nvme_ctrl_state(&dev->ctrl);
 	bool was_suspend = !!(dev->ctrl.ctrl_config & NVME_CC_SHN_NORMAL);
 	int result;
 
-	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_RESETTING) {
+	if (state == NVME_CTRL_DEAD)
+		goto out_dead;
+	if (state != NVME_CTRL_RESETTING) {
 		dev_warn(dev->ctrl.device, "ctrl state %d is not RESETTING\n",
-			 dev->ctrl.state);
+			 state);
 		result = -ENODEV;
 		goto out;
 	}
@@ -3753,6 +3756,7 @@ static void nvme_reset_work(struct work_struct *work)
 	dev_warn(dev->ctrl.device, "Disabling device after reset failure: %d\n",
 		 result);
 	nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
+ out_dead:
 	nvme_dev_disable(dev, true);
 	nvme_sync_queues(&dev->ctrl);
 	nvme_mark_namespaces_dead(&dev->ctrl);
@@ -4350,8 +4354,13 @@ static pci_ers_result_t nvme_error_detected(struct pci_dev *pdev,
 		nvme_dev_disable(dev, false);
 		return PCI_ERS_RESULT_NEED_RESET;
 	case pci_channel_io_perm_failure:
+		if (!pci_channel_offline(pdev))
+			return PCI_ERS_RESULT_DISCONNECT;
 		dev_warn(dev->ctrl.device,
 			"failure state error detected, request disconnect\n");
+		nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
+		if (nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DEAD))
+			queue_work(nvme_reset_wq, &dev->ctrl.reset_work);
 		return PCI_ERS_RESULT_DISCONNECT;
 	}
 	return PCI_ERS_RESULT_NEED_RESET;
-- 
2.39.5



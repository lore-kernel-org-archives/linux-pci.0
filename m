Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455225;
	b=oYOICHoUlDV0O9xmgsOGU8SRrEoQsG0v5i3hgP47WHyDTxk/79OV+Ta0Dn0wL8wcbhCj
	 GTZoLSuUT4+0iszE+WsWqhg2RpB4Wc9jL4ZavJZDWIwmsUhJ98LZNtk0DulqkDOPQ97Cg
	 UJ1KhECTthc/ml0Np0djR51G+SLtLWEi5Nhjo0Bno3b+EyCTpYmPQO0j3EXlyxfJ/uqP/
	 zkq7IdsACwjpWKQU33Dm2DOJdTfWqws/Rfl8nOsAGjjLgMjbJzsZX+IaQX4eAbjGGQK+G
	 mQMBHrVyHTzo61jFos0RWQwz6Z2iD0ZoRfKeSLIOXc2tVE0Pw8CTery366TuBIPTpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
	b=xDBJML5NEJngku0jAnrFHqc7eAcJKt8JSXqVQgo+H9fxSDVp2h0VgXTFCWHuvvpGbRgh
	 4rHTdn32lkowPohniqx9PrcuHU4R3/yDZznOkd4+GoFA9J/DbuT1NXd8oM8aoXryrFpQL
	 IdYmj6DO6yqqKXtkYRQ7A6ax/JtirVDJwzWCMJPNRlpBsW3eFK2yv8tpF6YJtC1YSKV9x
	 MePVJzW3JJwg0ruJKbr2dxwHvvgK7alFD63SQgl2+gacpoOmoEzA4hSxqStbHwRP7QwA9
	 nv9B4xCUXQon4LKcjddao8oh93bc8/NndV0uRGGQ7+bSCTHvalrmdHB0gMNgnQuafCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O45EPq68;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBDE606A682
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 10:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBDE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O45EPq68
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so12398812eec.0
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 02:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798455223; x=1799060023; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=O45EPq68+v6CGWsizM7bvlUaH8+qOTyFvD/5P6AWg83XVW9aNPqHXOOHbAT4Pfz2Cp
         hwo7OBoubYxq+2IEKTNgmM588QogaT406NUsRfRsdMhXWO2nmsUVRs5fNDIP+L53CyFw
         kVd7f+2BkpxvKgYhN0z9Y78ZEJlwojoBTaSSg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455223; x=1799060023;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WnpKtDi/9ox4u/oqrxPrnaH8+pd4b88ZMavHHR22j44=;
        b=NdeV/dQZcGcLY+UWtg5U56RUCYBvet3HqZD0E6mLfRMQDZsQgS4qv5cW5MJunjrtG+
         UbR9WPXxZd+VNvcEc/zHHa795ZXGVFBAZ03Y5aTG16x5c1PeM5MgD7QcouBhbQKrxdTy
         I/85fn/CXbZztdoTe+da/n080CxAH1uJN01kJnNPVcdBmzc40ZGthf4VOFStS414X4C6
         dBhjqZwjwbdZMoVq4yUwh1+UzkJKrYZp+7UE88kY0QOpwRlrzu65iehTLwbrskcq+38z
         9BshhdVW2QZZxGIN5m+bE5uSFXvnhnDCDP2Ul2j1P5rJlCmKm6SdKF9ZJ070gifkc5Nx
         b2cA==
X-Forwarded-Encrypted: i=1; AL+hErHiutVjajKwfQbUpmCacHCPhBSHRStaFKsEZAH1XbMGl+JrgKkEvkg+Vz//8ynCrzYUqhsl15YOH0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAthxKzNML5IdAz0GghtgtrFkKmmt10+DV6LH+V6RS5SCqVPfO
	zOVs16oxic8i4n5+D+Fi/eH/PzN0nJDOGVYGzVEsw2ckoNZ+BHOM15wAY65IEnhh+Q==
X-Gm-Gg: AZFdTZeGMt+qUmyvfJRkflfbDP5BazfNcGgCS9wDwjId23YoztSIqp1Fwz8cN5zdcZZ
	31MNhZKrPa2hmX2SS54j2ny9o7cANvX2ZyMxMHqF5z3UC/6Gvf7vHjDDbtwUPQFsetnheKAw7cC
	rHKSKTZ3O4IzKcnKWqG3SOlboo28lIAUtuchQ0Yjtx3roo/Z+vP/YW/bEuTEzo3yZyfjA2UE4sZ
	fDT2MCABa9wlPH8DoKQWJ8joCnXEUV3bXEiUQvqBh0GXY6L77usmHF7YlLe5SjYVjkT7INF8mLY
	91QLoaM253PJF6J6GentERz4x+gnKJkqaMuJLJ/84mBe20ce8iHrPdRr29oB8yBV0HHNSo+Fd9z
	mdpvABXkB1qPx0GFjeDfq6EWdClS7eU7Y6/ITfnTTtDNRjPpIUU7FlA12VWlhKtglu02woejCeE
	S0iikYSsUKMdOHWBHbzP770fahubkMhLPPScm5yD0GLB7jbrBVLnreBpLNfisMPeVUSBPKWnwsI
	jizXghENORxKH9LEU7UzLknfFIGp+S3v/GBU9ZdAOiLXg/g3kdmnd8T73xBOWoas8N03hQhtsW/
	cP7dSvKzFLfgJ+jF6eVVpeoq/YnYXCpyaCEWZ+o7OcmapkH0TFrYGfEYTQed0OnPi9t5BKlRxxi
	r2Z6/l99gwmdV8M2XRenpHILzJKtDXGkuyow2W7kd
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr30031008eec.5.1798455223347;
        Mon, 28 Dec 2026 02:53:43 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm21674342eec.17.2026.12.28.02.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:53:42 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Subject: [PATCH 0/2] PCI: mediatek-gen3: Fix IRQ lock safety and enable
 wakeup
Date: Mon, 28 Dec 2026 18:53:17 +0800
Message-Id: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJ0/MmsC/yXNyw6CMBBG4Vchs3YSKAYvr2JYlPYXx8badOolI
 by7VZff5pyFFFmgdGwWyniKyj1WdJuG3MXGGSy+mkxrhs6YPU9bvpXAyQl4RuxZgyRWFH7ZAMa
 h7a0dYL3fUY2kjLO8f4PT+Lc+pitc+VZpXT+aQsP4ggAAAA==
X-Change-ID: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Jianjun Wang <jianjun.wang@mediatek.com>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

This series enables PCIe wakeup on MediaTek Gen3 controllers and fixes
an IRQ locking bug exposed by it.

Patch 1 switches mtk_pcie_irq_save() and mtk_pcie_irq_restore() to
raw_spin_lock_irqsave() to fix a potential deadlock when holding
pcie->irq_lock with local CPU interrupts enabled.

Patch 2 sets IRQCHIP_SKIP_SET_WAKE on the MSI and INTx irqchips so
enable_irq_wake() succeeds instead of returning -ENXIO.

---
Fei Shao (2):
      PCI: mediatek-gen3: Use raw_spin_lock_irqsave() in IRQ save/restore
      PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake system

 drivers/pci/controller/pcie-mediatek-gen3.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-b4-mtk-pcie-gen3-skip-set-wake-e903aa6eadd7


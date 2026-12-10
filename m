Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946099;
	b=txoVGLNcnDRVXQgjDuK40jFbmJU0EZrKr2ka5Yr5dlxODXrdcBB6Bu2s9Xb0/tuvGqMX
	 ujVTNcZonWHeTcXm3G0X4i8wg49Dy5Fv/xSPHW702q+mm6Bk/T3iN9AbT5QQb3rhLAQN6
	 wmS/2fTKqecDw3jhT2uxuzaldBOf5p254ZHN5qEMTVW6MzxpLOsCP8Cp70qv8s02VrjVT
	 /09Yy9LBDmFMezaQ0dpeRPNyMM2ux7ciCg0LB7JKlmWuirwlJuEeK2/6rYy3uZ2krFWSC
	 qbVfxS58FdEnwOiHwem+eZ7phclrC2kYRKav/E14wby/x2XD1P7AfROdNaT8b4FU7OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rviuJr81fB8YrDEIdDAHXadlnbeOZZaoQuc2wqegeP0=;
	b=2QbSdRV/m7qK8uwEGSFFyHZEDH8Jc4Xk/nw0aufHTAxeITNyM7iV3+tu2AzOF0rfdNft
	 z7ct4kVkTdxZTpXnNrHslbIXvINjGRhBihRmAjtqlhymSepasxr7lUIyaxBQ7RNsdZw0i
	 hAuv94RfVZa/+tzDvj38zA4Ty+Gv/N90lDplMBsAAZ7URxsOSq+K9hUqlb20A9nN65GlW
	 GuV19hDXShbSmDHKAwis6mvND+KkBSFBZ8WlFOyTHVek3vUTD8vaHJlBY6s0qT1q+IUOL
	 yaNRlHcwWfOsjn/Tb5gjiWFMnU5vKFjJJiM4VS/7+PnWh73wTO8Wcsqn81a1AQcOzXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdgigiWc;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D12606A6A7
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 23:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D12606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MdgigiWc
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so409623eec.1
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 15:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946098; x=1797550898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rviuJr81fB8YrDEIdDAHXadlnbeOZZaoQuc2wqegeP0=;
        b=MdgigiWcpqNjVxd0fwGjwYccNw2HmePJcvB0uNan1mrKhxg4OsmuYGRM+ufJVGYc2q
         SXPp4KU6y1S1BdHdDj/OhbuDYCsI4rn+d1vto1UB6nEqzJsBuu6kklNvRbcLBNLVCWlX
         s7P6VJ7ep886iu63s319T7lNJJHRYglUeSrg2Az95tAQtSBFsRAX8Z0w2E6PamgP50ub
         35zWOOfpvp8DkDKPIXOwTehRExZD5FOX5SsH9oMT4dw1/hUyYgZLPNySPALGi3JNLbQk
         /4ngiABmcVnhytFR9GophSSkMQq2b4KTmESYjxOfK7xB/gn5hQzKO9qfdga0mzELnKLb
         uiCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946098; x=1797550898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rviuJr81fB8YrDEIdDAHXadlnbeOZZaoQuc2wqegeP0=;
        b=HnAxmKWhpcTFrJOG4usPFLHxnZU+l998OCeXfAd9bcnqoGBs0QEKZfih8wjGY88bL5
         V5C8eEcayXQHRbzXKZn3OHSptr5qSYkqoL8nTDtNjtC6D1TYhzXFhf5OyQPsMRPUTEnz
         CciaeZrW4W+/SNwL5u2cxar/Gjscc0eS9GaYvFKni4s15l7FPwmj3uGPUqKQDPRXD0mk
         bx/yOAwI7kpHy+8H+MV9G9lkj7PsBtGOzyPS4LFSBayLvPP1H1o9muu8lzK0XYNcaXfe
         2atOoyR9u+Sc+yOUOmat0aPnuyknl+StaAlGIzkwr89ytHhmHDp2RwVaN1D4DvKEqHAC
         F0sQ==
X-Forwarded-Encrypted: i=1; AL+hErE1TiuRFSxlUnBbfBb/v29pKeFDV5Umi07z2SrbTQ0cO6byjphotGEQ7Zup/qztrqi1DAllJGmpJp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXpmQBkJn6i19khEqBNULdLoLhWvv89w60bWOK1bf7bLnqkZSN
	TXQSDECNSfynRwY+nPqLqGdw6axFzy3EZJpJDbplmHFxGkRnjJFa6Y0Y
X-Gm-Gg: AZFdTZcHt2Z9e3FDKhSGKCDQB5KgvWL2y7HrS9syHY4NAD6zRnWI1kEeIOm2Bz2JlKT
	jT00YyQ6z28MaDit52hyy0nh47GrOfR4/JtB3H3sYwPiO832pS3i2gaEa1OLWGSN/pOL06QhVQw
	Wz7QZOhYpYwvvX5h9qlVUVXLgRue3IayLpizZDnBfYfsqSD1DdWmxZy2kwX15VkjC1KLh7kuNfV
	MZPZoKQgJdGaMrjfNbXcMvki5YCXldi3BrFl5P2k4ND2AIjKMYXGBFOqY5lPTGh8Z53TTUdyAmU
	YBIIH51DaLNTC6oxOQinPdY9nMNtCeKvdzsAwWa509v/wx9seXt55RTOUpirooxvo58vJ2o/tWJ
	075HA/cWeZq77/cUJv0EJpPk5Ll47+nKraS0Yc7fIz65HZDk5pnF3mYzxKXogOQSzjMrDEmUtrm
	K6I+xR/cCi1AVa9XS/3EOdBGpt9ywNYiC6woSHB/vOs+6/uXXaYnj55UoiHjTIomdaAKaHmuWBx
	izrDNqHGLdNwJ8otj0pZsooKJJIvvvjt5R22kX1cHJx+iXSLf9ldVfQQYZIaWm2N8MarzESOdxJ
	8vguLxRZlPEbrTYVJdvtRxBTR/l3HqA2K2LlH8UWAnyZVaIyupbxxfpFhUyn3LzpBrDYuLuuDoJ
	5XCr9w+VjjHAN8edWahIbnn9c2L604OLNreNBy6vIgSF4XIfrlxnVvMowy2awy8QbOCPwuyBuWW
	v2Qt/GvuP39ln9PHrNOaYad2RZDy0/mvLzV8ET3Q==
X-Received: by 2002:a05:7300:72c2:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389e3641c2dmr822885eec.22.1796946098180;
        Thu, 10 Dec 2026 15:41:38 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4ba6sm1014192eec.23.2026.12.10.15.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:37 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 1/3] PCI: Save Root Port state before resetting it with reset_root_port()
Date: Thu, 10 Dec 2026 15:41:20 -0800
Message-ID: <20261210234128.373447-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234128.373447-1-rosenp@gmail.com>
References: <20261210234128.373447-1-rosenp@gmail.com>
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

pcibios_reset_secondary_bus() restores the Root Port's config space after
host->reset_root_port(), but doesn't save it first, so it restores
whatever was saved last. For a Root Port that is the state saved when
portdrv probed it, before a device below it was enabled, which turns
memory decoding and bus mastering of the port off again: a function
reset of the device through its parent bus (e.g. pci_reset_function()
on a device whose only reset method is "bus") leaves the device
unreachable.

Save the Root Port's state right before resetting it.

Fixes: 3fc686d550f6 ("PCI/ERR: Add support for resetting the Root Ports in a platform-specific way")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e2607cc84ff1..50e8e248058a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5100,6 +5100,12 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
 	int ret;
 
 	if (pci_is_root_bus(dev->bus) && host->reset_root_port) {
+		/*
+		 * The state saved when the port was enumerated or probed may
+		 * predate changes made since, e.g. memory decoding enabled
+		 * once a device below the port was enabled.
+		 */
+		pci_save_state(dev);
 		ret = host->reset_root_port(host, dev);
 		if (ret)
 			pci_err(dev, "Failed to reset Root Port: %d\n", ret);
-- 
2.56.1


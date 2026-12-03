Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796271646;
	b=1Y9OK8k9+gxfRmcFhJ49QlqjUTguDPybKuUNC0BYyuGmj1mDDfKf7UYEjvYinTlptswc
	 QAtMfY7F4ocDYj+ruRnvNCzdjY8puo/TIH1SbTV/O7y49EjJhD7PNodWWA3yU4dRPWTlR
	 iTiP0RthBfAWmsvtI4B593Ndh8Nn2c0LkVsnCIgqn/DEePK3kVIz1G60Jp3PLOkKLGN8F
	 DfzqV/2XuUGGAs6QWxUAndtgUemSaVdq8gEjbtrojJE2Lv2QfFdjYgePnX4F2qgjBpTUs
	 XQE2rppOtMLUu9ZBJkLZV/EHBmdIe97j/HFfBkeop7XsmkH7V2GMcedB6z21fvUFpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271646;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dUW+2KCxGyYmQwUhmqVLiuizi3Ni1yAt5PduO1ivBss=;
	b=GmEv6sP2AEy8/tXXeahjNQU6uxuYFMxV2MkCqz8tMCYSNtcQsbjOgoaXA2zsMg/0Lzux
	 1GjcHGVUTPz+BMgbLLL50O60MfusQqVqCGjydYktnMtZFGqDIy/l0CBYK1DOjTysQLoyw
	 JiyLSsmXZ8w3M8HGzdFXS/+OSFSQ/dzSGnpCWuDyVln78vmlQjWYR/R3aLgbCVQ6spGj4
	 pLD0bQ6CzXA9AlBGiOHsxzgEG9DR6/+m5V5Pxto9BO06n1p/gwcHDzlql/Ag8wxosF+y0
	 KDRR+FckT3J8q9DDiu07NYELQjvT+uW/1PbufnHrceLLqlRRbMTuoCCr/Ydeusa9OAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="t9K/QZXC";
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D8B606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 04:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=t9K/QZXC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796271641; bh=dUW+2KCxGyYmQwUhmqVLiuizi3Ni1yAt5PduO1ivBss=;
	h=From:To:Cc:Subject:Date;
	b=t9K/QZXCQ16XtFJtO8/hKWzO3JdYETuSgkJJyqkKRlf3Ckt9MQfSYzeNUfjiSGc4q
	 Gc+O7mfcu+fltpaBOeJFignwQsAHIalC/XmPRHPMU90afkqQC7rIPRM2q3reP/vOfv
	 d3t6TbLKOto+fOvKUPXZQdSZRHlkGwZK8F/k6iT8=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 526B5ABA; Thu, 03 Dec 2026 12:20:38 +0800
X-QQ-mid: xmsmtpt1796271638t0gxyeedf
Message-ID: <tencent_516AA3AC2858D46B6E2B25A966A39463BB09@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+BGwUHF7WMiGBwuBM90Pm1bQbid9PjM3FAeFZ7xkCNC1qrG95Js
	 Y0mFiP9HuGIIlG1A7LXlWYbO1XBqUWiDoIZjTrTa676PUDCUenxIIGbJ3wtaq9KaNNnIp6JWdMtx
	 3v15VqhUYE+MPcQzCmrHkRFxKvJ8TBtmVSL1NWokLk0rxdRH12dRHWut9MM0Yamikr9kog2Df8yd
	 RNYKXlAoLeoeWABdU827bVPpqMqIxXZ2oXwTVDlDU36M/O8fAJsm6I5sUM+vMWxaw6wP/u/gOooa
	 dYVihJ6Bre70ENjowm9iJlDxKtaUdNi1EzHBACmXE/uzdW1YMZAuVkv3y/K8SZpzkqzs3mCychZ3
	 ALCrgPr2lE6M69E3WNlwMMWxILJDlnFfsBZh9jUvtSr6FwUxZTOvlMKwnC91JFu68ZAzRYkzHSu0
	 Y2ePbcisV9URb0vihWug9J9NylqHBVL1l1QVt4x9ma505qm8xTs0dtqtlk8S+yElgAY7m7Y/QXPN
	 dF3vH0o4vMZ8KFunf5WyBqrhnn7EQB091/M5RKq3CpWjhHBbZb8K640H/Wd9CbseCcdNOVOVu8tT
	 hncTm8sRgv4eazHbGQvbUPg8n6JODUw4tTqieeTHDKzTrxU+h8WbpJMcgHo1qjTWjanZfzGXloid
	 O/1jXmEwmLVHR0RzOkP/yDsqvezhmhdZpcNMSMGmUQ+Hip28uP4GT73dnxsvhD8j9+OxVRRJFvrs
	 hLA3mrDcvAbymSR1zzGj6FF4vSOYVS+Gl0Tuv2o5DNpZZA+Qgo74ioxeSOCkMs4Vz3kpZ4A3Gy8w
	 5Rsw4PPhfFamk7oOQVCNNJrRWx9mLpNr9vD8f1/a/0E5HKUw6khIotoxPhoXqFEubWhor1e+6iHR
	 d0FGryXen4jrkQVry2xN3HZSfgjlP8smRMDCAoujZppkOPxvuEnB91b+CItjwWM2p9j+pOu0a2Zf
	 FpzOnBN1J+NSRKZc6QxKIDD0KIQE3zgce5NzmK3qCjCLT6pCTmJXwcfrcwB0P0uGnByBAX19nWkB
	 Jon+0QXFQcdFUYOZQP6ywzhBK4idXJoPA77EQvMXNHyxlVWBFniS3DGId3OkPeVI3BWUBj0w==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Yuwei Chen <2522445001@qq.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI: apple: Fix device node leak in apple_msi_init()
Date: Thu,  3 Dec 2026 12:20:37 +0800
X-OQ-MSGID: <20261203042037.850-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

apple_msi_init() takes a reference on the parent interrupt controller
node with of_parse_phandle_with_args().  of_phandle_args_to_fwspec()
only copies the node pointer into pcie->fwspec, it does not take
another reference, and nothing in the driver drops the one returned by
the parse.  That reference is also still held on the error return that
follows the "msi-ranges" parse.

Drop it once the fwspec has been filled, and on that earlier error
return.

Fixes: 476c41ed4597 ("PCI: apple: Implement MSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 drivers/pci/controller/pcie-apple.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-apple.c b/drivers/pci/controller/pcie-apple.c
index dfd0e345bc56..9a6d2e1e8eb4 100644
--- a/drivers/pci/controller/pcie-apple.c
+++ b/drivers/pci/controller/pcie-apple.c
@@ -697,11 +697,14 @@ static int apple_msi_init(struct apple_pcie *pcie)
 
 	ret = of_property_read_u32_index(to_of_node(fwnode), "msi-ranges",
 					 args.args_count + 1, &pcie->nvecs);
-	if (ret)
+	if (ret) {
+		of_node_put(args.np);
 		return ret;
+	}
 
 	of_phandle_args_to_fwspec(args.np, args.args, args.args_count,
 				  &pcie->fwspec);
+	of_node_put(args.np);
 
 	pcie->bitmap = devm_bitmap_zalloc(pcie->dev, pcie->nvecs, GFP_KERNEL);
 	if (!pcie->bitmap)
base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
-- 
2.55.0.windows.3


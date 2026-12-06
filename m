Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550052;
	b=1vaxwu4vzg7qcKRnsOkvDha96HTP0UvC5VyD3K3QhixhQ+NyBPEjG+q5buoMiEEfjoUV
	 MCAZJlR0mNTWekVnM1QhUKyHVgCvK+xckESiO61F7Zhza9KO04E+YbVUcGYwoIXfAu2E9
	 OAKUArIYXRzJOjCRbahbw5ujwJeDr2OFGMI5IlgQ9tQ5EUv9xOutOOVgpsK+9fEZsnDeT
	 RFIq15QVq56aD+OhxbqcX9R7f5bndXcyyt/ZALpffiyOHNQkJRvwniCivifFDXTlosD2z
	 wbeOVO//Pc1aG61BBGmh6e0Rjplqp96oANC8DkrkN57uS3TwRKgtjh2aCoVDRXmvjMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z5D3l0Urz2AjEwmJg1tCsLQ3Z5IVGLLsTy+tDNQ4t6g=;
	b=dfU7eQ+GOEXM0VayRmF/Gwb1MYXN0Ml1eiOamMyt2hy0zEHMXppo0AldIWhx77gPmxBh
	 bD2ekJ5kVZzotkALZcFxggUqFt36IMN7yock+7xVo9Ys2iqpxvJvRMMfDI4wG/hu+bk07
	 xOgm4F6+BuWYfaL8REjVCN8aZZXMAwcwgTpzE+8I5AZJUUmBz6f8gawmVRSkGUPCzA3pL
	 jgOlaJI1M7cU/UU0VI0KtJDG/v/7CV8nfK3MHSfm5NAwA1ucHo8JY+4eShys/he2Vsxeo
	 iQF02Zon5RKjQ8Vx4/5G2V9FsoFcDGP/qcobDV/f26bBX3iTkGbpTOTgMriYkyfHP8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHJZuvdE;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9CD606A31F
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 09:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHJZuvdE
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1542857a91.1
        for <linux-pci@vger.kernel.org>; Sun, 06 Dec 2026 01:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796550051; x=1797154851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5D3l0Urz2AjEwmJg1tCsLQ3Z5IVGLLsTy+tDNQ4t6g=;
        b=eHJZuvdEi1BpRvlEhbCpqa07rOUquyWr0rZ93T8KWBV3uc+cxArs1Q+rsm7Q8xH54k
         7vcjbnAvZiMI/fcantqC4i9436ZplL3SiVRu8v3sgvN3d2VFUfEIle/fUU0+n9wM4Bdt
         as1ltWj8lMW42KpOKJ6W852r5LNL2CNbTv1hC48huRndHA9/DafFvDrj7FDXN6Bo6v2I
         HVPkvsKlDKHnqOFsmIhqatTTTZG9qYMOcqKUlE+SqBpqcdGaqVogO9DNUjrIbREKnvFv
         bqF0qcv2VbkTPV3uJnQH/Dh84oI4DwdNqwnLdpcOQReBRPnj/tIrDmdhilA6i/TwFVdE
         rqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796550051; x=1797154851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5D3l0Urz2AjEwmJg1tCsLQ3Z5IVGLLsTy+tDNQ4t6g=;
        b=B1hvl5W4ci7S2tKk9wcY9VKPr9Um2NjgCGfkT/nWjJNTqZr+pJq2oNtfIrmoIDyY8d
         XtWFazMdj6sUqMCRRiaGXlctge6UQ5QLHXJNwRcZKgZ7wCMKtuYTi0uDstXzJ5u/5wyX
         IwyWEr2BpkfzsCEHXN4FkGECAccoN3uaOgal+Js0fJy75uQWsI4Up8tMMT/XzyDy7rrP
         SZHYrt/1CybJG1EKQ7symroely+p+xpzjzu9aBMdYu4e8HnVBqS7LvUNBysO8V5yNioD
         SC772/HtbbdWMS6mSPjngNXZmNutvzYPgvqvsRbDL4FFX9PUwwy2MXBA5siTqeGiPkzO
         16hA==
X-Forwarded-Encrypted: i=1; AL+hErEqPThA6WpEDZvprUl6g5UgjJ1enWpfpjkD7dWxjHs7s8Dpqo5SKXa68XbqIogTmcz8/cLV4mokSss=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKeEZqiPihOtdOz19QtfAFAJotQ6mR+JG0eZwJMjwI7f0HTbtO
	dwmOvQkWUiXsdxZ45rGiexgJjIKluGW25uzXKmseFgfoY5iRGerJtdFN
X-Gm-Gg: AZFdTZe1xzlocO+xfoiQL3qg5aEclZQddURPGpXmXYSIn9tkl5DT/Qcbd4Qp+5tKkmv
	wvEeHEQe+MZwq1xkY18Gu9ghZACWVsstrTbuj/DIJxRS0qw6BggBJCXM9a4ssBpiTXHlT5rQxPB
	FUg26DAIHAndKNcAHyXLRHxgK4SUbBIw8T50G3tTKOdTJGkdXStlUwl9By1/1vYv2kpNeif/SWX
	FHi4rqMpBJOXnxQnMXVrf945/qBOoE8XDmc0YtM5Zry82KccZRou5CSFQFR2q34xEZneio/KafE
	wXyhWxwg0qO2rqOAKxlM+zWiXf9Xpp9ExKWoZ3wroCih85zpMcdM9UIBakRgURo7Jqv71ke1+Xz
	9qzpLskr1d1l+3VBpNbwyrnbH/NxDKKBO46aDjUlUNFw9R9h0V91hi2zErcefeVm9srS3RvXaFr
	5jq/ypTXQnvz69tDwDD6SPHdo3tyK5I8a21I3DoMDWJCNZxG2ia4ZnIf9bkAT2lHtRKZO2Q7Q7k
	xUqlsmpDPmMsdTUiY1Qw5dNYlTGWbPFFimuw11rn4YZA+yDl2ioCu+VZA9ZYweeJ+UZASK6mOOv
	dfGZ61yS4neetkxlX1wDNIY3GrAjp61vgFI7vmlJNZtbx4DGo4o3PHt4q3/xSWqQKSZ0PoqlFRt
	aAZ3SgdArblUaRPyXfBagKMVLczwEMo45wiaeVN3OT7w6tf3efGRyePcPNEvkuGqwf6BYMnRC4g
	LNOA==
X-Received: by 2002:a17:90b:2d4c:b0:3b5:a68:297c with SMTP id 98e67ed59e1d1-3b5e06a6c0bmr6674166a91.66.1796550051287;
        Sun, 06 Dec 2026 01:40:51 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm18102513a91.3.2026.12.06.01.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:40:49 -0800 (PST)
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
Subject: [PATCH v2 1/3] PCI: Save Root Port state before resetting it with reset_root_port()
Date: Sun,  6 Dec 2026 01:40:31 -0800
Message-ID: <20261206094043.971494-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206094043.971494-1-rosenp@gmail.com>
References: <20261206094043.971494-1-rosenp@gmail.com>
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

Save the Root Port's state right before resetting it. If a reset fails,
don't save again on the next attempt: the port may be left with reset
defaults (e.g. cleared bridge windows) that a successful retry would then
restore, or with its clocks off, where reading its config space can abort.
Keep the state saved before the failed reset instead.

Fixes: 3fc686d550f6 ("PCI/ERR: Add support for resetting the Root Ports in a platform-specific way")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pci.c | 16 ++++++++++++++--
 drivers/pci/pci.h |  1 +
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e2607cc84ff1..66ed89142a65 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5100,11 +5100,23 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
 	int ret;
 
 	if (pci_is_root_bus(dev->bus) && host->reset_root_port) {
+		/*
+		 * The state saved when the port was enumerated or probed may
+		 * predate changes made since, e.g. memory decoding enabled
+		 * once a device below the port was enabled.  After a failed
+		 * reset, keep the state saved before it instead: the port may
+		 * be left with reset defaults or with its clocks off.
+		 */
+		if (!test_bit(PCI_ROOT_PORT_RESET_FAILED, &dev->priv_flags))
+			pci_save_state(dev);
 		ret = host->reset_root_port(host, dev);
-		if (ret)
+		if (ret) {
+			set_bit(PCI_ROOT_PORT_RESET_FAILED, &dev->priv_flags);
 			pci_err(dev, "Failed to reset Root Port: %d\n", ret);
-		else
+		} else {
+			clear_bit(PCI_ROOT_PORT_RESET_FAILED, &dev->priv_flags);
 			pci_restore_state(dev);
+		}
 
 		return;
 	}
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 202c52c0a83b..972ca609458b 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -825,6 +825,7 @@ static inline int pci_dev_set_disconnected(struct pci_dev *dev, void *unused)
 #define PCI_LINK_CHANGING 5
 #define PCI_LINK_LBMS_SEEN	6
 #define PCI_DEV_ALLOW_BINDING 7
+#define PCI_ROOT_PORT_RESET_FAILED 8
 
 static inline void pci_dev_assign_added(struct pci_dev *dev)
 {
-- 
2.56.1


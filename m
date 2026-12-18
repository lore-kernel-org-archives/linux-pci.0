Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578951;
	b=OzowQh7hssKVkjzJQvUx5jKRmjW4e78wVtD1JXbN6cLLjNaLpCxIry724Jeimqadx571
	 HxnhT1nu5kRag3uXIk7Ijs0wIPQNKrKA6Zmoqo/XsH/dPLAKutMy7eYXE3+vnCx6uyEal
	 6E6ydCEMUbBdypLqntoYRBj9Li3BgYud/kuWGFNO75pIF9Lj72j1Mkas/k4gaW49w+LSn
	 MbjH143660BTF4IeGrTaOQDWC8kbw7/s7b1KRL//LDXfR8j1FGDlnrduQdM7juHmhBWv3
	 +JiTrzPbu4kKCwFhhaNt++zNWviJVrk0Po+ofvGjIU6g3XGSVYJ4cN2I+S7JbS+UPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fVwstlX4TqV4t08aM7huvenxx2mf4JH8qCSkGi+4og0=;
	b=mXnTyR56sHLDfaBAn7wDRLzx/OHD2jockGqbSjFohnMmnmdHsCkhpfCrnZoJS+D25Ez+
	 cspmAcgs6hqDhF0BI0VQH9FKB1PuIqWkywFw59cDGc59sU3crOMr+veaefROnmIq5CQ33
	 VlFjhOCQIPfJD4QQFxdhjYHSu5YoKIEX88wCN0/MhVsherGMXgbLbpLuAh4Y+iP0CapUO
	 IP2OiXanxPJMANBV0PeSqI6w6x2V6FUsjmxazeyuUosAEN3OyYmOMEMpMXQ9Tre9K4fvp
	 FhDispRNk7PBVnWQiV1S6byn4VVmU/q+z4WW1aaRjXM3fthhv4C8iOiY5jq5yynPZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i3QYmTVP;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF39606A6B9
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF39606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i3QYmTVP
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so2016472a12.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578950; x=1798183750; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVwstlX4TqV4t08aM7huvenxx2mf4JH8qCSkGi+4og0=;
        b=i3QYmTVPcxMGIjc2qMr7YSh0K/3UO9l4BC+SCIh3h+8mvOQLnSPWGilhzVZLvtgqAk
         yH1A5AVZwBYmCDQ84wxdRbQhsHv1lJQWpJX8ChtfA0EqTDN3w+yMPH67FBkVEucyU65m
         k7+53pdIkVpIQXioBLMvBJCxamqGr3RG/iOa0jZie+abj6fxedtjJxXKjNmSgcxpjFNe
         XJ5PIwct4d87TjF5ok/ChfOeQ8OUQtP4N946tCxbi74mWHHuirJeDG4s4IOpsbBnufJt
         kJPpsIuSEB8dDQ49B+IXl2ZvlALIqk3auQYbbd9LqYEgjspsnYSm4IHFqBpuoIuFxzMZ
         3S4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578950; x=1798183750;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVwstlX4TqV4t08aM7huvenxx2mf4JH8qCSkGi+4og0=;
        b=NBTKm2ntKwu3HZZleid7XMPv//kQiBFZJcym1dWfhnF3uEFdZbrN6HBkzDxzfSv2lt
         zh1kCbn7W2xb1nTuGPWJ+AvZVYlUGSjDUe2nFcusvgeET/qtvcit2AUfoqJp6PExq5VJ
         FMwRV5RFrhaB+bmRegCJqYoIPgz3O9v70BTPeb8tqHB4SSE/LXI1/q8L+LC5kh6NC2Tq
         BmmqL0eOH/2VIK5cqUY/CTE53AqXr8ae+ItSUzk34ZU3yvp+IUYBfve+McYpO8KmKj3g
         y/WRAbcYW5Vdk8N5U59j0mmwV7zOnfCJX7ka7qjwQCNp20xmmmefJr+i3dPYuFvVhqnH
         t1DA==
X-Forwarded-Encrypted: i=1; AL+hErHNVy7Q6Cx7IoCS8O8egDW0Jr/Hy5sddqZ7mPldZ8PDRgDi+OtNaTLShfpTA7pB7K1vSORTroXke2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtYj4kOyTxmXSb6zEQaj2PDBt3zHfsZv5GA20ADhlmx/zvmJvr
	7/ITolBUhtzTneFab6IGKmBiVeWLKS+i8+TIDcdgWMJfQvwdoOo0JfycZRm3hCEaxNirVv6HOEZ
	kMWVhsYeH3/J3Ii1Yw7QOqw==
X-Received: from pgcle14-n1.prod.google.com ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:ed12:b0:41d:30b8:7261 with SMTP id adf61e73a8af0-429e9faba95mr5133675637.48.1797578950139;
 Thu, 17 Dec 2026 23:29:10 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:34 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-8-cchihchien@google.com>
Subject: [PATCH 7/9] PCI/IOV: Enable 10-Bit Tag support for PCIe VFs
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When "pci=pcie_tag_bits=10" is set, enable VF 10-Bit Tag Requester in the
same PCI_SRIOV_CTRL write as VFE/MSE (PCIe r7.0, sec 9.3.3.2) when the PF
is a PCIe Endpoint advertising PCI_SRIOV_CAP_VF_10BIT_TAG_REQ below a
10-Bit Tag Completer Root Port and a host bridge without no_ext_tags.

Re-read PCI_SRIOV_CTRL after writing when 10-bit Tags were requested so
iov->ctrl stays in sync with hardware (keeping pcie_req_tag_enabled() and
sriov_restore_state() accurate). Clear PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN
on err_pcibios and sriov_disable(). Per-VF tag widths are logged uniformly
by pci_configure_tags() during sriov_add_vfs().

Measured benefit on an ARM64 host with an Intel IPU E2000-class NIC VF
performing cross-Root-Port P2PDMA reads of accelerator memory: throughput
increased from 337.5 to 372.4 Gbps (+10.3%) with zero PCIe AER errors.

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-9-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 .../admin-guide/kernel-parameters.txt         | 13 ++++----
 drivers/pci/iov.c                             | 30 +++++++++++++++++--
 2 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 7b8b01510ef5..0120840e1266 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5186,12 +5186,13 @@ Kernel parameters
 		pcie_tag_bits=N	Tag size the kernel sets on PCIe
 				Requesters (8 or 10; default 8).  Explicitly
 				setting 8 clears 10-Bit Tag Requester Enable
-				on all devices, so peer-to-peer DMA works
-				between any pair of devices.  10 sets it on
-				Endpoints that support it, below a Root Port
-				that supports 10-Bit Tag Completer.  Without
-				this option, the kernel does not enable 10-Bit
-				Tags and leaves firmware settings as they are.
+				on all devices and VFs, so peer-to-peer DMA
+				works between any pair of devices.  10 sets it
+				on Endpoints and VFs that support it, below a
+				Root Port that supports 10-Bit Tag Completer.
+				Without this option, the kernel does not enable
+				10-Bit Tags and leaves firmware settings as
+				they are.
 		cbiosize=nn[KMG]	The fixed amount of bus space which is
 				reserved for the CardBus bridge's IO window.
 				The default value is 256 bytes.
diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
index 9185934a900f..2c506b55c8df 100644
--- a/drivers/pci/iov.c
+++ b/drivers/pci/iov.c
@@ -628,7 +628,9 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 	int nres;
 	u16 initial;
 	struct resource *res;
+	struct pci_host_bridge *host;
 	struct pci_dev *pdev;
+	struct pci_dev *rp;
 	struct pci_sriov *iov = dev->sriov;
 	int bars = 0;
 	int bus;
@@ -706,11 +708,33 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 
 	pci_iov_set_numvfs(dev, nr_virtfn);
 	iov->ctrl |= PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE;
+	iov->ctrl &= ~PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+
+	host = pci_find_host_bridge(dev->bus);
+	if (host && !host->no_ext_tags &&
+	    pcie_tag_bits == 10 &&
+	    pci_pcie_type(dev) == PCI_EXP_TYPE_ENDPOINT &&
+	    (iov->cap & PCI_SRIOV_CAP_VF_10BIT_TAG_REQ)) {
+		rp = pcie_find_root_port(dev);
+		if (rp && pcie_cmpl_tag_cap(rp) >= 10)
+			iov->ctrl |= PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+	}
+
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	msleep(100);
 	pci_cfg_access_unlock(dev);
 
+	if (iov->ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN) {
+		u16 ctrl;
+
+		if (pci_read_config_word(dev, iov->pos + PCI_SRIOV_CTRL,
+					 &ctrl) ||
+		    PCI_POSSIBLE_ERROR(ctrl) ||
+		    !(ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN))
+			iov->ctrl &= ~PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+	}
+
 	rc = sriov_add_vfs(dev, initial);
 	if (rc)
 		goto err_pcibios;
@@ -721,7 +745,8 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 	return 0;
 
 err_pcibios:
-	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE |
+		       PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN);
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	ssleep(1);
@@ -753,7 +778,8 @@ static void sriov_disable(struct pci_dev *dev)
 		return;
 
 	sriov_del_vfs(dev);
-	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE |
+		       PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN);
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	ssleep(1);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


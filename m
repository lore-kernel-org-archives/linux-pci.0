Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097489;
	b=Q2zFWlIp2+iyDRr+8rXHLsXdaPWEeDo/KVuY/1m7+MSKktbTiLc7fWhmnqcppBVpMgwz
	 ppjsz9hYlO5tKQ4dRnP25nJJU/BQRhypwSo1LGf6YnqqzA4SRCWTjrFXmzJUSEWB6kA20
	 l4JmWHdeTBWhltQaS8aLJTcNxZGfXufG/JcI96vfS/ge5s2ebWQHWjwGmL5nqfE48hhTI
	 U1PlPoDlOc5zpun0RV4aH5/VAII3idTXDh+iF0qMi+x++sQIgLPtvPn7xId6pQPthTcvN
	 vTalv01PR5GYMrUIbStJrLLPQ6mDSdRnsE+XLvgKcFfHJ2SEFOkrv/mmR1bqCM8gBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
	b=uGuYeUjqVvJBIJrFPjc7YrdBOhvuCAZLjVoDuigvErhuaDmxv4WNFB0/RPbbBJQKY0v3
	 LHn09klu0Rr7KqUGipIFf93IUHANu7d46f7JGzHldcLkO+735ncaWpVGjOl7J9M61hL4V
	 eF0QkQsG21s4NNh/JJ5KVE9AjFjfxTKPwXv9L5X/FpxyB08ub8UEXwULHFDLUmRI2f/Ft
	 f7GORRIfqGYYsy4nUuWZ/GC4I2dKOwsgITbRNaNkg13cOTXFyq9Xnib13CcLdHkEx8Vz1
	 2gQGBZoyEBCnogGimlTmIPJMC13SVRMxKg6RQmikgRGGgcNZgtzKEcyucmjVyu1xzOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PcOah2t1;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BFB606A339
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 07:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BFB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PcOah2t1
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f238eedbceso2246097b3a.2
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097488; x=1798702288; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
        b=PcOah2t15SNVEm2qGT3RVPt+Mpz2EbUYoJOZJzCoFd7g4L7lBZYhYnLFkqCeEwmO9l
         KILbktWZBHcs0mz1Iex0G7gQ0paHJA3bpXADCEMuDrdMPrMb38O5qTx/yDbC7LMvE7sB
         iTbQjBE80IRj4hFKztGTSm27HQtB32iIfUbCPHBenzrCSk2ZnM+Xnofg/vAc8xMZ14aF
         gLioab5abqzBlkjUR1YOI+uzXrto8yk4cr6/HqbdkhfgBBKfigsNAZ2J4jTjCO/uIkFS
         juXCwYYfFmlaYplt3UaHy72Lc8O9rzrXwxOYsHLSKFwdM21hWpVYW3APJFkSzn7P2AEk
         hoLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097488; x=1798702288;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
        b=YfDfKpj2JrcGBPkT0S+K1mA96pBc244fbpsDyDu+pB7SzrBltoQXcdfIUzFL3O8Bc7
         MUT8H4Bzjv29SFYvK4s2900x1DBRV/PPeD63iyhqkOEEnd5WoSNCvXKK3Ktvx5F+9FBa
         rhcYknFmMERqiMOk1raAZY4aSpqWMm0RITzISGKIcaaATrzO2AatwzHHUaZW7Hxco2IQ
         ZTpnl3D9D8mH5UbghSzOLzuHy6fcGIRJzJi1AFG6IwuJ3xomJFOwmA9ADSvlDnEZc+zI
         4N1UBmjXzvb3Py6K0YdhV3j1g/+p+wmcIj5aqBEKEydrsz+RyzETXwDOWRrvMDqA9dxv
         yEiQ==
X-Forwarded-Encrypted: i=1; AL+hErGTMvNBTPXO3xV9PeiPHkUOn6lpsZlzUN33LVLotR04ANrJCT3/mxmMUc2dgFlEkSD9V6PqQkhJyhg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6uRtyD9cHwRrSd8zjcz5zZPCylZmz5kko+72M/g7UzbPCpgZb
	UsyHPcROBfLbq4eVgUgfoUx0KffFGroeTEqfNT1/sJNT9UAp4lc1orhE0vvJiy7lFNhZgjDKqH9
	vmQjgoW5LGW7QKpkxxtWddA==
X-Received: from pgc4.prod.google.com ([2002:a05:6a02:2f84:b0:ce1:69f9:cfae])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr6470747a91.19.1798097487975;
 Wed, 23 Dec 2026 23:31:27 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:55 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-9-cchihchien@google.com>
Subject: [PATCH v2 8/9] PCI: Protect Device Control 2 Register with RMW locking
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

PCI_EXP_DEVCTL2 holds independent controls on a Root Port, including
PCI_EXP_DEVCTL2_LTR_EN and PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN, that can be
updated concurrently via read-modify-write accessors.  For example,
clearing PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN on a Root Port during hot-remove
below a Switch Downstream Port can race with pci_bridge_reconfigure_ltr()
setting PCI_EXP_DEVCTL2_LTR_EN on the same Root Port during a sibling
function reset (which does not hold pci_rescan_remove_lock).

Add PCI_EXP_DEVCTL2 to the locked cases in
pcie_capability_clear_and_set_word() so RMW updates to Device Control 2
are serialized under dev->pcie_cap_lock, matching commit 04af8a399fa4
("PCI: Protect Link Control 2 Register with RMW locking").

Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 Documentation/PCI/pciebus-howto.rst | 1 +
 include/linux/pci.h                 | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/PCI/pciebus-howto.rst b/Documentation/PCI/pciebus-howto.rst
index 9cc133ccdeec..a25fae05623f 100644
--- a/Documentation/PCI/pciebus-howto.rst
+++ b/Documentation/PCI/pciebus-howto.rst
@@ -219,6 +219,7 @@ RMW Capability accessors (pcie_capability_clear_and_set_word(),
 pcie_capability_set_word(), and pcie_capability_clear_word()) protect
 a selected set of PCI Express Capability Registers:
 
+* Device Control 2 Register
 * Link Control Register
 * Root Control Register
 * Link Control 2 Register
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 8b0c6d0d7efc..353221062493 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1413,6 +1413,7 @@ static inline int pcie_capability_clear_and_set_word(struct pci_dev *dev,
 						     u16 clear, u16 set)
 {
 	switch (pos) {
+	case PCI_EXP_DEVCTL2:
 	case PCI_EXP_LNKCTL:
 	case PCI_EXP_LNKCTL2:
 	case PCI_EXP_RTCTL:
-- 
2.98.0.rc2.307.g244b56dba8-goog


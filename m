Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639874;
	b=dpzh9I2JzDsHGQtKMInZfuxHikulUI6rDattaeOiMF6vYT4Lz/r+btfp6zCwcAgqpJ30
	 wzVMyKG5jks8F2UfaV5cQfaER5iGy8vwqGKOUps7czrUjgECJdGMbpZCrQd8of+L8uyeP
	 D/yryH6KGA+rqkOYNUu3k4INl0cJpjeHeI1hKxt3mEm73e6KjGMeSKk/eD17WIgE5aYZM
	 jg14jNzLAb3jQfQM5sFKgLg1zTLHbImoo1eeVtEMyQJOQwUy18k+Tyt8xK93NLLN2orRi
	 uIVWxER9RO0XIc+WJiGQIXY5cBEsx2ZxUcJRE5r3zqQRcJ+HXQrcBQJq3+fGYXdjkng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VRTYXMg0ycqZd6Wk3Wt6Y3/7H5XGDssj/etV3pr+ijQ=;
	b=aOOmNwSHDEIVR+4TZpCoW57LmMM8en886XUE2w3sRbbGoNSRuF75kOPWALp2CC3qynm9
	 13JluKN1bjR3Kl4P+3ZW/cq1RgqGj5bfYqN6IYy5Y76sl6sPYk9qM2/hIxWYWj258CP6F
	 WlethwJ069CVn1Ts7FEZikvgckLAHM79TzJYJlaXdxZ4iwGTco+me94u9Hy6+4q7BomMr
	 +CnRZQz7vEWLs2fE6INrLhwUZNeygpX5e75EFYERubWdGvKrI+lAkNRRVX+V6pnn6gwLo
	 2kKrG4G8lzQ9m4VZQ6KTfWYvnawNpdORTjJ9C74YtCRmMFH0PbNvbkthk4Wk5mrR2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLJAwPWv;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E13606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 14:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLJAwPWv
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3746084b3a.3
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639872; x=1799244672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRTYXMg0ycqZd6Wk3Wt6Y3/7H5XGDssj/etV3pr+ijQ=;
        b=rLJAwPWvZcTqrs3XI+cdcKBszfNw/Ze6qcWYOSCWZ5yDZICdg/qrjP6p+TuZsGa8Lo
         4HpszW6eLwc+FPRN3LDG9pAkj5gjskubDCka+dUjjK9kbFXjEZbItdLfYBrSpf/Kuu0e
         kQZOfm/PouWt0W8DTSP/jvseR9+aZdUXqJYtj7wIQ615/diU5DmMQcbB5FJMu3G8PDsS
         2CslHulImguZChKULRco5tTMU6Ynlo7WL445W19FeZjlMpsyTJFquByswFNBLkUHb+ie
         TpA2GgmM0418RtRQFLbYH5gBtVNhENjhKt2R76WrEvoTxhgF/8NSswJGrOALIwVgSCtN
         Ewtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639872; x=1799244672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRTYXMg0ycqZd6Wk3Wt6Y3/7H5XGDssj/etV3pr+ijQ=;
        b=Xd0h2ULCkISBXU8aLwWLq5TnGAZMK5tMW7rSPPZiMsUQbWemuVKzKuPGMCzzd4PEJR
         dt23IJ+qei2j+5XOV1vHvBqRcxADkFUYQisWzjj8LTKfH39qkVUxYFtNksLUS+TEBKG6
         JDy0uf8uI//dAdOGtmhKArhza/sU4ejwFUwsoFuT4758oKkcN445BbtNuAGrriMomDw4
         ye9GgW5LnZ+GUjsq+WlgnvQi742N1ZNK4lctt8qHCpXvcbnohfNZOV5yEPpAP33ReZEU
         bvG2Yd3CMet8fWG8sUA9ncxzyOr7RhbSK6IRx1KTLAQxlh30oxvF7HXc1SSboQ4rH3Sz
         NtzA==
X-Forwarded-Encrypted: i=1; AL+hErEc/0p5XxNo6Ea86cccuDo2i9oL2d5551o9dfmP0KK0veNoZJlgdr0OnLbIihKQt008zH4t6XQcdNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVBAwTVmPHqFc1R5okBd8I4cdymqDo7F6BdDqe7V4JLAxJz0bd
	D71fFwTvTKCiiUDhMH2jDB2JDqTJTMTSLUwrJU+umApX/bXqqY75gTK/
X-Gm-Gg: AZFdTZfLG/BLLmMgGo2kW/oCQmSy9hVXjJKo/YJAQRdiHqTrNT62c9j71WONsdoa36b
	wkztYlT9iT7Q3FmWypHxtmPSf93xmLsCSaXsmCyGEhc7xB3zMC7qTjsy/nH2E9CnDYJFHM+1g3R
	UrAXbwgEP/M7CkPCvVZMhmV8b/NI1i9xuFUEI6XhvHu+YDX2VAK7awnsK/d2BmG6VLU9BYwxBLp
	B+Phv5pj4/xHobmizTRO3vqKkI9mAhYFdnCun6WoPzMo11OakXJyYmaIXNmdKBmOX56D8h5Mx2F
	ZVn8Qn12P4CrkteqooQRyqZ2YyRNrqZJArFIG4I6XsMaZXlWlbPQX6PWtTSxZpzEwKzTZzI0zVh
	66/3uSiY/vh4ixmiVHUC9zsYDhlD8jyRC8ImRl+0eM///kJ8AFNICELhygNS9aA1kLhQqgDtADW
	OSTPGjmIK4fANCL1eIeOYhQExui9kJIUaISWdxNIsl+mcVuhLPMRs0x4IzfYHAFPxahpHt7oI0w
	pB8CiifPDCk7zBOK2nejcemJ+3e/K6IX0BOrUfIapzOzWBzUNfkNmP+a9BsTlkqoU0ZxckP7iCU
	MU+UHcn/mTc0KBrANKtpTFTmXa2U7rzu8xbtPlg2g3+GxkLrEuKaG7t4tQQKfGRa9vwyqOKmBQU
	M/QSN9Qv72eMWY+GLhUsJqnaKJRyuTYV/
X-Received: by 2002:a05:6a00:f87:b0:8f2:3cdd:b8a9 with SMTP id d2e1a72fcca58-8f274b9f4afmr18709746b3a.6.1798639872104;
        Wed, 30 Dec 2026 06:11:12 -0800 (PST)
Received: from localhost ([223.166.247.34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm23886048b3a.14.2026.12.30.06.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:11:11 -0800 (PST)
From: Liang Hao <haohlliang@gmail.com>
To: mani@kernel.org
Cc: kwilczynski@kernel.org,
	kishon@kernel.org,
	Frank.Li@kernel.org,
	bhelgaas@google.com,
	cassel@kernel.org,
	den@valinux.co.jp,
	kees+treewide@kernel.org,
	lpieralisi@kernel.org,
	dlemoal@kernel.org,
	linux-pci@vger.kernel.org,
	Liang Hao <haohlliang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: endpoint: test: Flush posted writes before outbound unmap
Date: Wed, 30 Dec 2026 22:06:14 +0800
Message-ID: <20261230140614.18128-1-haohlliang@gmail.com>
X-Mailer: git-send-email 2.54.0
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

CPU WRITE/COPY still have PCIe posted writes in flight when the outbound
mapping is torn down, which can drop them and fail RC checksums.

commit 08cac1006bfc ("PCI: endpoint: test: Use pci_epc_mem_map/unmap()")
moved unmap into the loop but kept a post-loop delay that no longer
covered the mapped window. On the CPU path, read the last byte of the
mapping before unmap so the non-posted read flushes the posted writes
first.

Fixes: 08cac1006bfc ("PCI: endpoint: test: Use pci_epc_mem_map/unmap()")
Cc: stable@vger.kernel.org
Signed-off-by: Liang Hao <haohlliang@gmail.com>
---
 drivers/pci/endpoint/functions/pci-epf-test.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-test.c b/drivers/pci/endpoint/functions/pci-epf-test.c
index 2fa3c63c6958..0d4056e36337 100644
--- a/drivers/pci/endpoint/functions/pci-epf-test.c
+++ b/drivers/pci/endpoint/functions/pci-epf-test.c
@@ -351,6 +351,14 @@ static void pci_epf_test_print_rate(struct pci_epf_test *epf_test,
 		 op, size, dma ? "YES" : "NO", &ts, rate);
 }
 
+static void pci_epf_test_flush_posted_write(void __iomem *addr, size_t size)
+{
+	if (!addr || !size)
+		return;
+
+	readb(addr + size - 1);
+}
+
 static void pci_epf_test_copy(struct pci_epf_test *epf_test,
 			      struct pci_epf_test_reg *reg)
 {
@@ -419,6 +427,7 @@ static void pci_epf_test_copy(struct pci_epf_test *epf_test,
 			memcpy_fromio(buf, src_map.virt_addr, map_size);
 			memcpy_toio(dst_map.virt_addr, buf, map_size);
 			buf += map_size;
+			pci_epf_test_flush_posted_write(dst_map.virt_addr, map_size);
 		}
 		ktime_get_ts64(&end);
 
@@ -617,6 +626,7 @@ static void pci_epf_test_write(struct pci_epf_test *epf_test,
 			ktime_get_ts64(&start);
 			memcpy_toio(map.virt_addr, buf, map_size);
 			ktime_get_ts64(&end);
+			pci_epf_test_flush_posted_write(map.virt_addr, map_size);
 		}
 
 		dst_size -= map_size;
@@ -630,12 +640,6 @@ static void pci_epf_test_write(struct pci_epf_test *epf_test,
 	pci_epf_test_print_rate(epf_test, "WRITE", orig_size, &start, &end,
 				flags & FLAG_USE_DMA);
 
-	/*
-	 * wait 1ms inorder for the write to complete. Without this delay L3
-	 * error in observed in the host system.
-	 */
-	usleep_range(1000, 2000);
-
 unmap:
 	if (map_size)
 		pci_epc_mem_unmap(epc, epf->func_no, epf->vfunc_no, &map);
-- 
2.54.0 (Apple Git-157)


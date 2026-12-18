Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605874;
	b=Fz4RWmtY019r+SJSxftTjBiqY/jqc1kC7ZYK/u8EPRxZHGwLbxRVxx8BmTwaCFdHlpQt
	 6Lep/CDHCfXKhWqsVStkmfAuVD1gqZho+Z5Crf8l5Xhyl0PM4A5QpUIKwK/G8jbyVGzym
	 DgeMcba1Yz5Jd1GDWE9xyOI+Re3IFh9g9uZ/lIZxjMytWKEOGKWqzaCA+EBFytXrAE1UJ
	 LM37+zstEsIrSN29C25F5JnDwSt/TGX+Q1dpdlNC/AgqwpJUxsynOFkqKHVTY0xDQQ/H2
	 +I9Itm6vNKhW6FyLzDphTdw0+S8+qQe2x2rS8ArYVa6al32rdC5Q5cDnzbBX5e8+Zkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
	b=m15/Wakha3i1h8DYJOHRscj7jAQa2iHpnSHRtswiVcohp41kcbno8+nSqMhyOnZDbrKO
	 V/d4T5JtwaQ1YuM5cEyu46Gdpx8EvHaiOgF0HRpMtGmILpunzZJSSbLGkaml/bUYgWu0z
	 NVBmr4ERJf5sSDaaxwaXMRSA75XMNrQqa/CsDqD2F+ZOUthPaJcj1pV7Rf+ToVa2lFMI+
	 r/jd3cAcS1DGTJ+vTZM2JaUmmZU7eEMEPTqq0L2Cw8caa8pKo4GeNBFZtXFdaAjZrNLWr
	 vdkJ2AWftx5UryeZAH6z1WG6eNHiPMAmhM2fr1hUFDmTNcrY8dSWAWWKE2FNW8Auzrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCdarQc5;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62ADA606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62ADA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCdarQc5
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b877050391so418475a91.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605874; x=1798210674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
        b=kCdarQc5n2hvjeXnfnkIwKWO8vy5w0e2L23W8KRVrO/xv8ia0EO6x7lrG0m5s89ZFd
         OV8iMxmAyvF4HS70qXXIruP64spf4LYhgzsrirez7aHoiCo7oR28P/jcek+kmTLPbW8M
         qphvcTzm2izBbHFQfCIEm6vAd7ZnQr10j1JeCQPNi4TMLEj51fJTCYkbZwZW67ZKLv/2
         SGMV81LMrKVu0GDRf6Mk15yqjdfxaO2OYqhAKHbn6lxeJUG1Nf41GvJC/+9fJ1mARN1R
         Jpc189KhF0J/6zsWcsVHSPqYBkXTd8iTqD2Wq41aomzsimLkS99kOKmhz/NULKvLIS0f
         BoPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605874; x=1798210674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
        b=P6EBtfo0Ad1DpFpN5nnhREq7640bkaqUeyVpT5/2CpRqPPA9HppTDehHztXiNwukpt
         Znu92Ah/5/gIdLGsu7lm9CDznseVVT0xhuy7fyOy7HO5a+kOAwxU7cW9D2EuLo7+1Rfb
         IDr7HUR+In6SZ/Teyfted70eLqsrUY9u0+Hb1GPLPHGb6Fdzm5WwVufGT5fEqhS/oIVH
         Ac8xsJsH29AzA++tnYflayEYaojh+3YNBN9hP0h5dIbEMwbAnXwRqJKmVSQh5kDEk6q8
         JJD0vPqxsxLJALCNgx+sgG/Xbv4+/FR0VCGJGvT7gVNn5miFeA+7t8NWzK1fGf5uvyaF
         MghA==
X-Gm-Message-State: AB4q+uGKpH7gUP8j+qHXKGw7cyVqDZjtNkgbIQ3xpX9Ot05CQDhy0KcH
	BuGCQu0tvDYhkCIsOuHsi4zmAVsnE6QJPzR4BBonUeXvoZ9eBknOouYGrzDpJufzuIA=
X-Gm-Gg: AZFdTZfHv3WE7uNlZWrriDMMmyzzIgsTVQsHwhwidibVUbXI9y8gnn1YY5Ub8/kfq/5
	Td7WU98CnsF1VzPYSEJ45omAkz96RV4WGE7H8HC/phNFtQAt/hkvUY95FwYxmUN0fv78VnTzDxR
	b6WuFRb8S+ALd1/Li3wnFamXwgQo0PwjIk65+HP6zOk/ni4Z9YVmbHKHglB/3wMTLWDCiUjfUSG
	WzsJGC+ueWSrR4LxLpSvfF2S1jq+0D9/vuPB0RQ4DvEjC0HphDb+Ua3tM+ZkBH1+WaUjjinY/tw
	sR7KWpfK5ch0og9lbbOZujGWVmp2sbGxJRi4BYEb4/cOMWcG/ZfmeobuPFC3wVfkk8sHbjcKbuB
	CR2Y64P+c+3tHpeoLpWCpUQO6aduYG5LJMxqhQh0zUCuqau4YxH7dzguMmTKjfiGJTjvF5i/Wa2
	0nT/qHDbW/UzO0zx5PC9Qhnj/eNmHB082j3NheMI6guad3TdJmMSgqGKMhv2FzMhxX3RIbgTudN
	fNF1rfMRxHr1NN29QBp7mZ35CWYuTAsTy6IJ5GuuYwnbe5ecMqYo5Lbu1O+tqKeVJMUyP+FEJY3
	SQ9/A7hhJBucTcXi7Ivdb1yNtfu5EPUV9xEP0w9k7sdhkQWv+rRN/VgO6ihNNvFoWAFwLEjAzIy
	7gh9NSir83Z+VVNZyJkUCPnyCRJQ5vS5UuCxxmYQ+6Ezn9EY7dU8MxN7rCLIMCksa
X-Received: by 2002:a17:90b:1a82:b0:3a9:79b4:d85 with SMTP id 98e67ed59e1d1-3b9a65c51c4mr73068a91.32.1797605873635;
        Fri, 18 Dec 2026 06:57:53 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-19df-e520-541d-525d-362e.dynamic-ip6.hinet.net. [2001:b011:2019:19df:e520:541d:525d:362e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm9555382b3a.9.2026.12.18.06.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:57:53 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
Date: Fri, 18 Dec 2026 22:57:47 +0800
Message-Id: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

j721e_pcie_ctrl_init() drops the runtime PM reference before programming
the strap settings and takes it back afterwards. The error paths in
between return without retaking it, so the caller's put underflows the
usage counter.

Retake the reference on these error paths.

Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" settings")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/pci/controller/cadence/pci-j721e.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d41..78bfd5f843f32 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -302,25 +302,25 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	ret = pm_runtime_put_sync(dev);
 	if (ret < 0) {
 		dev_err(dev, "Failed to power off PCIe Controller\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_mode(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set pci mode\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_link_speed(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set link speed\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_lane_count(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set num-lanes\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = pm_runtime_get_sync(dev);
@@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 		return 0;
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
+
+err_get:
+	pm_runtime_get_noresume(dev);
+	return ret;
 }
 
 static int cdns_ti_pcie_config_read(struct pci_bus *bus, unsigned int devfn,
-- 
2.34.1


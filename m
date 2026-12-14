Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287459;
	b=zWG126XWEKXCNABmbrFublHDa1Pm1aOun46xCRbHHJRYjxXNd2kH11VsKLH/dw6OhhvB
	 s6ppZqixQqFOJpbHHhiKR81SQZMhlaMT6QVNZ2b1tuvBJgAcAtr8MfiQpW8DWOZT0LyxG
	 opWgAkJ+Kv6tF1HcRYvG7FTHjCn6ePJxZNIlXL3l21HUlhINFeLwCG3JE7/Oc9gD8uJH3
	 C5MF3YY1yWJGw9CIHsSPy2tYcBQPDNKYZ8cssP9rYbAHo9/M35td7OcZcOr7F+D97fGut
	 MNOC3OPBzmXkx/anbAFv9+oa92zX95OFBpfsKxFuRQxjMvwv3yyOZy5VvRJVt+1SsHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
	b=pDpBA+bqvhkWnKZZC6LHb/YnPFQfB0gFkOSDaqxvJB2b1tlHAmftCe08RkYCx8vdNihl
	 YrgqP3Ovm+swcvaRUW57/T5fGUbxuhYwz+KkFdeYnfQU3TUn1VsrupSCrTBRR1BGTuXG2
	 LOhttIG2x+BW8UYBBCVCdRzrzeWN+OyO7kZ23l5KYdOr1To54g9II04WYE52zSz/pqLBU
	 61DlvdfaQ7d0e0mbqghQit4AoHVdg16Uziv/hgXrTYzwbp3L9Br0aGOin4IdlzYu43t5c
	 QqQ0Nhz4BH2TQvMYenWy8vkBuxBo6squHaG+VmVAcMQPp9DXNlsVSHNsWWVxxKhNMbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A80606A324
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A80606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e3f40cc16so72881b6e.3
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287458; x=1797892258; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=iUby11nTGeC9LKhvs1cB6+KIpujwNkQrM52ykpYb1vexyXn0MKH1c4ZOASkuaKcopP
         4/b9keHjQSIs3E/iWKJTsqdwjC/lYRyTn1hBSm2z/mi7p9TllK1aOkeJtqnUUBqlBGMd
         f/Y5s1cc2mb/5fe/iHkG6Xxa1xR7TWvnjjdKtldU3f2V23Kz+Vo/GQGpxVZIC32xfVR4
         dfMaHXVXSrDwrK2AfPapLLOpgnxS/296ICVhX3XvpP6TKU7q2Ke8WgYcsXfyrDzfWStd
         CdrZOWi2HZRiMjmWkV57NTp4YfZuaOzPcGY0YBMgZMR/SuqAeJVnNyav4A2rp6Kw91GA
         N6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287458; x=1797892258;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=lWLOubR1iji6h11DCGifMp4cVDyqk5Ic89b9P8uTf5dZhxfWaTcTZ3VifkoDYoArnI
         JZ7yh8cF2X1WgM7I27d6D6noig1+kX+phODkcjENW8dZ80BxxLnoRUPTkljo5qDWKvp1
         /rd6Td9KhEopv3CT+kZpSyRtsdTM7+M3P0byQwl6QUJ96bPFMDB9qhFhK8sg6ZFnTLqe
         CbztThI83T115ET0hYAq26ASFKDIg/qI87cZgMs6hn5njYCj18Z/pw/BQ3piHS4umqDK
         bSohja0JYOhtRM0/OCYgX1US4HQqjUOFJGpGs8rOnSw5kUdChrFIG+tZ5EToqcahxpGX
         mkew==
X-Forwarded-Encrypted: i=1; AL+hErHNXEVJOGOg793DJG0pwFYKXblYyHR6+YaCz8Vkusx079wjn/6VO06DXlZ70Vh2tXROnh7k8ESpbUA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9venbqergU+ceRSYMLIicAcz/0/1kbIBx4JGvuDR8vTcgsIdQo
	teTshHmCZlcaTmfTRogo2N6Xs2TqtEurkTaACq1AMg223l0zFH1V/v1Y8g1RvaQOV0E8BAZ5PxT
	p/w==
X-Received: from oobcw3.prod.google.com ([2002:a05:6820:1d83:b0:71c:3bb2:2680])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d3:20b0:71b:16dd:fc29
 with SMTP id 006d021491bc7-71dfa1d002amr84093eaf.68.1797287457688; Mon, 14
 Dec 2026 14:30:57 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:53 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222953.2480329-1-elkin@google.com>
Subject: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon lookup
From: Elkin Cruz <elkin@google.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, Rob Herring <robh@kernel.org>, 
	linux-omap@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
optional property is absent (-ENODEV), and returns an ERR_PTR on other
lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
j721e_enable_acspcie_refclk() and regmap_update_bits().

Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
error pointer to regmap operations.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..961674ba3231 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }
-- 
2.56.1.987.g2ec0ab4260-goog


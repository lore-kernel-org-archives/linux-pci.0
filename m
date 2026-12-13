Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797192392;
	b=uXIBGBv+u/KoZJeqW4mk/Km/1tJ5HFHoCWOP+DZ4t2NLZMrPUsClxXRQaClmuSrogrru
	 sJ34vI7W9SEW8ttSwi46MTBuqqOfIFWxUXrFyXh20e8MZ250B3KseJpv6lF2BPlpBTLY+
	 zvV2ERdJ8esH18GvUeLrNGrtkWujXIs3Gw3uFmCg3AHnrC7ENgVMKzTgmK63b91R/S472
	 +scZsNILM4Ns4ePUVll/Zu1ftfclNA/KJWTdF9DbPgOXsGRJQFV3PVP7zbsFLRAvBftra
	 x9lDwKKIQLfUuPk7G2xCoEIg0jw6wSq3YEo14wwGMA5QmS9esWWoniyGQLE5HFiftLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192392;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9PAFxWPawieqZMzUPPAGyGz2hZQYAlG1tBcr0M2obuk=;
	b=GOeP/qCtWwPuRqhB/7smLIAZt43dnBiX/M1/boHJtwUcfflgsOcrCKPnGnUHdqXHfter
	 SZ4wyhQ1q4X5jJkdUqanmhvJhX7rQ3JKOrti2MgNObNSVuc4owYc7IOSVgFs6ofttnyS9
	 LcSbH3sRis5vb2d0i0Op216o8WdA1m5QxOXDElcLgrfqHnRZuvZuiOfqwWRsv3zM2hio2
	 ZRbnOSoSBqecoT+9sRyNP1K6dDmjC5w6y4HO4os0S8ezAJZD6OsfYmuBoj0KZf53jTmOX
	 KrNjj0qZyHkY5o25qvBq8Xh5mxMPVGzMBDAJ4EjtFN2+DXwD2gnH4V3YpjVhwvHdy2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lNqhe1E/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BD3606A32F;
	Sun, 13 Dec 2026 20:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNqhe1E/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797192392;
	b=DGwsicJwqXnlClaVXsoHw/1xErzGvfgILLMC9NQ4KcPRNGnfMMb6uozNwx2oQ7L2vkHh
	 5OPK2XWNf90ccwwpiWYMxA915gbf14b0Ppr4A8r+9NoJadfwVS6s2+2GQVPAt6kd45a4F
	 00dHL9rvsFmQRCUqhc+qhCDlHyzzM+lyaHa5DbsMLc9LM+ZYg97EFAj0dggB3HOmWGE3H
	 mKWUyWeu2DPVx3YqGlt++Y49M2nz0CbqBopjYLMUoP72sc7d+rHCgyl89okoKAk5xwv4o
	 SkESmEuXFE0qB0Ryq0Bbql0YcSi1F+YgMKw3VshalGh9ARoIFpxl2vBWTGCqATLfo2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797192392;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9PAFxWPawieqZMzUPPAGyGz2hZQYAlG1tBcr0M2obuk=;
	b=x00Fp7FKB7bTqpbRFdW6gkeld8M8dJ6jgD2OJD6oAS1h84XIGTIKt18jaI+NbSgsC4sS
	 fDt97s6v6zp2Ym8VvSPwfhdlHm6ohM0m+/cvu1JYzRAaHFqvLt3Pl2dUAwuHxCZiWfS/v
	 ynx4nbMy/QqQ1Nu1TMzfkGWHBkBiHsPHWyRl2KSzKPfVtZb69x3+83zUsEU6lwDLI5bbG
	 z6mCR/dOBjBIKVavAhuLKv72CbGEunPf+Cxzu1CmFr3gX7XQJXh5BhK54UmF6v2KLdQPp
	 RSnsvr/dh2rIMM0qcJiACFJ4RMSTQhlrhpHhlqis8SQ3c7b9Rv2oo8DHKPMKX3ljX8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFE321F01567;
	Sun, 13 Dec 2026 20:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192392;
	bh=9PAFxWPawieqZMzUPPAGyGz2hZQYAlG1tBcr0M2obuk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lNqhe1E/BugpqV/Vr/b3dFSFXV1uGLMVlyThlY7jAH58on85DpfBxxfpEFwz3oyUk
	 3UzgQpFj1ZiEzqNFr046DGsQotxvkGktC8LNDMJeFjnvn/h1DDd+Gf8v6KMYyUtRmy
	 aIA0LkuDoNyMXu4+keX4rVgTfRszxcMAnWFui28DakkzSRWLGCltdxRZjn+87xOtVb
	 FSfJ9Kw3hZid9hlBQ5JDdkwh+ZKXJZpfghx6+wYUpy8wDCCLg84gYguiJF/U/k94Fg
	 D4U63pujYotLNX+TQDGRPQRe/Tb2gT76/IxklSRbbam1G8jQ9REcjHUqLejz7u+9/0
	 8TDo8MWAhu+cQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 61A615368B;
	Sun, 13 Dec 2026 20:06:31 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 04:06:20 +0800
Subject: [PATCH 2/2] PCI: sg2042: Disable the Completion Timeout on Sophgo
 SG2042 Root Ports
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
Message-Id: <20261214-b4-sg2042-pcie-cto-v1-2-2135fb251015@iscas.ac.cn>
References: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
To: Aksh Garg <a-garg7@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Chen Wang <unicorn_wang@outlook.com>
Cc: Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-pci@vger.kernel.org, 
 sophgo@lists.linux.dev, Jingkun Zheng <zhengjingkun@iscas.ac.cn>, 
 stable@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797192389; l=1548;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=K2Tvn206zz5y49W51xIjaJJxjmeFRWScxQ5k7XmN+kM=;
 b=bD8ja5ZBIw8L3U5DyOL5HE1UGJ3tPnj1jDQjQ0WTSPAcziNlwgJ8771mSqMiYmzGTHO//SByw
 h0Z9bb83YNJBGHvkCaZOCtPRZTD9Ek65EBIMwPxCJDux0R4xEZWmyEa
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

On Milk-V Pioneer v1.3 with an AMD Radeon RX 6400, the Root Port records
Completion Timeout and Unexpected Completion errors during every amdgpu
PSP memory training. Some boots hang during the training.

During the training, a single register read can take more than 400 ms.
The SG2042 Root Ports support only Completion Timeout range B, which
ends at 210 ms, so no supported timeout value is long enough.

Disable the Completion Timeout on the SG2042 Root Ports, as pcie-qcom
does for some Qualcomm controllers. With this change, the Root Port
recorded neither error in 40 consecutive cold boots, and amdgpu
initialization completed in all of them.

Reported-by: Jingkun Zheng <zhengjingkun@iscas.ac.cn>
Fixes: 1c72774df028 ("PCI: sg2042: Add Sophgo SG2042 PCIe driver")
Cc: stable@vger.kernel.org # 7.1.x
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/pci/controller/cadence/pcie-sg2042.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/cadence/pcie-sg2042.c b/drivers/pci/controller/cadence/pcie-sg2042.c
index 265246aa18fdee98c09ccc28671138e04a77d31f..d226afdd303ac695e08122a8eb3607d7a154e046 100644
--- a/drivers/pci/controller/cadence/pcie-sg2042.c
+++ b/drivers/pci/controller/cadence/pcie-sg2042.c
@@ -49,6 +49,7 @@ static int sg2042_pcie_probe(struct platform_device *pdev)
 	rc = pci_host_bridge_priv(bridge);
 	rc->quirk_broken_aspm_l0s = 1;
 	rc->quirk_broken_aspm_l1 = 1;
+	rc->quirk_disable_cpl_timeout = 1;
 	pcie = &rc->pcie;
 	pcie->dev = dev;
 

-- 
2.47.3



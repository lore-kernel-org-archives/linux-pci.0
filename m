Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270214;
	b=uEYk2yUCYxaRogTIm0+QvXf6yu45RoaKkfSgX43szM2fFNJ5rT+2PaR34TcEPevTrqFs
	 qXCA5R91Fe9xK0+LaLf5oDnD60mH/472h2fprJCwgsamBtrgtNinkzP7a5JNMHuqvSmJJ
	 sDe9SMRrZslGggT7Mh59JwwUU+pqeeQPRNy9G3db3ZzzH/4pqN3GMiSgxBEpSSL9AcVCX
	 dGVvg7dN60u+1QhfGt5oSDylp/VbZgisucDMFy2ezk8Ump0S3zQ1SrFVaw98ero1KYfcU
	 ZOHeW7LnwkeGI4zvmpjPyRFAx2g60dS82KErZzcSoPnXouzqzveP8IJdfXcVX2/mjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270214;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DTzUCInnOakAm9uh2+khMum5Ejx1ocTirbxACzjov4E=;
	b=Bs9S5Wai1O4T70nnCr0BYCZRgGIN9rAThWjC+qYr31L+CHs8DjNlcsAta+A+xVLQy7Lp
	 JaXHFOo6GR5vi7RSCGXjuLVZ3K/2oSMqUN0dSqve/K/kFlrRQBI6hoqgiRvVc+J749N4h
	 OVL0A99Vz6NoA3NqZNVS/Beglr3zPc+IzqGF1FfXlXOYv+QA/hj0mq+lc8dODPHXq5rwV
	 tMOaUQnP+KSyjGtuGtTOd0IK5nieqbsRCPPZQjfAv/qXt5AcHgbiaxl/0AEWxmG71qxBD
	 nEP3nPCC9CgFERph5/0U0NgvgOLJNokegiVC/Ctmf7BneYyEJht46oJaeb+dKIWT6NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ziJLbEIc;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699BA606A332
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 03:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699BA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ziJLbEIc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796270207; bh=DTzUCInnOakAm9uh2+khMum5Ejx1ocTirbxACzjov4E=;
	h=From:To:Cc:Subject:Date;
	b=ziJLbEIcKkyJfAdsCZ7ZshkL4fYQ6Y4XqM6K5TRZxpm0gvYp9Wa/1KUuTxuuBnYYn
	 iEoafyAhHSX2qs7tmCZa7TnOg2A3ex8jAqt0/bjGv1NvcPhK9lG5CCkeWxDYb9NGs0
	 FAsimXrWU93v9mQR1/a5AvWmssq1ZtmzDvfP4iDw=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id E2C3E246; Thu, 03 Dec 2026 11:56:44 +0800
X-QQ-mid: xmsmtpt1796270204td6dxxvnw
Message-ID: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
X-QQ-XMAILINFO: MXi6VldghLL7To0dYoJ3CmpLMezZGjSfmo9vAb1I0bLOlre03dC8wiVTh8FjcD
	 2nHg7qhHA2T0pmhU4U/0nt3meJbGAbj2LJOIjUdrZ1gODIY1HmgJOZPqwkx5i1vbn+DY54pnhSyR
	 frkaG2aMCssm7Xju4oMKri7HvzDnqUNxKDn3Qk3YkHxqNPWL2ZfQH+lhEdEomfRGSd0I4os/ERPx
	 LalFzM9IrUzfIOG06IU9+pLsNKJhfoYZaJRcwSYzk5QH+vRRdsJNBYT4DDEZxnbVwjSzGluJvjrV
	 NUOfsQ5yPWilxhl3JjrN60G3NFK8YDGG81xLUROUqCcUIi6fFa7NqWXd1LiP3T6cB20Q030B3gy9
	 WwPt33RVT47cb6lPh8PfguwZe7TnXIDPGe5ctjdwbBprHwsgxM1J0UACSRGBo2pr2duchtWbEnvJ
	 mF6fcgP2i5k9dvKJryjlF0K2Zgf1q+eZCxd8JpC5q6bt5jSk81Ruhz46Qk6PVzVPYkvmyiGl6WYX
	 uhzuOyjAtZj9aef7z2iVtE+aB9iSRXbwKNXcvkikAdE/xGWlh72pnPuRs1YyrxrlTkH+3E7DWK8Y
	 7plhqBMcJloBflOLJs7Qk/V7eMXzMLkxq0VWvKhz9bozc0VmK88lnDUdcKvTvPfDYy0u6H6rwbOk
	 YeDDZkEZWy2I2tvupSqh1J4ItkrJuOgMyVgv9x0nq/gbf8du8uHntvUERtAw0h6FddKH5OBAzLoa
	 yOL9pi++BO5zkqvA3nmBcqLgOZ/NovVRQ9paUoqoGi1TouFyvrEV8wiD995a0FfgxkKkuAZToPIk
	 ShysTKOgcdCZvsvNIoZxq981N5L5cMuD6NXiO9i1WgTk9H9Qflb8ROTht1ikapzrs6cd77JBCJaY
	 HcazVmUVyrBBKA/8+NmJ53mu4Dl4T4+/YR+nfvyI340vhjJhfUrlkOh+pheO8BpcE0xWhSlBXvI7
	 mnd0IS5FZqbuntBpEMxus3GErDUfH/LNvzNMoVE7mDnqV/LeFxqOgxodEshJG5we/hcV3EFf86y2
	 K5yyzUyw==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Yuwei Chen <2522445001@qq.com>
To: Hou Zhiqiang <Zhiqiang.Hou@nxp.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] PCI: mobiveil: fix device node leak in ls_g4_pcie_probe()
Date: Thu,  3 Dec 2026 11:56:43 +0800
X-OQ-MSGID: <20261203035643.2020-1-2522445001@qq.com>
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
Content-Transfer-Encoding: quoted-printable

ls_g4_pcie_probe() calls of_parse_phandle() on "msi-parent" and uses=0D
the result only as a NULL check. The node itself is discarded, so every=0D
successful lookup leaks the reference.=0D
=0D
Drop it after the check.=0D
=0D
Fixes: d29ad70a813b ("PCI: mobiveil: Add PCIe Gen4 RC driver for Layerscape=
 SoCs")=0D
Cc: stable@vger.kernel.org=0D
Signed-off-by: Yuwei Chen <2522445001@qq.com>=0D
---=0D
 drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c | 6 ++++--=0D
 1 file changed, 4 insertions(+), 2 deletions(-)=0D
=0D
diff --git a/drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c b/drive=
rs/pci/controller/mobiveil/pcie-layerscape-gen4.c=0D
index 4919b27eaf44..4919b27eaf44 100644=0D
--- a/drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c=0D
+++ b/drivers/pci/controller/mobiveil/pcie-layerscape-gen4.c=0D
@@ -198,13 +198,15 @@ static int __init ls_g4_pcie_probe(struct platform_de=
vice *pdev)=0D
 	struct pci_host_bridge *bridge;=0D
 	struct mobiveil_pcie *mv_pci;=0D
 	struct ls_g4_pcie *pcie;=0D
-	struct device_node *np =3D dev->of_node;=0D
+	struct device_node *np =3D dev->of_node, *msi_np;=0D
 	int ret;=0D
 =0D
-	if (!of_parse_phandle(np, "msi-parent", 0)) {=0D
+	msi_np =3D of_parse_phandle(np, "msi-parent", 0);=0D
+	if (!msi_np) {=0D
 		dev_err(dev, "Failed to find msi-parent\n");=0D
 		return -EINVAL;=0D
 	}=0D
+	of_node_put(msi_np);=0D
 =0D
 	bridge =3D devm_pci_alloc_host_bridge(dev, sizeof(*pcie));=0D
 	if (!bridge)=0D
-- =0D
2.53.0.windows.2=0D
=0D
base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46=0D


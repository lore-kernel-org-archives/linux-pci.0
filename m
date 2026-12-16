Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428906;
	b=D9y+mRfv9K/pDDzoSrVeDPjL9YOWxW62vpYN7EaVfGY3NWbu177PE4K+/xi9lkNicxSJ
	 nyuazQ4MD6o2m3bZ0/L5l50QAapZ6zvqXKmqSrL9gkWwMcookeq6HFnfB5NKs9l0KKkKy
	 yUAlRrPJqgE3bc+hrvrlnE7ogVJtFTpXP44h4zp7ze+OJ3nOdOZ/L3PoWcn7nx5VTt0Py
	 WuRymsZHjW/TsArt+KkcqIPCCpEc5WdHmTbWgFVeX6utTXR5vx06e22Gg3X7UL/loAKBw
	 3yszkT6sBP/6QQrlzeMQaogNNKOPQ/ZmtI7Uzz/1Xm69RBqXno1fe3hR9jeeRoMEUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428906;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XxDNotI1E4O4fpkTZLb01NCu+361qvhm57XIYEGcbgc=;
	b=IfJRLTxHGUFlSqFmyoWF9s9WPROpwsxZi5J5y915o4tZ+JXu/5gcq8npdX02AaZLObWr
	 lYdoAM7KPe1C/nkmrFEPndl/C48D/nFSE0uWMlbXybIFLdcGNaMNBHJHgxMdRn/JD0tK/
	 wzfQ/yJNXepqNNtYFypA5+uZt8ZWGMbpl9xB7+d2UtRKJ+kkVSjF3pdXvWc/n1JgijUqp
	 a0VapXLbDTr2vDJ3cSCEX7iTTlomf858cq0Jga126h+lAA6OlpRYMlTFPvK3fJya8Z0s7
	 SRqavGt7zTi8hw3sr5K4oSaYl4BlQ40WEY3Duq4lilxrnDtTey8V9rFe/8zaXDEiuUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=2g4fufy7ezaulhcgc2wbtjd2ge.protonmail2 header.b=KyoyEaGg;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A46606A68E
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 13:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A46606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=2g4fufy7ezaulhcgc2wbtjd2ge.protonmail2 header.b=KyoyEaGg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=2g4fufy7ezaulhcgc2wbtjd2ge.protonmail2; t=1797428901;
	x=1797688101; bh=XxDNotI1E4O4fpkTZLb01NCu+361qvhm57XIYEGcbgc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=KyoyEaGgd+fLSV7/L/Zy2pO2wfnP3Xv+ulDUp7KF9gmS20akNUNNXAnXuSMI52ioX
	 B6K0qdqg/h7/zGvJHqxj6q3eBnxK9HAX6IL2QTWvUgjXpfpQEfby2fMC7aklt2GkJC
	 848A95F8qN6hXFWZjZXnZQLATK370xkFObCReuWhr0h7FfTVw/gLM/5zDyAt7bJxV5
	 XGUwKwYtNQ3n6VXLj7MnAkx+tl6Jm7NJ9qBgTEUUjcmosShNmSTxlJqFwwNULGpEvm
	 ZA5eGxLDnjFrye3O1FmCo9XJpGycMa/PIFofZf1l6G+l0r+OMSxW4M6dd5SSz+FYmf
	 hj0JM6+Luxcgg==
Date: Wed, 16 Dec 2026 13:48:17 +0000
To: Pratyush Anand <pratyush.anand@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, Arnd Bergmann <arnd@arndb.de>, Mohit Kumar <mohit.kumar@st.com>, Viresh Kumar <viresh.kumar@linaro.org>, Jingoo Han <jg1.han@samsung.com>
Subject: [PATCH] PCI: spear13xx: exit PHY when host probe fails
Message-ID: <VO-xiWlh9yRLEVe3Mi-X4bP3aC-oMuz8tYuwJg_zeJ2jo5GazUKVm9CHv23fQ3KhvcUG2EO0REx1dvxhc60F4Arez9KA5uRxRw9G4rxftkQ=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 3eaef9c80f210a741eb57a7212ccc2c260e31c0a
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

spear13xx_pcie_probe() initializes its PHY before obtaining the clock
and setting up the host. Errors in those later steps return without a
matching phy_exit(), so deferred probe attempts accumulate PHY init
references. The return value of phy_init() is also ignored.

Check the initialization result and route subsequent failures through
a PHY cleanup label, after disabling the clock where necessary. A
KUnit reproducer makes the clock lookup fail and observes PHY
init_count remain at 1 before this change and return to 0 afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 51b66a6ce125 ("PCI: spear: Add PCIe driver for ST Microelectronics S=
PEAr13xx")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/pci/controller/dwc/pcie-spear13xx.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-spear13xx.c b/drivers/pci/cont=
roller/dwc/pcie-spear13xx.c
index 8e357dbd1faab955aabd7f5691a525603c905bd6..160521a3e8763c93b40915fe607=
f34f3dc3d636e 100644
--- a/drivers/pci/controller/dwc/pcie-spear13xx.c
+++ b/drivers/pci/controller/dwc/pcie-spear13xx.c
@@ -216,17 +216,20 @@ static int spear13xx_pcie_probe(struct platform_devic=
e *pdev)
 =09=09return ret;
 =09}
=20
-=09phy_init(spear13xx_pcie->phy);
+=09ret =3D phy_init(spear13xx_pcie->phy);
+=09if (ret)
+=09=09return ret;
=20
 =09spear13xx_pcie->clk =3D devm_clk_get(dev, NULL);
 =09if (IS_ERR(spear13xx_pcie->clk)) {
 =09=09dev_err(dev, "couldn't get clk for pcie\n");
-=09=09return PTR_ERR(spear13xx_pcie->clk);
+=09=09ret =3D PTR_ERR(spear13xx_pcie->clk);
+=09=09goto fail_phy;
 =09}
 =09ret =3D clk_prepare_enable(spear13xx_pcie->clk);
 =09if (ret) {
 =09=09dev_err(dev, "couldn't enable clk for pcie\n");
-=09=09return ret;
+=09=09goto fail_phy;
 =09}
=20
 =09if (of_property_read_bool(np, "st,pcie-is-gen1"))
@@ -242,7 +245,8 @@ static int spear13xx_pcie_probe(struct platform_device =
*pdev)
=20
 fail_clk:
 =09clk_disable_unprepare(spear13xx_pcie->clk);
-
+fail_phy:
+=09phy_exit(spear13xx_pcie->phy);
 =09return ret;
 }
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



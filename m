Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797192392;
	b=V+NE6/xQKOsgqhJjVDeF3Ez4aHp2gicdb+IZXOrVF7wwkWU0EsO5cXvZaSwRkSVlFZdL
	 AF0nepHeUuu2/5KINCgG0lIohDVJ7qB06nMs/hzja2nXwCmTwFBXuZ8oXcBexGNbY+nMj
	 Wo5pJ9dFg+ZDlR8KBk5PdyYcaJ3NkTAlyZYRrxlj4EBzRgn6LQT573JZN8rrYMogjsYtk
	 onT3dOX6TKghUj/IC7gBi9Ot63N/Qscni0O3zNgkfkaLdQwdl0Jt8agZqrcgxOYPv6KGq
	 z52wYpMvL0cE9haSV0FxoNHCAENgjhK7vZAkBtwXBJLQ+ACd29c25cHBCXyX7sjX6Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192392;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K/oMOxH1aW9l4ZoTGXoPEZ86rEtDDKWiW8FlDkO+7dE=;
	b=g2yvIRDnMtErSJLl2YzHX+dEcbxZ+zEMeb1EKE5cZ5fHc5AdJwP8XpM2nT5GWfHMX0/Z
	 xtewgLSvFdXk+B05JHso5EvV+So0qgI/ZobWsiGEvhCTX/X4F3NfUH76+U260eE9DBS/y
	 jFFz1CFQgrV4eVHDQtVWas11jmB8et57SiyRuUKbTausdJd9sDatd9ZNMsPB3tPZ1ObX3
	 NVCbsZQlpCfpU4awdPJgw+VIKq+hnik4KpPeaFlV58+Yk29cCOEqhADdjd/STS8Mi3gyh
	 P8Gfmy8rgg8Lg8SozOspD4WLDH/QK3krb7HRaTI21tD/dgvUMEoCmjJq4APd2vGZWLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcLll7SH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BDC606A32D;
	Sun, 13 Dec 2026 20:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcLll7SH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797192392;
	b=2mXL7rQH7zCIUge81fwWPdoBkljai4FJOn/PnALEod3A1VSVcZ00C8gnaBw4vKUK+hJr
	 5ouvlSsg9o4ByQQJMOOUKJKAx11ehNCTh/wyEgSepJVfHR49vNZQUeQ7wKYyiG85+/g98
	 yKa545j3amAkTF88fLV0DMARS7CQNom8xR18O3S0THxkjOQ8O8PKUm7Dhca1Hugjz74gp
	 HPpWbpp92DopxLc8bjbdAPTlAH+eCODbd412pKHrFJMN9YfpwfwFiyXMI35DX4LJ46nH9
	 kzJa4Bo7MFNqPm0D683ZHE2yR8BvYvYg2Mp+4zirGfd+FFTxZqWNm7q1fhYrGdYQqDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797192392;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K/oMOxH1aW9l4ZoTGXoPEZ86rEtDDKWiW8FlDkO+7dE=;
	b=o7HIiwElYytuVooPxLFXHBNaKHUITG2/n7lpJMRrjpIDS8yMqbtA5ElwyV7J14c9g+ON
	 bfmlhFhVdBiAsT3OKILhe0lUvpcP1ZXbWBFnhlfZ+VMKoRnfEQLFY5NMcnw/Nny8dhkzx
	 zVIEQnh2TFMh85jbLZXl+Gve4pt0UEC5QIcV/vOhVkVjbqHQP9VjXOblFiQ50eY21AsBv
	 +FlH5V9KIcF0SzBz97CXcvAQtXvbJQZsjpIKhctFDYzLfTqG02U9SC3UtWsdE0SbnJlYd
	 MnqRiBjmDeCWH/UAq05wRFrPxMompj7HS9Q6jo+Q67fVxwWNDWJ5aTXn0Z6QZTaABpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6F301F01562;
	Sun, 13 Dec 2026 20:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192392;
	bh=K/oMOxH1aW9l4ZoTGXoPEZ86rEtDDKWiW8FlDkO+7dE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fcLll7SHdLAV7hqwGr9SH421fYDFs5kv7Kv/3cip6Az4LvEI9P4VvwALTGC+OUhtQ
	 igAS8LBJJKoX3wz0QVAbFk/ZLmTvNuw2Ti/2p80Q41YONd7cDmCzkINCBSYS+TBbfP
	 lH4u/Jrrar8asOEy1pihdgQvqdNfwLzqMBTyxfoOaoHUXXijhdC7JTw8FHovy6ZPjy
	 E3DgdmspTGPecg9dFxSHn8hjAt+A4v/5+FQJTLjM4zn+rBUeMIFO0OgBd6f/+OCmQ1
	 fvGA72yRb7OwRZvpGYZXqrwF7qOYmoIHX41xsRv3CEJCC5S16zFR9orx4oPHUPshEv
	 K5c9hCpgT325w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2EDFB53682;
	Sun, 13 Dec 2026 20:06:31 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Mon, 14 Dec 2026 04:06:19 +0800
Subject: [PATCH 1/2] PCI: cadence: Add flag to disable the Completion
 Timeout on Root Ports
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
Message-Id: <20261214-b4-sg2042-pcie-cto-v1-1-2135fb251015@iscas.ac.cn>
References: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
In-Reply-To: <20261214-b4-sg2042-pcie-cto-v1-0-2135fb251015@iscas.ac.cn>
To: Aksh Garg <a-garg7@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Chen Wang <unicorn_wang@outlook.com>
Cc: Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Han Gao <rabenda.cn@gmail.com>, linux-pci@vger.kernel.org, 
 sophgo@lists.linux.dev, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797192389; l=2242;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=nPHod7Cm3735FjRraPkNWOBlYsas+AxMQpDClsTOeAA=;
 b=Z/cRt7gebQDRZ19OUkDCsEnhwpxl/wfVywx+ethSOVc93ExukonwF7wkW/M18S/8YRpaHFaDt
 qz+nBw+C4m8CMXp91uHU4RB8RHaZLD90Lu2VnvHZFW3mtIBClo1dTgo
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add a flag that sets the Completion Timeout Disable bit in the Device
Control 2 Register of the Root Port through the local management bus.
This allows platforms to disable the Completion Timeout on their Root
Ports.

Cc: stable@vger.kernel.org # 7.1.x
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/pci/controller/cadence/pcie-cadence-host.c | 8 ++++++++
 drivers/pci/controller/cadence/pcie-cadence.h      | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/pci/controller/cadence/pcie-cadence-host.c b/drivers/pci/controller/cadence/pcie-cadence-host.c
index 15aabaac3dcd7b3373fbfb0d802ff489945b854c..8621c7c227bdeb78917b16d46898ce24020359f5 100644
--- a/drivers/pci/controller/cadence/pcie-cadence-host.c
+++ b/drivers/pci/controller/cadence/pcie-cadence-host.c
@@ -155,6 +155,14 @@ static int cdns_pcie_host_init_root_port(struct cdns_pcie_rc *rc)
 		value &= ~PCI_EXP_LNKCAP_ASPM_L1;
 	cdns_pcie_rp_writel(pcie, CDNS_PCIE_RP_CAP_OFFSET + PCI_EXP_LNKCAP, value);
 
+	if (rc->quirk_disable_cpl_timeout) {
+		value = cdns_pcie_rp_readl(pcie, CDNS_PCIE_RP_CAP_OFFSET +
+					   PCI_EXP_DEVCTL2);
+		value |= PCI_EXP_DEVCTL2_COMP_TMOUT_DIS;
+		cdns_pcie_rp_writel(pcie, CDNS_PCIE_RP_CAP_OFFSET +
+				    PCI_EXP_DEVCTL2, value);
+	}
+
 	return 0;
 }
 
diff --git a/drivers/pci/controller/cadence/pcie-cadence.h b/drivers/pci/controller/cadence/pcie-cadence.h
index 4a96e1869e53596e246c252c2fe073d31d74ae8d..ccb238bb782220d01b0dd116a00c9d5b70fac257 100644
--- a/drivers/pci/controller/cadence/pcie-cadence.h
+++ b/drivers/pci/controller/cadence/pcie-cadence.h
@@ -298,6 +298,7 @@ struct cdns_pcie {
  * @no_inbound_map: Whether inbound mapping is supported
  * @quirk_broken_aspm_l0s: Disable ASPM L0s support as quirk
  * @quirk_broken_aspm_l1: Disable ASPM L1 support as quirk
+ * @quirk_disable_cpl_timeout: Disable Completion Timeout as quirk
  */
 struct cdns_pcie_rc {
 	struct cdns_pcie	pcie;
@@ -312,6 +313,7 @@ struct cdns_pcie_rc {
 	unsigned int            no_inbound_map:1;
 	unsigned int            quirk_broken_aspm_l0s:1;
 	unsigned int            quirk_broken_aspm_l1:1;
+	unsigned int            quirk_disable_cpl_timeout:1;
 };
 
 /**

-- 
2.47.3


